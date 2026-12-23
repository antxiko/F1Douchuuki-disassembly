; ==========================================================================
; F1 Douchuuki - Namcot (1990) - MSX2 - disquete - 1B: estampa 4, segunda mitad
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x06000


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l7eebh:	equ 0x07eeb

; ----------------------------------------------------------------------
; DATOS dib_e4b: Sigue el dibujo
;   0x6000..0x6d04  (3332 bytes)
DATA_dib_e4b:
	defb 0eeh,002h,06eh,02eh,0eeh,0eeh,001h,02eh,0eeh,02eh,0eeh,02eh,0eeh,0eeh,001h,02eh	; 6000  ..n.............
	defb 06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,009h	; 6010  n...n...n...n...
	defb 0e2h,0e6h,0e2h,02eh,0eeh,0eeh,00ch,0cdh,0ddh,0ddh,002h,0dch,0beh,0eeh,061h,061h	; 6020  ..............aa
	defb 001h,0cdh,0ddh,0ddh,007h,0d6h,055h,055h,007h,056h,061h,0bch,0cch,0beh,0eeh,0eeh	; 6030  ......UU.Va.....
	defb 00ah,0e4h,0eeh,0eeh,005h,022h,0e6h,0e2h,0eeh,0eeh,00ah,06eh,0eeh,0eeh,002h,06eh	; 6040  .....".....n...n
	defb 0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,02eh,0eeh,0eeh,001h,02eh,0eeh,0eeh,002h	; 6050  ...n...n........
	defb 02eh,0eeh,0eeh,001h,02eh,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh	; 6060  .....n...n...n..
	defb 002h,06eh,0eeh,0eeh,009h,0e2h,0e6h,0e2h,02eh,0eeh,0eeh,00ch,0dch,0ddh,0ddh,002h	; 6070  .n..............
	defb 0dch,0beh,0eeh,016h,01ah,0cdh,0ddh,0ddh,007h,0d6h,055h,055h,007h,056h,061h,0cch	; 6080  ..........UU.Va.
	defb 0cch,001h,0beh,0eeh,0eeh,011h,022h,0e6h,0e2h,0eeh,0eeh,00ah,06eh,0eeh,0eeh,002h	; 6090  ......".....n...
	defb 06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,02eh,0eeh,0eeh,001h,02eh,0eeh,0eeh	; 60a0  n...n...n.......
	defb 002h,02eh,0eeh,0eeh,001h,02eh,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh	; 60b0  ......n...n...n.
	defb 0eeh,002h,06eh,0eeh,0eeh,009h,0e2h,0e6h,0e2h,02eh,0eeh,0eeh,00ch,0ech,0ddh,0ddh	; 60c0  ..n.............
	defb 002h,0dch,0beh,0eeh,016h,01bh,0cdh,0ddh,0ddh,007h,0dch,065h,055h,055h,006h,066h	; 60d0  ...........eUU.f
	defb 01ah,0cch,0cch,001h,0beh,0eeh,0eeh,011h,022h,0e6h,0e2h,0eeh,0eeh,00ah,06eh,0eeh	; 60e0  ........".....n.
	defb 0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,02eh,0eeh,0eeh,001h,02eh	; 60f0  ..n...n...n.....
	defb 0eeh,0eeh,002h,02eh,0eeh,0eeh,001h,02eh,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h	; 6100  ........n...n...
	defb 06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,009h,0e2h,0e6h,0e2h,02eh,0eeh,0eeh,00ch,0ech	; 6110  n...n...........
	defb 0ddh,0ddh,002h,0dch,0beh,0eeh,011h,01ch,0cdh,0ddh,0ddh,008h,065h,055h,055h,006h	; 6120  ............eUU.
	defb 066h,01bh,0cch,0cch,001h,0beh,0eeh,0eeh,011h,022h,0e6h,0e2h,0eeh,0eeh,00ah,06eh	; 6130  f........".....n
	defb 0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,02eh,0eeh,0e2h,0eeh	; 6140  ...n...n...n....
	defb 0eeh,003h,0e2h,0eeh,0eeh,001h,02eh,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh	; 6150  .......n...n...n
	defb 0eeh,0eeh,002h,06eh,0eeh,0eeh,009h,0e2h,0e6h,0e2h,02eh,0eeh,0eeh,00ch,0ech,0ddh	; 6160  ...n............
	defb 0ddh,002h,0dch,0beh,0eeh,011h,0ach,0ddh,0ddh,009h,065h,055h,055h,006h,066h,01ch	; 6170  ..........eUU.f.
	defb 0cch,0cch,001h,0beh,0eeh,0eeh,011h,022h,0e6h,0e2h,0eeh,0eeh,00ah,06eh,0eeh,0eeh	; 6180  .......".....n..
	defb 002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,02eh,0eeh,0e2h,0eeh,0eeh,003h	; 6190  .n...n...n......
	defb 0e2h,0eeh,0eeh,001h,02eh,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh	; 61a0  .....n...n...n..
	defb 002h,06eh,0eeh,0eeh,009h,0e2h,0e6h,0e2h,02eh,0eeh,0eeh,00ch,0ech,0ddh,0ddh,002h	; 61b0  .n..............
	defb 0dch,0beh,0eeh,011h,0bch,0ddh,0ddh,009h,0c6h,055h,055h,005h,056h,066h,01ch,0cch	; 61c0  .........UU.Vf..
	defb 0cch,001h,0bdh,0eeh,0eeh,005h,0e4h,044h,04eh,0eeh,0eeh,008h,022h,0e6h,0e2h,0eeh	; 61d0  .......DN..."...
	defb 0eeh,00ah,066h,066h,00ch,02eh,0eeh,0e2h,0eeh,0eeh,003h,0e2h,0eeh,0eeh,001h,026h	; 61e0  ..ff...........&
	defb 066h,066h,00bh,06eh,0eeh,0eeh,009h,0e2h,0e6h,0e2h,02eh,0eeh,0eeh,00ch,0ech,0ddh	; 61f0  ff.n............
	defb 0ddh,002h,0dch,0beh,0eeh,011h,0bch,0ddh,0ddh,009h,0d6h,055h,055h,005h,056h,061h	; 6200  ...........UU.Va
	defb 0ach,0cch,0cch,001h,0cbh,0eeh,0eeh,005h,044h,044h,002h,0eeh,0eeh,008h,022h,0e6h	; 6210  ........DD....".
	defb 0e2h,0eeh,0eeh,00ah,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h	; 6220  ....n...n...n...
	defb 06eh,02eh,0eeh,0e2h,0eeh,0eeh,003h,0e2h,0eeh,0eeh,001h,02eh,06eh,0eeh,0eeh,002h	; 6230  n...........n...
	defb 06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,009h,0e2h,0e6h,0e2h,02eh	; 6240  n...n...n.......
	defb 0eeh,0eeh,00ch,0ech,0ddh,0ddh,002h,0dch,0beh,0eeh,011h,0cch,0ddh,0ddh,009h,0d6h	; 6250  ................
	defb 055h,055h,005h,066h,061h,0bch,0cch,0cch,001h,0cbh,0eeh,0eeh,004h,044h,044h,003h	; 6260  UU.fa........DD.
	defb 04eh,0eeh,0eeh,007h,022h,0e6h,0e2h,0eeh,0eeh,00ah,06eh,0eeh,0eeh,002h,06eh,0eeh	; 6270  N...".....n...n.
	defb 0eeh,002h,06eh,0eeh,0eeh,002h,06eh,02eh,0eeh,0eeh,001h,02eh,0eeh,0eeh,002h,02eh	; 6280  ..n...n.........
	defb 0eeh,0eeh,001h,02eh,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h	; 6290  ....n...n...n...
	defb 06eh,0eeh,0eeh,009h,0e2h,0e6h,0e2h,02eh,0eeh,0eeh,00ch,0ech,0ddh,0ddh,002h,0dch	; 62a0  n...............
	defb 0bdh,0eeh,01ah,0cch,0ddh,0ddh,009h,0dch,065h,055h,055h,003h,056h,066h,011h,0cch	; 62b0  ........eUU.Vf..
	defb 0cch,002h,0cbh,0eeh,0eeh,003h,044h,044h,004h,04eh,0eeh,0eeh,007h,022h,0e6h,0e2h	; 62c0  ......DD.N..."..
	defb 0eeh,0eeh,00ah,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh	; 62d0  ...n...n...n...n
	defb 02eh,0eeh,0eeh,001h,02eh,0eeh,0eeh,002h,02eh,0eeh,0eeh,001h,02eh,06eh,0eeh,0eeh	; 62e0  .............n..
	defb 002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,009h,0e2h,0e6h,0e2h	; 62f0  .n...n...n......
	defb 02eh,0eeh,0eeh,00ch,0ech,0ddh,0ddh,002h,0dch,0cbh,0eeh,01bh,0cch,0ddh,0ddh,00ah	; 6300  ................
	defb 066h,066h,001h,055h,055h,001h,056h,066h,066h,001h,01bh,0cch,0cch,002h,0cbh,0eeh	; 6310  ff.UU.Vff.......
	defb 0eeh,002h,044h,044h,006h,0eeh,0eeh,007h,022h,0e6h,0e2h,0eeh,0eeh,00ah,06eh,0eeh	; 6320  ..DD....".....n.
	defb 0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,02eh,0eeh,0eeh,001h,02eh	; 6330  ..n...n...n.....
	defb 0eeh,0eeh,002h,02eh,0eeh,0eeh,001h,02eh,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h	; 6340  ........n...n...
	defb 06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,009h,0e2h,0e6h,0e2h,02eh,0eeh,0eeh,00ch,0dch	; 6350  n...n...........
	defb 0ddh,0ddh,003h,0cbh,0eeh,01bh,0cch,0ddh,0ddh,00ah,066h,066h,005h,061h,01ch,0cch	; 6360  ..........ff.a..
	defb 0cch,002h,0cbh,0eeh,0eeh,001h,0e4h,044h,044h,006h,04eh,0eeh,0eeh,006h,022h,0e6h	; 6370  .......DD.N...".
	defb 0e2h,0eeh,0eeh,00ah,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h	; 6380  ....n...n...n...
	defb 06eh,02eh,0eeh,0eeh,001h,02eh,0eeh,0eeh,002h,02eh,0eeh,0eeh,001h,02eh,06eh,0eeh	; 6390  n.............n.
	defb 0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,009h,0e2h,0e6h	; 63a0  ..n...n...n.....
	defb 0e2h,02eh,0eeh,0eeh,00ch,0cdh,0ddh,0ddh,003h,0cbh,0eeh,01bh,0cch,0ddh,0ddh,00ah	; 63b0  ................
	defb 0c6h,066h,066h,004h,061h,0bch,0dch,0cch,0cch,001h,0cbh,0eeh,0eeh,001h,044h,044h	; 63c0  .ff.a.........DD
	defb 008h,0eeh,0eeh,006h,022h,0e6h,0e2h,0eeh,0eeh,00ah,06eh,0eeh,0eeh,002h,06eh,0eeh	; 63d0  ....".....n...n.
	defb 0eeh,002h,06eh,0eeh,0eeh,002h,06eh,022h,0eeh,0eeh,001h,02eh,0eeh,0eeh,002h,02eh	; 63e0  ..n...n"........
	defb 0eeh,0e2h,02eh,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh	; 63f0  ...n...n...n...n
	defb 0eeh,0eeh,009h,0e2h,0e6h,0e2h,02eh,0eeh,0eeh,00ch,0cdh,0ddh,0ddh,003h,0cbh,0deh	; 6400  ................
	defb 0abh,0cdh,0ddh,0ddh,00ah,0d6h,066h,066h,004h,011h,0cdh,0ddh,0cch,0cch,001h,0cbh	; 6410  ......ff........
	defb 0eeh,0e4h,044h,044h,008h,0eeh,0eeh,006h,022h,0e6h,0e2h,0eeh,0eeh,00ah,06eh,0eeh	; 6420  ..DD....".....n.
	defb 0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,02eh,0eeh,0e2h,0eeh	; 6430  ..n...n...n.....
	defb 0eeh,001h,0e2h,0eeh,0eeh,001h,02eh,0eeh,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h	; 6440  ........n...n...
	defb 06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,009h,0e2h,0e6h,0e2h,02eh,0eeh,0eeh,00ch,0cdh	; 6450  n...n...........
	defb 0ddh,0ddh,003h,0cbh,0beh,0bbh,0cdh,0ddh,0ddh,00ah,0d6h,066h,066h,004h,01bh,0cdh	; 6460  ...........ff...
	defb 0ddh,0cch,0cch,001h,0cbh,0eeh,0e4h,044h,044h,008h,04eh,0eeh,0eeh,005h,022h,0e6h	; 6470  .......DD.N...".
	defb 0e2h,0eeh,0eeh,00ah,066h,066h,00dh,062h,0eeh,0e2h,0eeh,0eeh,001h,0e2h,0eeh,0e2h	; 6480  ....ff.b........
	defb 066h,066h,00dh,06eh,0eeh,0eeh,009h,0e2h,0e6h,0e2h,02eh,0eeh,0eeh,00bh,0edh,0cdh	; 6490  ff.n............
	defb 0ddh,0ddh,003h,0cch,0beh,0bch,0cdh,0ddh,0ddh,00ah,0dch,066h,066h,003h,061h,01ch	; 64a0  ...........ff.a.
	defb 0ddh,0ddh,001h,0cch,0cch,001h,0cbh,0eeh,044h,044h,00ah,0eeh,0eeh,005h,022h,0e6h	; 64b0  ........DD....".
	defb 0e2h,0eeh,0eeh,00ah,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h	; 64c0  ....n...n...n...
	defb 06eh,0eeh,0e2h,0eeh,0e2h,0eeh,0eeh,001h,0e2h,0eeh,0e2h,0eeh,0eeh,001h,06eh,0eeh	; 64d0  n.............n.
	defb 0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,009h,0e2h,0e6h	; 64e0  ..n...n...n.....
	defb 0e2h,02eh,0eeh,0eeh,00bh,0ech,0ddh,0ddh,004h,0dch,0bdh,0bch,0cdh,0ddh,0ddh,00bh	; 64f0  ................
	defb 066h,066h,003h,011h,0bch,0ddh,0ddh,001h,0cch,0cch,001h,0cbh,0e4h,044h,044h,00ah	; 6500  ff...........DD.
	defb 0eeh,0eeh,005h,022h,0e6h,0e2h,0eeh,0eeh,00ah,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh	; 6510  ...".....n...n..
	defb 002h,06eh,022h,022h,003h,0eeh,0eeh,001h,02eh,0e2h,0eeh,0eeh,001h,0e2h,0eeh,02eh	; 6520  .n""............
	defb 0eeh,0e2h,022h,022h,002h,02eh,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh	; 6530  ..""..n...n...n.
	defb 0eeh,009h,0e2h,0e6h,0e2h,02eh,0eeh,0eeh,00bh,0ech,0ddh,0ddh,004h,0dch,0bbh,0bch	; 6540  ................
	defb 0cdh,0ddh,0ddh,00bh,066h,066h,002h,011h,011h,001h,0cdh,0ddh,0ddh,001h,0cch,0cch	; 6550  ....ff..........
	defb 001h,0cbh,044h,044h,00bh,0eeh,0eeh,005h,022h,0e6h,0e2h,0eeh,0eeh,00ah,06eh,0eeh	; 6560  ..DD....".....n.
	defb 0eeh,002h,06eh,0eeh,0eeh,002h,062h,0eeh,0eeh,003h,02eh,0eeh,02eh,0e2h,0eeh,0eeh	; 6570  ..n...b.........
	defb 001h,0e2h,0eeh,02eh,0eeh,02eh,0eeh,0eeh,002h,0e2h,06eh,0eeh,0eeh,002h,06eh,0eeh	; 6580  ..........n...n.
	defb 0eeh,002h,06eh,0eeh,0eeh,009h,0e2h,0e6h,0e2h,02eh,0eeh,0eeh,00bh,0ech,0ddh,0ddh	; 6590  ..n.............
	defb 004h,0dch,0cbh,0cch,0cdh,0ddh,0ddh,00bh,0c6h,066h,011h,011h,001h,01bh,0cdh,0ddh	; 65a0  .........f......
	defb 0ddh,001h,0cch,0cch,001h,0cbh,044h,044h,00bh,0eeh,0eeh,005h,022h,0e6h,0e2h,0eeh	; 65b0  ......DD...."...
	defb 0eeh,00ah,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,062h,0eeh,0eeh,003h,02eh,0e2h	; 65c0  ..n...n...b.....
	defb 02eh,0e2h,0eeh,0eeh,001h,0e2h,0eeh,022h,0eeh,02eh,0eeh,0eeh,002h,0e2h,06eh,0eeh	; 65d0  ......."......n.
	defb 0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,009h,0e2h,0e6h,0e2h,02eh,0eeh,0eeh	; 65e0  ..n...n.........
	defb 00bh,0dch,0ddh,0ddh,004h,0dch,0cbh,0cch,0cdh,0ddh,0ddh,00bh,0d1h,011h,011h,002h	; 65f0  ................
	defb 0bch,0ddh,0ddh,002h,0cch,0cch,001h,0cbh,044h,044h,00bh,04eh,0eeh,0eeh,004h,022h	; 6600  ........DD.N..."
	defb 0e6h,0e2h,0eeh,0eeh,00ah,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,062h,0eeh,0eeh	; 6610  .....n...n...b..
	defb 003h,02eh,02eh,001h,0e2h,0e2h,001h,0eeh,0eeh,001h,0e2h,0e2h,001h,0eeh,02eh,02eh	; 6620  ................
	defb 001h,0eeh,0eeh,002h,0e2h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh	; 6630  .....n...n...n..
	defb 009h,0e2h,0e6h,0e2h,02eh,0eeh,0eeh,00bh,0cdh,0ddh,0ddh,005h,0cbh,0cch,0cdh,0ddh	; 6640  ................
	defb 0ddh,00bh,0d1h,011h,011h,001h,01bh,0cch,0ddh,0ddh,002h,0cch,0cch,001h,0cbh,044h	; 6650  ...............D
	defb 044h,00ch,0eeh,0eeh,004h,022h,0e6h,0e2h,0eeh,0eeh,00ah,06eh,0eeh,0eeh,002h,06eh	; 6660  D....".....n...n
	defb 0eeh,0eeh,002h,062h,0eeh,0eeh,003h,022h,0eeh,0e2h,0e2h,001h,0eeh,0eeh,001h,0e2h	; 6670  ...b..."........
	defb 0e2h,001h,0eeh,0e2h,02eh,0eeh,0eeh,002h,0e2h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh	; 6680  .........n...n..
	defb 002h,06eh,0eeh,0eeh,009h,0e2h,0e6h,0e2h,02eh,0eeh,0eeh,00bh,0cdh,0ddh,0ddh,005h	; 6690  .n..............
	defb 0cbh,0cch,0cdh,0ddh,0ddh,00bh,0dch,011h,011h,001h,0abh,0cch,0ddh,0ddh,002h,0cch	; 66a0  ................
	defb 0cch,001h,0cbh,044h,044h,00ch,0eeh,0eeh,004h,022h,0e6h,0e2h,0eeh,0eeh,00ah,06eh	; 66b0  ...DD....".....n
	defb 0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,062h,0eeh,0eeh,003h,022h,022h,002h,0e2h,0eeh	; 66c0  ...n...b...""...
	defb 0eeh,001h,0e2h,0e2h,001h,022h,022h,001h,02eh,0eeh,0eeh,002h,0e2h,06eh,0eeh,0eeh	; 66d0  .....""......n..
	defb 002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,009h,0e2h,0e6h,0e2h,02eh,0eeh,0eeh,007h	; 66e0  .n...n..........
	defb 0e5h,055h,055h,001h,0eeh,0cdh,0ddh,0ddh,005h,0cbh,0bch,0cdh,0ddh,0ddh,00ch,011h	; 66f0  .UU.............
	defb 0abh,0bch,0cdh,0ddh,0ddh,002h,0cch,0cch,001h,0cbh,044h,044h,00ch,04eh,0eeh,0eeh	; 6700  ..........DD.N..
	defb 003h,022h,0e6h,0e2h,0eeh,0eeh,00ah,066h,066h,007h,062h,0eeh,0eeh,003h,022h,022h	; 6710  .".....ff.b...""
	defb 002h,0e2h,0eeh,0eeh,001h,0e2h,0e2h,001h,022h,022h,001h,02eh,0eeh,0eeh,002h,0e2h	; 6720  ........""......
	defb 066h,066h,007h,06eh,0eeh,0eeh,009h,0e2h,0e6h,0e2h,02eh,0eeh,0eeh,007h,055h,066h	; 6730  ff.n..........Uf
	defb 066h,001h,055h,0cdh,0ddh,0ddh,005h,0cbh,0bch,0cch,0ddh,0ddh,00ch,0aah,0abh,0cch	; 6740  f.U.............
	defb 0cdh,0ddh,0ddh,002h,0cch,0cch,001h,0cbh,044h,044h,00dh,0eeh,0eeh,003h,022h,0e6h	; 6750  ........DD....".
	defb 0e2h,0eeh,0eeh,00ah,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,062h,0eeh,0eeh,003h	; 6760  ....n...n...b...
	defb 022h,0eeh,0e2h,0e2h,001h,0eeh,0eeh,001h,0e2h,0e2h,001h,0eeh,0e2h,02eh,0eeh,0eeh	; 6770  "...............
	defb 002h,0e2h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,009h,0e2h,0e6h	; 6780  ..n...n...n.....
	defb 0e2h,02eh,0eeh,0eeh,008h,066h,066h,002h,0cch,0ddh,0ddh,004h,0dch,0cbh,0bch,0cch	; 6790  .....ff.........
	defb 0ddh,0ddh,00ch,0dah,0bbh,0cch,0cdh,0ddh,0ddh,002h,0cch,0cch,001h,0bdh,044h,044h	; 67a0  ..............DD
	defb 00dh,04eh,0eeh,0eeh,002h,022h,0e6h,0e2h,0eeh,0eeh,00ah,06eh,0eeh,0eeh,002h,06eh	; 67b0  .N...".....n...n
	defb 0eeh,0eeh,002h,062h,0eeh,0eeh,003h,02eh,02eh,001h,0e2h,0e2h,001h,0eeh,0eeh,001h	; 67c0  ...b............
	defb 0e2h,0e2h,001h,0eeh,02eh,02eh,001h,0eeh,0eeh,002h,0e2h,06eh,0eeh,0eeh,002h,06eh	; 67d0  ...........n...n
	defb 0eeh,0eeh,002h,06eh,0eeh,0eeh,009h,0e2h,0e6h,0e2h,02eh,0eeh,0eeh,00ah,066h,0bch	; 67e0  ...n..........f.
	defb 0cch,0ddh,0ddh,003h,0dch,0bch,0bch,001h,0cch,0ddh,0ddh,00ch,0dah,0bch,0cch,0cdh	; 67f0  ................
	defb 0ddh,0ddh,002h,0cch,0cch,001h,0b4h,044h,044h,00eh,0eeh,0eeh,002h,022h,0e6h,0e2h	; 6800  .......DD...."..
	defb 0eeh,0eeh,00ah,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,062h,0eeh,0eeh,003h,02eh	; 6810  ...n...n...b....
	defb 0e2h,0e2h,002h,0eeh,0eeh,001h,0e2h,0e2h,002h,0eeh,02eh,0eeh,0eeh,002h,0e2h,06eh	; 6820  ...............n
	defb 0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,009h,0e2h,0e6h,0e2h,02eh,0eeh	; 6830  ...n...n........
	defb 0eeh,00bh,0bch,0cch,0cch,001h,0cdh,0ddh,0ddh,001h,0dch,0bch,0bch,001h,0cch,0ddh	; 6840  ................
	defb 0ddh,00ch,0dah,0bch,0cch,0ddh,0ddh,003h,0cch,0cch,001h,0b4h,044h,044h,00eh,04eh	; 6850  ............DD.N
	defb 0eeh,0eeh,001h,022h,0e6h,0e2h,0eeh,0eeh,00ah,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh	; 6860  ...".....n...n..
	defb 002h,062h,0eeh,0eeh,003h,02eh,0eeh,022h,0e2h,0eeh,0eeh,001h,0e2h,0e2h,001h,02eh	; 6870  .b....."........
	defb 0eeh,02eh,0eeh,0eeh,002h,0e2h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh	; 6880  ......n...n...n.
	defb 0eeh,009h,0e2h,0e6h,0e2h,02eh,0eeh,0eeh,00bh,0ebh,0bbh,0cch,0cch,001h,0cdh,0ddh	; 6890  ................
	defb 0cch,0b5h,055h,0cch,0ddh,0ddh,00ch,0dbh,0bch,0cch,0ddh,0ddh,003h,0cch,0cch,001h	; 68a0  ..U.............
	defb 0b4h,044h,044h,00fh,0eeh,0eeh,001h,022h,0e6h,0e2h,0eeh,0eeh,00ah,06eh,0eeh,0eeh	; 68b0  .DD....".....n..
	defb 002h,06eh,0eeh,0eeh,002h,062h,0eeh,0eeh,003h,02eh,0eeh,0e2h,0e2h,001h,0eeh,0eeh	; 68c0  .n...b..........
	defb 001h,0e2h,0e2h,001h,0eeh,0eeh,001h,02eh,0eeh,0eeh,002h,0e2h,06eh,0eeh,0eeh,002h	; 68d0  ............n...
	defb 06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,009h,0e2h,0e6h,0e2h,02eh,0eeh,0eeh,00ch,0ebh	; 68e0  n...n...........
	defb 0cch,0bch,0cch,0ddh,0cbh,066h,066h,001h,055h,055h,001h,01dh,0ddh,0ddh,00ah,0dbh	; 68f0  .....ff.UU......
	defb 0bch,0cch,0ddh,0ddh,003h,0cch,0cch,001h,0b4h,044h,044h,00fh,04eh,0eeh,022h,0e6h	; 6900  .........DD.N.".
	defb 0e2h,0eeh,0eeh,00ah,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,022h,022h,003h	; 6910  ....n...n...n"".
	defb 0eeh,02eh,0e2h,0e2h,001h,0eeh,0eeh,001h,0e2h,0e2h,001h,0eeh,02eh,0e2h,022h,022h	; 6920  ..............""
	defb 002h,02eh,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,009h,0e2h,0e6h	; 6930  ..n...n...n.....
	defb 0e2h,02eh,0eeh,0eeh,00ch,0ebh,0cch,0bch,0cbh,0ddh,0cbh,066h,066h,003h,011h,01dh	; 6940  ...........ff...
	defb 0ddh,0ddh,00ah,0bch,0cch,0ddh,0ddh,003h,0cch,0cch,001h,0b4h,044h,044h,010h,0eeh	; 6950  ............DD..
	defb 022h,0e6h,0e2h,0eeh,0eeh,00ah,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh	; 6960  ".....n...n...n.
	defb 0eeh,002h,06eh,0eeh,022h,022h,007h,02eh,0eeh,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh	; 6970  ..n.""...n...n..
	defb 002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,009h,0e2h,0e6h,0e2h,02eh,0eeh,0eeh,006h	; 6980  .n...n..........
	defb 04eh,0eeh,0eeh,005h,0bbh,0bch,0cbh,0ddh,0cbh,0cbh,001h,0bbh,066h,066h,001h,011h	; 6990  N...........ff..
	defb 01dh,0ddh,0ddh,00ah,0bch,0cch,0ddh,0ddh,003h,0cch,0cch,001h,0b4h,044h,044h,010h	; 69a0  .............DD.
	defb 0eeh,022h,0e6h,0e2h,0eeh,0eeh,00ah,066h,066h,00dh,02eh,0eeh,0eeh,006h,026h,066h	; 69b0  .".....ff.....&f
	defb 066h,00ch,06eh,0eeh,0eeh,009h,0e2h,0e6h,0e2h,02eh,0eeh,0eeh,00eh,0bch,0cbh,0ddh	; 69c0  f.n.............
	defb 0bch,0cbh,0bbh,0cch,0cdh,0ddh,0ddh,00ch,0bch,0cch,0ddh,0ddh,003h,0cch,0cch,001h	; 69d0  ................
	defb 0b4h,044h,044h,010h,0eeh,022h,0e6h,0e2h,0eeh,0eeh,00ah,06eh,0eeh,0eeh,002h,06eh	; 69e0  .DD..".....n...n
	defb 0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,022h,022h,007h,02eh,0eeh,06eh,0eeh	; 69f0  ...n...n.""...n.
	defb 0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,009h,0e2h,0e6h	; 6a00  ..n...n...n.....
	defb 0e2h,02eh,0eeh,0eeh,006h,04eh,0eeh,0eeh,006h,0ebh,0bbh,0cdh,0bch,0beh,0bbh,0cch	; 6a10  .....N..........
	defb 0cch,001h,0ddh,0ddh,00ch,0bch,0cch,0ddh,0ddh,003h,0cch,0cch,001h,0b4h,044h,044h	; 6a20  ..............DD
	defb 010h,04eh,022h,0e6h,0e2h,0eeh,0eeh,00ah,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h	; 6a30  .N".....n...n...
	defb 06eh,0eeh,0eeh,002h,06eh,0eeh,02eh,0eeh,0eeh,006h,02eh,0eeh,06eh,0eeh,0eeh,002h	; 6a40  n...n.......n...
	defb 06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,009h,0e2h,0e6h,0e2h,02eh	; 6a50  n...n...n.......
	defb 0eeh,0eeh,00fh,0ebh,0cch,0bbh,0eeh,0bbh,0cch,0cch,001h,0ddh,0ddh,00ch,0bch,0cch	; 6a60  ................
	defb 0ddh,0ddh,003h,0cch,0cch,001h,0b4h,044h,044h,010h,04eh,022h,0e6h,0e2h,0eeh,0eeh	; 6a70  .......DD.N"....
	defb 00ah,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,02eh	; 6a80  .n...n...n...n..
	defb 0eeh,0eeh,006h,02eh,0eeh,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh	; 6a90  .....n...n...n..
	defb 002h,06eh,0eeh,0eeh,009h,0e2h,0e6h,0e2h,02eh,0eeh,0eeh,007h,04eh,0eeh,0eeh,006h	; 6aa0  .n..........N...
	defb 0ebh,0cch,0beh,0eeh,0dbh,0bch,0cch,0ddh,0ddh,00ch,0bbh,0cch,0ddh,0ddh,003h,0cch	; 6ab0  ................
	defb 0cch,001h,0b4h,044h,044h,010h,04eh,022h,0e6h,0e2h,0eeh,0eeh,00ah,06eh,0eeh,0eeh	; 6ac0  ...DD.N".....n..
	defb 002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,022h,022h,007h,02eh,0eeh	; 6ad0  .n...n...n.""...
	defb 06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,009h	; 6ae0  n...n...n...n...
	defb 0e2h,0e6h,0e2h,02eh,0eeh,0eeh,007h,04eh,0eeh,0eeh,006h,0ebh,0cch,0beh,0eeh,0ebh	; 6af0  .......N........
	defb 0bch,0cch,0ddh,0ddh,00ch,0dbh,0cch,0ddh,0ddh,002h,0dch,0cch,0cch,001h,0b4h,044h	; 6b00  ...............D
	defb 044h,010h,0eeh,022h,0e6h,0e2h,0eeh,0eeh,00ah,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh	; 6b10  D..".....n...n..
	defb 002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh	; 6b20  .n...n...n...n..
	defb 002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh	; 6b30  .n...n...n...n..
	defb 009h,0e2h,0e6h,0e2h,02eh,0eeh,0eeh,010h,0bbh,0eeh,0eeh,001h,0ebh,0bch,0cch,0cdh	; 6b40  ................
	defb 0ddh,0ddh,00bh,0dbh,0cch,0ddh,0ddh,002h,0dch,0cch,0cch,001h,0b4h,044h,044h,010h	; 6b50  .............DD.
	defb 0eeh,022h,0e6h,0e2h,0eeh,0eeh,00ah,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh	; 6b60  .".....n...n...n
	defb 0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh	; 6b70  ...n...n...n...n
	defb 0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,009h,0e2h	; 6b80  ...n...n...n....
	defb 0e6h,0e2h,02eh,0eeh,0eeh,013h,0ebh,0bch,0cch,0cdh,0ddh,0ddh,00bh,0dbh,0cch,0ddh	; 6b90  ................
	defb 0ddh,002h,0dch,0cch,0cch,001h,0b4h,044h,044h,010h,0eeh,022h,0e6h,0e2h,0eeh,0eeh	; 6ba0  .......DD.."....
	defb 00ah,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh	; 6bb0  .n...n...n...n..
	defb 002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh	; 6bc0  .n...n...n...n..
	defb 002h,06eh,0eeh,0eeh,002h,06eh,0eeh,0eeh,009h,0e2h,0e6h,0e2h,02eh,0eeh,0eeh,013h	; 6bd0  .n...n..........
	defb 0edh,0bbh,0cch,0cdh,0ddh,0ddh,00bh,0dbh,0cch,0ddh,0ddh,002h,0dch,0cch,0cbh,0d4h	; 6be0  ................
	defb 044h,044h,00fh,04eh,0eeh,022h,0e6h,0e2h,0eeh,0eeh,00ah,066h,066h,023h,06eh,0eeh	; 6bf0  DD.N.".....ff#n.
	defb 0eeh,009h,0e2h,0e6h,0e2h,02eh,0eeh,0eeh,013h,0edh,0bbh,0cch,0cdh,0ddh,0ddh,00bh	; 6c00  ................
	defb 0dbh,0cch,0cdh,0ddh,0ddh,001h,0dch,0cch,0cbh,044h,044h,010h,04eh,0eeh,022h,0e6h	; 6c10  .........DD.N.".
	defb 0e2h,0eeh,0eeh,039h,0e2h,0e6h,0e2h,02eh,0eeh,0eeh,014h,0bbh,0cch,0cch,001h,0ddh	; 6c20  ...9............
	defb 0ddh,00bh,0dbh,0cch,0cdh,0ddh,0ddh,001h,0dch,0cch,0cbh,044h,044h,010h,0eeh,0eeh	; 6c30  ...........DD...
	defb 001h,022h,0e6h,0e2h,0eeh,0eeh,039h,0e2h,0e6h,0e2h,02eh,0eeh,0eeh,014h,0bbh,0cch	; 6c40  ."....9.........
	defb 0cch,001h,0ddh,0ddh,00bh,0dbh,0bch,0cdh,0ddh,0ddh,001h,0dch,0cch,0cbh,044h,044h	; 6c50  ..............DD
	defb 010h,0eeh,0eeh,001h,022h,0e6h,0e2h,022h,022h,03ah,0e6h,0e2h,02eh,0eeh,0eeh,014h	; 6c60  ....".."":......
	defb 0dbh,0bch,0cch,0ddh,0ddh,00ch,0bch,0cdh,0ddh,0ddh,001h,0dch,0cch,0cbh,044h,044h	; 6c70  ..............DD
	defb 00fh,04eh,0eeh,0eeh,001h,022h,0e6h,0eeh,0eeh,03bh,0e6h,0e2h,02eh,0eeh,0eeh,014h	; 6c80  .N..."..........
	defb 0ebh,0bch,0cch,0ddh,0ddh,00ch,0bch,0cdh,0ddh,0ddh,001h,0dch,0cch,0cbh,044h,044h	; 6c90  ..............DD
	defb 00fh,0eeh,0eeh,002h,022h,0e6h,066h,066h,03ch,0e2h,02eh,0eeh,0eeh,014h,0ebh,0bch	; 6ca0  ....".ff<.......
	defb 0cch,0cdh,0ddh,0ddh,00bh,0bch,0cdh,0ddh,0ddh,001h,0dch,0cch,0cbh,044h,044h,00eh	; 6cb0  .............DD.
	defb 04eh,0eeh,0eeh,002h,022h,0eeh,0eeh,03dh,0e2h,02eh,0eeh,0eeh,014h,0ebh,0bch,0cch	; 6cc0  N..."..=........
	defb 0cdh,0ddh,0ddh,00bh,0bch,0cdh,0ddh,0ddh,001h,0dch,0cch,0cbh,044h,044h,00eh,0eeh	; 6cd0  ............DD..
	defb 0eeh,003h,022h,022h,03fh,02eh,0eeh,0eeh,014h,0edh,0bbh,0cch,0cdh,0ddh,0ddh,00bh	; 6ce0  ..""?...........
	defb 0bch,0cdh,0ddh,0ddh,001h,0dch,0cch,0cbh,044h,044h,00eh,0eeh,0eeh,003h,022h,022h	; 6cf0  ........DD....""
	defb 03fh,007h,007h,007h	; 6d00

; ----------------------------------------------------------------------
; DATOS resto_e4b1: Lo que hubiera en el sector. Nadie lo lee
;   0x6d04..0x7a00  (3324 bytes)
DATA_resto_e4b1:
	defb 070h,0c5h,0a8h,007h,007h,007h,007h,007h,06fh,0c6h,0a6h,007h,007h,007h,007h,007h	; 6d04  p.......o.......
	defb 070h,00ch,0a8h,007h,007h,007h,007h,005h,0a5h,0c4h,0a6h,007h,007h,007h,007h,005h	; 6d14  p...............
	defb 0a7h,0c5h,0a8h,007h,007h,007h,0a1h,06ch,0c0h,06ch,0c0h,06ch,0a1h,06ch,00ah,00bh	; 6d24  .......l.l.l.l..
	defb 00ch,00dh,01dh,021h,02ch,02dh,02eh,02fh,030h,031h,030h,022h,01dh,02ch,02dh,02eh	; 6d34  ...!,-./010".,-.
	defb 02fh,030h,031h,031h,025h,007h,008h,000h,000h,009h,006h,007h,008h,01dh,01ch,00eh	; 6d44  /011%...........
	defb 00fh,01dh,021h,02ch,02dh,02eh,02fh,02ah,01dh,026h,022h,01dh,02ch,02dh,02eh,02fh	; 6d54  ..!,-./*.&".,-./
	defb 01dh,027h,025h,024h,007h,008h,000h,000h,007h,008h,000h,000h,044h,06dh,049h,06dh	; 6d64  .'%$........DmIm
	defb 04eh,06dh,053h,06dh,058h,06dh,05dh,06dh,062h,06dh,067h,06dh,070h,06dh,07dh,06dh	; 6d74  NmSmXm]mbmgmpm}m
	defb 082h,06dh,086h,06dh,08bh,06dh,090h,06dh,094h,06dh,099h,06dh,09eh,06dh,0a3h,06dh	; 6d84  .m.m.m.m.m.m.m.m
	defb 0a9h,06dh,0aeh,06dh,0b3h,06dh,0b9h,06dh,0c4h,06dh,0c9h,06dh,0d5h,06dh,0d8h,06dh	; 6d94  .m.m.m.m.m.m.m.m
	defb 0ddh,06dh,0e0h,06dh,0e5h,06dh,0ech,06dh,0f1h,06dh,0f6h,06dh,0fbh,06dh,000h,06eh	; 6da4  .m.m.m.m.m.m.m.n
	defb 005h,06eh,00ah,06eh,00fh,06eh,014h,06eh,019h,06eh,01eh,06eh,023h,06eh,028h,06eh	; 6db4  .n.n.n.n.n.n#n(n
	defb 02bh,06eh,02eh,06eh,031h,06eh,034h,06eh,037h,06eh,03ah,06eh,03fh,06eh,0d8h,06dh	; 6dc4  +n.n1n4n7n:n?n.m
	defb 004h,000h,001h,002h,003h,004h,004h,005h,006h,007h,004h,008h,009h,00ah,00bh,004h	; 6dd4  ................
	defb 00ch,00dh,00eh,003h,004h,00fh,010h,011h,007h,004h,000h,012h,013h,014h,004h,004h	; 6de4  ................
	defb 015h,016h,017h,008h,018h,019h,01ah,0aeh,004h,005h,006h,007h,00ch,01bh,01ch,01dh	; 6df4  ................
	defb 01eh,01fh,020h,021h,022h,023h,0ach,006h,007h,004h,024h,025h,026h,027h,003h,02ch	; 6e04  .. !"#....$%&'.,
	defb 02dh,02eh,004h,028h,029h,02ah,02bh,004h,02fh,030h,031h,032h,003h,037h,038h,039h	; 6e14  -..()*+./012.789
	defb 004h,033h,034h,035h,036h,004h,03ah,03bh,03ch,03dh,004h,03eh,03fh,040h,041h,005h	; 6e24  .3456.:.<=.>?@A.
	defb 042h,043h,044h,006h,007h,004h,045h,046h,047h,048h,004h,049h,04ah,04bh,04ch,005h	; 6e34  BCD...EFGH.IJKL.
	defb 04dh,04eh,04fh,006h,007h,00ah,054h,055h,056h,057h,058h,059h,05ah,05bh,05ch,05dh	; 6e44  MNO...TUVWXYZ[\]
	defb 004h,050h,051h,052h,053h,00bh,05eh,05fh,060h,061h,062h,063h,064h,065h,066h,067h	; 6e54  .PQRS.^_`abcdefg
	defb 053h,002h,0a3h,0a4h,004h,0a7h,0a8h,0a9h,0aah,002h,0a5h,0a6h,004h,06ah,069h,06bh	; 6e64  S............jik
	defb 06ch,006h,06dh,06eh,06fh,070h,071h,072h,004h,004h,005h,068h,069h,004h,073h,074h	; 6e74  l.mnopqr...hi.st
	defb 075h,076h,004h,077h,078h,079h,007h,004h,07bh,07ch,07dh,07eh,004h,083h,084h,085h	; 6e84  uv.wxy..{|}~....
	defb 086h,004h,07fh,080h,081h,082h,004h,087h,088h,089h,007h,004h,004h,08ah,08bh,08ch	; 6e94  ................
	defb 004h,004h,08dh,08eh,08fh,004h,090h,091h,092h,007h,004h,093h,094h,095h,096h,004h	; 6ea4  ................
	defb 097h,098h,099h,09ah,002h,09bh,09ch,002h,09dh,09eh,002h,09fh,0a0h,002h,0a1h,0a2h	; 6eb4  ................
	defb 002h,004h,005h,002h,006h,007h,004h,0afh,005h,006h,007h,004h,004h,0b0h,006h,007h	; 6ec4  ................
	defb 0ddh,021h,000h,0c8h,02ah,030h,0c8h,022h,01bh,0d0h,02ah,032h,0c8h,022h,015h,0d0h	; 6ed4  .!..*0."..*2."..
	defb 0afh,032h,01ah,0d0h,03ah,02ah,0c8h,0e6h,007h,032h,017h,0d0h,03ah,011h,0c8h,0e6h	; 6ee4  .2..:*...2..:...
	defb 004h,032h,019h,0d0h,021h,09ah,06ch,085h,06fh,030h,001h,024h,07eh,023h,066h,06fh	; 6ef4  .2..!.l.o0.$~#fo
	defb 022h,080h,0d1h,0afh,032h,030h,0d2h,032h,05dh,0d2h,03ah,011h,0c8h,00fh,00fh,00fh	; 6f04  "...20.2].:.....
	defb 0e6h,01fh,032h,025h,0d0h,021h,034h,018h,0c3h,0d9h,06eh,0ddh,021h,000h,0c9h,02ah	; 6f14  ..2%.!4...n.!..*
	defb 030h,0c9h,022h,01bh,0d0h,02ah,032h,0c9h,022h,015h,0d0h,03eh,003h,032h,01ah,0d0h	; 6f24  0."..*2."..>.2..
	defb 03ah,02ah,0c9h,0e6h,007h,032h,017h,0d0h,03ah,011h,0c9h,0e6h,004h,032h,019h,0d0h	; 6f34  :*...2..:....2..
	defb 021h,09ah,06ch,085h,06fh,030h,001h,024h,07eh,023h,066h,06fh,022h,080h,0d1h,03eh	; 6f44  !.l.o0.$~#fo"..>
	defb 060h,032h,030h,0d2h,032h,05dh,0d2h,03ah,011h,0c9h,00fh,00fh,00fh,0e6h,01fh,032h	; 6f54  `20.2].:.......2
	defb 026h,0d0h,021h,020h,018h,0edh,05bh,01bh,0d0h,0cdh,07ch,0d1h,0cdh,0bfh,076h,0cdh	; 6f64  &.! ..[...|...v.
	defb 0a3h,06fh,0edh,05bh,01bh,0d0h,01bh,0afh,032h,081h,0d0h,006h,008h,0cdh,00eh,06fh	; 6f74  .o.[....2......o
	defb 006h,008h,0cdh,00eh,06fh,006h,008h,0cdh,00eh,06fh,021h,097h,0d0h,006h,003h,07eh	; 6f84  ....o....o!....~
	defb 0b7h,0c8h,023h,010h,0fah,0afh,0ddh,077h,045h,0c9h,0d9h,006h,020h,021h,082h,0d0h	; 6f94  ..#....wE... !..
	defb 03eh,0ffh,077h,023h,010h,0fch,0d9h,01ah,013h,0d5h,0c5h,021h,02fh,06fh,0e5h,021h	; 6fa4  >.w#.......!/o.!
	defb 051h,06fh,006h,01bh,0beh,038h,016h,023h,010h,0fah,0e1h,0cdh,0b4h,06fh,0c1h,0d1h	; 6fb4  Qo...8.#.....o..
	defb 005h,0c2h,01bh,06fh,03ah,081h,0d0h,0c6h,008h,032h,081h,0d0h,0c9h,0b7h,011h,051h	; 6fc4  ...o:....2.....Q
	defb 06fh,0edh,052h,029h,011h,06dh,06fh,019h,07eh,023h,066h,06fh,0e9h,00ch,012h,018h	; 6fd4  o.R).mo.~#fo....
	defb 01bh,024h,02fh,03ah,045h,050h,054h,05eh,068h,06ah,06dh,077h,07bh,087h,08ah,08dh	; 6fe4  .$/:EPT^hjmw{...
	defb 090h,093h,097h,09bh,0a3h,0a5h,0a7h,0abh,0b1h,0b4h,06fh,080h,071h,073h,072h,00eh	; 6ff4  ..........o.qsr.
	defb 076h,04fh,073h,034h,072h,046h,071h,0f7h,071h,0bfh,071h,0eeh,072h,003h,073h,0a4h	; 7004  vOs4rFq.q.q.r.s.
	defb 072h,04ah,075h,0a4h,075h,07fh,076h,0abh,076h,0e0h,074h,06eh,073h,08fh,073h,0b0h	; 7014  rJu.u.v.v.tns.s.
	defb 073h,0d1h,073h,020h,074h,058h,074h,0edh,06fh,06ch,070h,0aah,070h,00ch,070h,011h	; 7024  s.s tXt.olp.p.p.
	defb 010h,00ah,02ah,013h,0d0h,019h,0ebh,021h,008h,000h,006h,018h,0cdh,020h,0d3h,0c9h	; 7034  ..*....!..... ..
	defb 03ah,082h,0d0h,03ch,0c0h,032h,082h,0d0h,011h,060h,007h,021h,080h,000h,006h,010h	; 7044  :..<.2...`.!....
	defb 0cdh,01ch,077h,03eh,030h,083h,05fh,030h,001h,014h,006h,010h,021h,090h,000h,0cdh	; 7054  ..w>0._0....!...
	defb 03eh,0d3h,011h,000h,008h,021h,090h,001h,006h,020h,0cdh,01ch,077h,011h,028h,008h	; 7064  >....!... ..w.(.
	defb 021h,090h,021h,006h,020h,0cdh,01ch,077h,0c9h,03ah,09fh,0d0h,03ch,0c0h,032h,09fh	; 7074  !.!. ..w.:..<.2.
	defb 0d0h,011h,030h,009h,021h,0b0h,001h,006h,020h,0cdh,01ch,077h,011h,058h,009h,021h	; 7084  ..0.!... ..w.X.!
	defb 0b0h,021h,006h,020h,0cdh,01ch,077h,0c9h,03ah,097h,0d0h,03ch,0c0h,032h,097h,0d0h	; 7094  .!. ..w.:..<.2..
	defb 03eh,002h,0ddh,077h,038h,0ddh,077h,039h,0ddh,077h,045h,001h,058h,000h,0cdh,0e8h	; 70a4  >..w8.w9.wE.X...
	defb 070h,001h,090h,000h,0cdh,0e8h,070h,001h,0c8h,000h,0cdh,0e8h,070h,001h,000h,001h	; 70b4  p.....p.....p...
	defb 0cdh,0e8h,070h,011h,0e8h,005h,021h,0e8h,002h,006h,008h,0cdh,01ch,077h,011h,040h	; 70c4  ..p...!......w.@
	defb 007h,006h,008h,021h,0e8h,022h,0cdh,01ch,077h,03ah,096h,0d0h,03ch,0c0h,032h,096h	; 70d4  ...!."..w:..<.2.
	defb 0d0h,011h,0b8h,004h,021h,0b8h,001h,006h,008h,0cdh,01ch,077h,011h,010h,006h,006h	; 70e4  ....!......w....
	defb 008h,021h,0b8h,021h,0cdh,01ch,077h,0c9h,03ah,098h,0d0h,03ch,0c0h,032h,098h,0d0h	; 70f4  .!.!..w.:..<.2..
	defb 03eh,002h,0ddh,077h,038h,0ddh,077h,039h,0ddh,077h,045h,001h,000h,000h,0cdh,0e8h	; 7104  >..w8.w9.wE.....
	defb 070h,001h,020h,000h,0cdh,0e8h,070h,001h,048h,000h,0cdh,0e8h,070h,001h,080h,000h	; 7114  p. ...p.H...p...
	defb 0cdh,0e8h,070h,001h,0b8h,000h,0cdh,0e8h,070h,001h,0f0h,000h,0cdh,0e8h,070h,001h	; 7124  ..p.....p.....p.
	defb 028h,001h,0cdh,0e8h,070h,0c9h,03ah,099h,0d0h,03ch,0c0h,032h,099h,0d0h,03eh,002h	; 7134  (...p.:..<.2..>.
	defb 0ddh,077h,038h,0ddh,077h,039h,0ddh,077h,045h,001h,010h,000h,0cdh,0e8h,070h,001h	; 7144  .w8.w9.wE.....p.
	defb 030h,000h,0cdh,0e8h,070h,001h,068h,000h,0cdh,0e8h,070h,001h,0a0h,000h,0cdh,0e8h	; 7154  0...p.h...p.....
	defb 070h,001h,0d8h,000h,0cdh,0e8h,070h,001h,010h,001h,0cdh,0e8h,070h,001h,040h,001h	; 7164  p.....p.....p.@.
	defb 0cdh,0e8h,070h,0c9h,02ah,013h,0d0h,009h,011h,0b0h,004h,019h,0ebh,021h,0b0h,001h	; 7174  ..p.*........!..
	defb 009h,0c5h,006h,010h,0cdh,03eh,0d3h,0c1h,011h,008h,006h,02ah,013h,0d0h,009h,019h	; 7184  .....>.....*....
	defb 0ebh,021h,0b0h,021h,009h,006h,010h,0cdh,03eh,0d3h,0c9h,021h,060h,001h,006h,010h	; 7194  .!.!....>..!`...
	defb 0cdh,01ch,077h,03eh,008h,083h,05fh,030h,001h,014h,021h,070h,001h,041h,0cdh,03eh	; 71a4  ..w>.._0..!p.A.>
	defb 0d3h,03eh,008h,083h,05fh,030h,001h,014h,021h,080h,001h,041h,0cdh,03eh,0d3h,0ddh	; 71b4  .>.._0..!..A.>..
	defb 07eh,039h,0b7h,0c8h,021h,000h,021h,03eh,026h,006h,090h,0cdh,046h,0d3h,0ddh,035h	; 71c4  ~9..!.!>&...F..5
	defb 039h,0c9h,03ah,087h,0d0h,03ch,0c0h,032h,087h,0d0h,0cdh,0e0h,074h,006h,030h,011h	; 71d4  9.:..<.2....t.0.
	defb 010h,000h,021h,020h,000h,0cdh,01ch,077h,011h,0f0h,059h,03ah,017h,0d0h,04fh,03ah	; 71e4  ..! ...w..Y:..O:
	defb 019h,0d0h,047h,07bh,090h,030h,001h,015h,091h,05fh,030h,001h,015h,021h,000h,001h	; 71f4  ..G{.0..._0..!..
	defb 006h,040h,0cdh,03eh,0d3h,011h,048h,000h,0cdh,00fh,071h,0c9h,03ah,083h,0d0h,03ch	; 7204  .@.>..H...q.:..<
	defb 0c0h,032h,083h,0d0h,011h,0f0h,059h,03ah,017h,0d0h,04fh,03ah,019h,0d0h,047h,07bh	; 7214  .2....Y:..O:..G{
	defb 090h,030h,001h,015h,091h,05fh,030h,001h,015h,021h,000h,001h,006h,020h,0cdh,03eh	; 7224  .0..._0..!... .>
	defb 0d3h,011h,048h,000h,021h,060h,001h,006h,010h,0cdh,01ch,077h,03eh,008h,083h,05fh	; 7234  ..H.!`.....w>.._
	defb 030h,001h,014h,021h,070h,001h,041h,0cdh,03eh,0d3h,0c9h,03ah,089h,0d0h,03ch,0c0h	; 7244  0..!p.A.>..:..<.
	defb 032h,089h,0d0h,006h,030h,011h,070h,001h,021h,020h,000h,0cdh,01ch,077h,011h,098h	; 7254  2...0.p.! ...w..
	defb 05ah,03ah,017h,0d0h,04fh,03ah,019h,0d0h,007h,047h,07bh,090h,030h,001h,015h,091h	; 7264  Z:..O:...G{.0...
	defb 05fh,030h,001h,015h,021h,000h,001h,006h,060h,0cdh,03eh,0d3h,011h,0a8h,001h,0cdh	; 7274  _0..!...`.>.....
	defb 00fh,071h,0c9h,03ah,088h,0d0h,03ch,0c0h,032h,088h,0d0h,006h,030h,011h,0f0h,001h	; 7284  .q.:..<.2...0...
	defb 021h,020h,000h,0cdh,01ch,077h,011h,000h,05bh,03ah,017h,0d0h,04fh,03ah,019h,0d0h	; 7294  ! ...w..[:..O:..
	defb 007h,083h,030h,001h,014h,091h,05fh,030h,001h,015h,021h,000h,001h,006h,030h,0cdh	; 72a4  ..0..._0..!...0.
	defb 03eh,0d3h,041h,021h,030h,001h,0cdh,03eh,0d3h,011h,028h,002h,0cdh,00fh,071h,0c9h	; 72b4  >.A!0..>..(...q.
	defb 03ah,086h,0d0h,03ch,0c0h,032h,086h,0d0h,0cdh,0e0h,074h,006h,028h,011h,0c0h,000h	; 72c4  :..<.2....t.(...
	defb 021h,020h,000h,0cdh,01ch,077h,011h,038h,05ah,03ah,017h,0d0h,04fh,03ah,019h,0d0h	; 72d4  ! ...w.8Z:..O:..
	defb 083h,030h,001h,014h,091h,05fh,030h,001h,015h,021h,000h,001h,006h,020h,0cdh,03eh	; 72e4  .0..._0..!... .>
	defb 0d3h,041h,021h,020h,001h,0cdh,03eh,0d3h,011h,0f8h,000h,0cdh,00fh,071h,0c9h,03ah	; 72f4  .A! ..>......q.:
	defb 084h,0d0h,03ch,0c0h,032h,084h,0d0h,011h,038h,05ah,03ah,017h,0d0h,04fh,03ah,019h	; 7304  ..<.2...8Z:..O:.
	defb 0d0h,083h,030h,001h,014h,091h,05fh,030h,001h,015h,021h,000h,001h,006h,020h,0cdh	; 7314  ..0..._0..!... .
	defb 03eh,0d3h,041h,021h,020h,001h,0cdh,03eh,0d3h,011h,0f8h,000h,0cdh,00fh,071h,0c9h	; 7324  >.A! ..>......q.
	defb 03ah,08ch,0d0h,03ch,0c0h,032h,08ch,0d0h,011h,038h,05ah,03ah,017h,0d0h,04fh,03ah	; 7334  :..<.2...8Z:..O:
	defb 019h,0d0h,083h,030h,001h,014h,091h,05fh,030h,001h,015h,021h,000h,001h,006h,020h	; 7344  ...0..._0..!...
	defb 0cdh,03eh,0d3h,041h,021h,020h,001h,0cdh,03eh,0d3h,011h,040h,001h,021h,040h,001h	; 7354  .>.A! ..>..@.!@.
	defb 006h,010h,0cdh,01ch,077h,03eh,008h,083h,05fh,030h,001h,014h,021h,050h,001h,041h	; 7364  ....w>.._0..!P.A
	defb 0cdh,03eh,0d3h,011h,0f8h,000h,0cdh,00fh,071h,0c9h,03ah,08ah,0d0h,03ch,0c0h,032h	; 7374  .>......q.:..<.2
	defb 08ah,0d0h,0afh,011h,038h,003h,0cdh,017h,077h,03eh,004h,0cdh,02eh,076h,0c9h,03ah	; 7384  ....8...w>...v.:
	defb 08bh,0d0h,03ch,0c0h,032h,08bh,0d0h,011h,0f0h,059h,03ah,017h,0d0h,04fh,03ah,019h	; 7394  ..<.2....Y:..O:.
	defb 0d0h,047h,07bh,090h,030h,001h,015h,091h,05fh,030h,001h,015h,021h,000h,001h,006h	; 73a4  .G{.0..._0..!...
	defb 020h,0cdh,03eh,0d3h,041h,021h,020h,001h,0cdh,03eh,0d3h,011h,090h,000h,021h,040h	; 73b4   .>.A! ..>....!@
	defb 001h,006h,010h,0cdh,01ch,077h,03eh,008h,083h,05fh,030h,001h,014h,021h,050h,001h	; 73c4  .....w>.._0..!P.
	defb 041h,0cdh,03eh,0d3h,011h,048h,000h,0cdh,00fh,071h,0c9h,03ah,090h,0d0h,03ch,0c0h	; 73d4  A.>..H...q.:..<.
	defb 032h,090h,0d0h,011h,070h,002h,021h,040h,002h,006h,0c0h,0cdh,01ch,077h,011h,028h	; 73e4  2...p.!@.....w.(
	defb 00ch,021h,040h,022h,006h,0c0h,0cdh,01ch,077h,0c9h,03ah,095h,0d0h,03ch,0c0h,032h	; 73f4  .!@"....w.:..<.2
	defb 095h,0d0h,021h,0c0h,001h,011h,092h,00ah,0cdh,090h,074h,021h,0c0h,021h,011h,07ah	; 7404  ..!.......t!.!.z
	defb 00bh,0cdh,090h,074h,0cdh,009h,074h,0cdh,04dh,070h,0c9h,03ah,09ah,0d0h,03ch,0c0h	; 7414  ...t..t.Mp.:..<.
	defb 032h,09ah,0d0h,021h,0c0h,001h,011h,080h,00ah,0cdh,090h,074h,021h,0c0h,021h,011h	; 7424  2..!.......t!.!.
	defb 068h,00bh,0cdh,090h,074h,0cdh,0f2h,073h,0cdh,04dh,070h,0c9h,03ah,09bh,0d0h,03ch	; 7434  h...t..s.Mp.:..<
	defb 0c0h,032h,09bh,0d0h,021h,0f0h,001h,011h,0a8h,00ah,0cdh,090h,074h,021h,0f0h,021h	; 7444  .2..!.......t!.!
	defb 011h,090h,00bh,0cdh,090h,074h,0cdh,0f2h,073h,0cdh,04dh,070h,0c9h,03ah,09ch,0d0h	; 7454  .....t..s.Mp.:..
	defb 03ch,0c0h,032h,09ch,0d0h,021h,0f0h,001h,011h,0c0h,00ah,0cdh,090h,074h,021h,0f0h	; 7464  <.2..!.......t!.
	defb 021h,011h,0a8h,00bh,0cdh,090h,074h,0cdh,009h,074h,0cdh,04dh,070h,0c9h,021h,020h	; 7474  !.....t..t.Mp.!
	defb 002h,011h,058h,00ah,006h,010h,0cdh,01ch,077h,021h,020h,022h,011h,040h,00bh,006h	; 7484  ..X.....w! ".@..
	defb 010h,0cdh,01ch,077h,0c9h,021h,020h,002h,011h,068h,00ah,006h,010h,0cdh,01ch,077h	; 7494  ...w.! ..h.....w
	defb 021h,020h,022h,011h,050h,00bh,006h,010h,0cdh,01ch,077h,0c9h,03ah,09dh,0d0h,03ch	; 74a4  ! ".P.....w.:..<
	defb 0c0h,032h,09dh,0d0h,021h,030h,002h,011h,090h,00ah,006h,008h,0cdh,01ch,077h,021h	; 74b4  .2..!0........w!
	defb 030h,022h,011h,078h,00bh,006h,008h,0cdh,01ch,077h,021h,038h,002h,011h,0f0h,00ah	; 74c4  0".x.....w!8....
	defb 006h,008h,0cdh,01ch,077h,021h,038h,022h,011h,0d8h,00bh,006h,008h,0cdh,01ch,077h	; 74d4  ....w!8".......w
	defb 0cdh,04dh,070h,0c9h,03ah,09eh,0d0h,03ch,0c0h,032h,09eh,0d0h,021h,030h,002h,011h	; 74e4  .Mp.:..<.2..!0..
	defb 0c0h,00ah,006h,008h,0cdh,01ch,077h,021h,030h,022h,011h,0a8h,00bh,006h,008h,0cdh	; 74f4  ......w!0"......
	defb 01ch,077h,021h,038h,002h,011h,020h,00bh,006h,008h,0cdh,01ch,077h,021h,038h,022h	; 7504  .w!8.. .....w!8"
	defb 011h,008h,00ch,006h,008h,0cdh,01ch,077h,0cdh,04dh,070h,0c9h,0e5h,006h,018h,0cdh	; 7514  .......w.Mp.....
	defb 01ch,077h,03eh,048h,083h,05fh,030h,001h,014h,0e1h,03eh,018h,085h,06fh,030h,001h	; 7524  .w>H._0...>..o0.
	defb 024h,006h,018h,0cdh,03eh,0d3h,0c9h,021h,040h,002h,011h,090h,00ah,006h,018h,0cdh	; 7534  $...>..!@.......
	defb 01ch,077h,03eh,048h,083h,05fh,030h,001h,014h,021h,058h,002h,006h,018h,0cdh,03eh	; 7544  .w>H._0..!X....>
	defb 0d3h,021h,040h,022h,011h,078h,00bh,006h,018h,0cdh,01ch,077h,03eh,048h,083h,05fh	; 7554  .!@".x.....w>H._
	defb 030h,001h,014h,021h,058h,022h,006h,018h,0cdh,03eh,0d3h,0c9h,03ah,091h,0d0h,03ch	; 7564  0..!X"...>..:..<
	defb 0c0h,032h,091h,0d0h,021h,040h,002h,011h,050h,008h,006h,030h,0cdh,01ch,077h,03eh	; 7574  .2..!@..P..0..w>
	defb 008h,083h,05fh,030h,001h,014h,021h,040h,022h,006h,030h,0cdh,03eh,0d3h,0c9h,03ah	; 7584  .._0..!@".0.>..:
	defb 094h,0d0h,03ch,0c0h,032h,094h,0d0h,011h,080h,007h,021h,0a0h,000h,006h,010h,0cdh	; 7594  ..<.2.....!.....
	defb 01ch,077h,03eh,030h,083h,05fh,030h,001h,014h,006h,010h,021h,0b0h,000h,0cdh,03eh	; 75a4  .w>0._0....!...>
	defb 0d3h,011h,0e8h,047h,03ah,017h,0d0h,01fh,030h,001h,01bh,021h,058h,000h,006h,008h	; 75b4  ...G:...0..!X...
	defb 0cdh,03eh,0d3h,011h,07ah,056h,03ah,017h,0d0h,01fh,030h,001h,01bh,021h,0e0h,000h	; 75c4  .>..zV:...0..!..
	defb 006h,008h,0cdh,03eh,0d3h,0c9h,03ah,092h,0d0h,03ch,0c0h,032h,092h,0d0h,0cdh,003h	; 75d4  ...>..:..<.2....
	defb 075h,011h,0e8h,047h,021h,060h,000h,0cdh,0feh,075h,011h,0d8h,054h,021h,060h,020h	; 75e4  u..G!`...u..T!`
	defb 0cdh,0feh,075h,011h,080h,009h,021h,070h,000h,006h,008h,0cdh,01ch,077h,011h,0d8h	; 75f4  ..u...!p.....w..
	defb 054h,021h,070h,020h,0cdh,0feh,075h,011h,070h,007h,021h,0c0h,000h,006h,008h,0cdh	; 7604  T!p ..u.p.!.....
	defb 01ch,077h,011h,0d8h,054h,021h,0c0h,020h,0cdh,0feh,075h,011h,0b0h,007h,021h,0c8h	; 7614  .w..T!. ..u...!.
	defb 000h,006h,008h,0cdh,01ch,077h,011h,0d8h,054h,021h,0c8h,020h,0cdh,0feh,075h,0c9h	; 7624  .....w..T!. ..u.
	defb 03ah,093h,0d0h,03ch,0c0h,032h,093h,0d0h,0cdh,003h,075h,011h,0f0h,047h,021h,068h	; 7634  :..<.2....u..G!h
	defb 000h,0cdh,0feh,075h,021h,068h,020h,011h,0e0h,054h,0cdh,0feh,075h,011h,0e8h,009h	; 7644  ...u!h ..T..u...
	defb 021h,078h,000h,006h,008h,0cdh,01ch,077h,021h,078h,020h,011h,0e0h,054h,0cdh,0feh	; 7654  !x.....w!x ..T..
	defb 075h,011h,090h,007h,021h,0d0h,000h,006h,008h,0cdh,01ch,077h,011h,0e0h,054h,021h	; 7664  u...!......w..T!
	defb 0d0h,020h,0cdh,0feh,075h,011h,0d0h,007h,021h,0d8h,000h,006h,008h,0cdh,01ch,077h	; 7674  . ..u...!......w
	defb 011h,0e0h,054h,021h,0d8h,020h,0cdh,0feh,075h,0c9h,03ah,017h,0d0h,04fh,07bh,091h	; 7684  ..T!. ..u.:..O{.
	defb 030h,001h,015h,05fh,006h,008h,0cdh,03eh,0d3h,0c9h,03ah,085h,0d0h,03ch,0c0h,032h	; 7694  0.._...>..:..<.2
	defb 085h,0d0h,0ddh,07eh,03bh,021h,038h,003h,0b7h,028h,007h,011h,050h,000h,019h,03dh	; 76a4  ...~.!8..(..P..=
	defb 020h,0fch,0ebh,0cdh,017h,077h,0fbh,0ddh,07eh,03bh,087h,021h,075h,076h,085h,06fh	; 76b4   ....w..~..!uv.o
	defb 030h,001h,024h,05eh,023h,056h,03ah,017h,0d0h,04fh,0c6h,018h,04fh,047h,021h,040h	; 76c4  0.$^#V:..O..OG!@
	defb 022h,0cdh,070h,0d2h,07ah,0d3h,098h,010h,0fch,0cdh,06dh,076h,006h,008h,07ah,0d3h	; 76d4  ".p.z.....mv..z.
	defb 098h,010h,0fch,03ah,019h,0d0h,0e6h,004h,028h,001h,05ah,0cdh,06dh,076h,03eh,036h	; 76e4  ...:....(.Z.mv>6
	defb 091h,047h,07ah,0d3h,098h,010h,0fch,0fbh,0c9h,006h,010h,07bh,0d3h,098h,010h,0fch	; 76f4  .Gz........{....
	defb 0c9h,07eh,02eh,0fbh,02bh,0fbh,02bh,0fbh,02bh,076h,066h,03ah,08dh,0d0h,03ch,0c0h	; 7704  .~..+.+.+vf:..<.
	defb 032h,08dh,0d0h,0cdh,003h,075h,006h,028h,011h,080h,004h,021h,020h,000h,0cdh,01ch	; 7714  2....u.(...! ...
	defb 077h,011h,0a0h,009h,0cdh,017h,077h,021h,040h,022h,0cdh,070h,0d2h,03eh,0a6h,006h	; 7724  w.....w!@".p.>..
	defb 048h,0d3h,098h,010h,0fch,0fbh,0c9h,03ah,08fh,0d0h,03ch,0c0h,032h,08fh,0d0h,011h	; 7734  H......:..<.2...
	defb 028h,00ah,006h,030h,021h,020h,000h,0cdh,01ch,077h,0c9h,03ah,019h,0d0h,0e6h,004h	; 7744  (..0! ...w.:....
	defb 028h,005h,021h,0f8h,04ch,018h,003h,021h,008h,040h,03ah,017h,0d0h,04fh,07dh,091h	; 7754  (.!.L..!.@:..O}.
	defb 030h,001h,025h,06fh,022h,013h,0d0h,0ebh,021h,0e8h,000h,006h,008h,0cdh,020h,0d3h	; 7764  0.%o"...!..... .
	defb 0c9h,0cdh,007h,077h,0ddh,07eh,013h,0c6h,010h,0ddh,077h,00eh,0c9h,0cdh,007h,077h	; 7774  ...w.~....w....w
	defb 0ddh,07eh,013h,0c6h,008h,0ddh,077h,00eh,0c9h,0cdh,007h,077h,0ddh,07eh,013h,0ddh	; 7784  .~....w....w.~..
	defb 077h,00eh,0c9h,0ddh,07eh,05ah,0b7h,0c8h,0f1h,0c9h,021h,040h,022h,006h,050h,0cdh	; 7794  w...~Z....!@".P.
	defb 01ch,077h,0c9h,021h,040h,002h,006h,050h,0e5h,02ah,013h,0d0h,019h,0ebh,0e1h,0cdh	; 77a4  .w.!@..P.*......
	defb 03eh,0d3h,0c9h,0ddh,0e5h,0e1h,06fh,07ch,0feh,0c8h,07dh,020h,035h,0f5h,021h,090h	; 77b4  >.....o|..} 5.!.
	defb 077h,085h,06fh,030h,001h,024h,07eh,032h,0aeh,0d0h,021h,056h,07fh,085h,06fh,030h	; 77c4  w.o0.$~2..!V..o0
	defb 001h,024h,0cdh,0bfh,0d4h,0f1h,0f5h,02eh,000h,057h,01fh,0cbh,01dh,082h,0c6h,080h	; 77d4  .$.......W......
	defb 067h,0cdh,0ach,0d2h,00eh,09ch,011h,080h,09ah,0dbh,098h,012h,013h,079h,0bah,020h	; 77e4  g............y.
	defb 0f8h,0f1h,021h,008h,097h,087h,085h,06fh,030h,001h,024h,04eh,023h,046h,023h,05eh	; 77f4  ..!....o0.$N#F#^
	defb 023h,056h,069h,060h,013h,0cdh,0ach,0d2h,0dbh,098h,0fbh,0ddh,073h,04bh,0ddh,072h	; 7804  #Vi`........sK.r
	defb 04ch,0ddh,077h,02ch,023h,0ddh,075h,02dh,0ddh,074h,02eh,0c9h,000h,000h,000h,000h	; 7814  L.w,#.u-.t......
	defb 020h,000h,020h,000h,020h,020h,000h,020h,000h,040h,040h,040h,0ddh,07eh,04fh,0b7h	; 7824   . .  . .@@@.~O.
	defb 0c0h,0ddh,07eh,043h,00fh,030h,012h,0cdh,0ech,077h,030h,023h,0ddh,07eh,05bh,0b7h	; 7834  ..~C.0...w0#.~[.
	defb 0c0h,03ch,0ddh,077h,05bh,0cdh,030h,098h,0c9h,00fh,00fh,030h,012h,0cdh,00ch,078h	; 7844  .<.w[.0....0...x
	defb 030h,00dh,0ddh,07eh,05bh,0b7h,0c0h,03ch,0ddh,077h,05bh,0cdh,030h,098h,0c9h,03ah	; 7854  0..~[..<.w[.0..:
	defb 022h,0d0h,0b7h,028h,00eh,03dh,03eh,021h,020h,002h,03eh,024h,0ddh,077h,043h,0cdh	; 7864  "..(.=>! .>$.wC.
	defb 030h,098h,0c9h,0afh,0ddh,077h,05bh,0c9h,02ah,01dh,0d0h,0cdh,0b0h,0d2h,0dbh,098h	; 7874  0....w[.*.......
	defb 0fbh,057h,0d6h,060h,038h,001h,057h,03eh,031h,0bah,0d0h,0ddh,07eh,045h,0feh,002h	; 7884  .W.`8.W>1...~E..
	defb 028h,002h,037h,0c9h,03eh,045h,0bah,0c9h,02ah,01fh,0d0h,0cdh,0b0h,0d2h,0dbh,098h	; 7894  (.7.>E..*.......
	defb 0fbh,057h,0d6h,060h,038h,001h,057h,03eh,031h,0bah,0d0h,0ddh,07eh,045h,0feh,002h	; 78a4  .W.`8.W>1...~E..
	defb 028h,002h,037h,0c9h,03eh,053h,0bah,0c9h,02ah,000h,0d0h,07ch,006h,020h,0b7h,03eh	; 78b4  (.7.>S..*..|. .>
	defb 014h,020h,004h,03eh,00ah,006h,006h,0cdh,075h,093h,0cdh,0b7h,08eh,0c9h,02eh,030h	; 78c4  . .>....u......0
	defb 0ddh,066h,033h,04eh,02ch,02ch,07eh,0c6h,00ah,06fh,07eh,0ddh,077h,040h,03eh,00dh	; 78d4  .f3N,,~..o~.w@>.
	defb 081h,06fh,07eh,0ddh,077h,03fh,0feh,004h,0c0h,0afh,0ddh,077h,04fh,0c9h,0ddh,07eh	; 78e4  .o~.w?.....wO..~
	defb 03dh,0feh,002h,038h,002h,0afh,0c9h,0ddh,07eh,04fh,0b7h,020h,0f8h,0cdh,0b0h,0d2h	; 78f4  =..8....~O. ....
	defb 0dbh,098h,057h,0d6h,060h,030h,001h,07ah,057h,05fh,0dbh,098h,0fbh,0bah,030h,001h	; 7904  ..W.`0.zW_....0.
	defb 07ah,057h,0d6h,060h,030h,001h,07ah,057h,0feh,032h,030h,00ah,0feh,01ch,028h,004h	; 7914  zW.`0.zW.20...(.
	defb 0feh,01dh,020h,0d1h,0b4h,0c9h,0ddh,07eh,045h,0feh,002h,020h,009h,07ah,0feh,04bh	; 7924  .. ....~E.. .z.K
	defb 038h,01ah,0feh,053h,038h,0bfh,0afh,0ddh,077h,029h,0ddh,077h,024h,0ddh,07eh,05bh	; 7934  8..S8...w).w$.~[
	defb 0b7h,0c0h,03ch,0ddh,077h,05bh,0cdh,030h,098h,0b4h,037h,0c9h,093h,0c8h,018h,0e6h	; 7944  ..<.w[.0..7.....
	defb 0ddh,07eh,03fh,0feh,05ch,030h,033h,0d6h,054h,038h,02fh,067h,0ddh,07eh,040h,0c6h	; 7954  .~?.\03.T8/g.~@.
	defb 003h,087h,087h,087h,04fh,0ddh,07eh,011h,0b9h,030h,01fh,07ch,0ddh,066h,02bh,087h	; 7964  ....O.~..0.|.f+.
	defb 087h,087h,0c6h,008h,0ddh,086h,02ah,030h,001h,024h,0e6h,0f8h,0ddh,077h,041h,0ddh	; 7974  ......*0.$...wA.
	defb 074h,042h,03eh,002h,0ddh,077h,04fh,0ddh,077h,03dh,0ddh,07eh,03dh,0b7h,0c9h,05eh	; 7984  tB>..wO.w=.~=..^
	defb 02ch,056h,02ch,04eh,02ch,07eh,02ch,066h,091h,027h,06fh,030h,001h,025h,0afh,0edh	; 7994  ,V,N,~,f.'o0.%..
	defb 052h,0c9h,0cdh,003h,079h,038h,002h,03eh,010h,008h,0cdh,0f7h,079h,006h,000h,093h	; 79a4  R...y8.>....y...
	defb 030h,004h,006h,004h,018h,005h,0bah,038h,002h,006h,001h,04fh,078h,032h,0a4h,0d0h	; 79b4  0......8...Ox2..
	defb 0ddh,07eh,04fh,0b7h,020h,008h,0cdh,04dh,079h,03ah,0a4h,0d0h,0b0h,047h,03ah,0a5h	; 79c4  .~O. ..My:...G:.
	defb 0d0h,0b7h,028h,002h,0cbh,0e8h,008h,0b0h,0c9h,0afh,0ddh,06eh,02ah,0ddh,066h,02bh	; 79d4  ..(........n*.f+
	defb 0edh,05bh,008h,0d0h,0edh,052h,030h,002h,047h,0c9h,022h,006h,0d0h,0cdh,0ebh,07ch	; 79e4  .[...R0.G."....|
	defb 023h,0ddh,07eh,008h,0b7h,028h,001h,03dh,057h,0ddh,07eh,007h	; 79f4  #.~..(.=W.~.

; ======================================================================
; CODIGO 0x7a00..0x7b1b  (283 bytes)
; ======================================================================


entrada_e4:		; Ha puntuado en el Mundial
	jp premia_e4		;7a00   ; premia_e4: Enhorabuena, puntos de mejora y lo que toque
entrada2_e4:		; El aviso de la mitad del campeonato
	jp aviso_e4		;7a03   ; aviso_e4: Tras la octava
premia_e4:		; Enhorabuena, puntos de mejora y lo que toque
	ld a,080h		;7a06
	call 0a000h		;7a08   ; b03 s_toca: Musica A en el proximo cuadro
	call hueco_fila_e4_7D4F		;7a0b   ; hueco_fila_e4_7D4F
	ld hl,0c70ch		;7a0e   ; 0xC70C J1: nombre, 12 letras
	call di_nombre_e4		;7a11   ; di_nombre_e4: Las doce letras del nombre
	ld a,00bh		;7a14
	call di_e4		;7a16   ; di_e4: Un mensaje
	ld hl,0d0a6h		;7a19   ; 0xD0A6 J1: puntos de mejora
	call premio_e4		;7a1c   ; premio_e4: Dos puntos de mejora por puntuar
	call di_e4		;7a1f   ; di_e4: Un mensaje
	ld hl,0d0a6h		;7a22   ; 0xD0A6 J1: puntos de mejora
	ld bc,0d0a7h		;7a25   ; 0xD0A7 J1: mejoras
	ld d,0c8h		;7a28
	call mejora_e4		;7a2a   ; mejora_e4: Si los puntos pasan del liston de su equipo, una mejora
	call nc,espera_boton2_e4_7E73		;7a2d   ; espera_boton2_e4_7E73
premia_fin_e4:		; Espera, y vuelve con acarreo
	call 0d155h		;7a30   ; b48 cambia_pagina: La que se veia pasa a pintarse, y al reves
	call espera_boton_e4		;7a33   ; espera_boton_e4: Una pausa, y espera un boton
	scf			;7a36   ; acarreo
	ret			;7a37
aviso_e4:		; Tras la octava: a partir de ahora hay que puntuar
	ld a,080h		;7a38
	call 0a000h		;7a3a   ; b03 s_toca: Musica A en el proximo cuadro
	ld a,(0d002h)		;7a3d   ; 0xD002 carrera, 0 a 15
	cp 007h		;7a40
	ret nz			;7a42
	ld a,(0c70bh)		;7a43   ; 0xC70B modo: 0 TESTING, 1 GP, 2 GP(VS), 3 demostracion
	dec a			;7a46
	ret nz			;7a47
	call hueco_fila_e4_7D4F		;7a48   ; hueco_fila_e4_7D4F
	ld a,00ch		;7a4b
	call di_e4		;7a4d   ; di_e4: Un mensaje
	jr premia_fin_e4		;7a50   ; premia_fin_e4: Espera, y vuelve con acarreo
compara_j2_e4:		; A dos: si el rival va peor, no hay consejo
	ld a,(0c70bh)		;7a52   ; 0xC70B modo: 0 TESTING, 1 GP, 2 GP(VS), 3 demostracion
	cp 002h		;7a55
	ret nz			;7a57
	ld e,000h		;7a58
	ld a,(de)			;7a5a
	call puesto_e4		;7a5b   ; puesto_e4: En que puesto del Mundial va el piloto A
	ld b,a			;7a5e
	ld a,d			;7a5f
	xor 001h		;7a60
	ld d,a			;7a62
	ld e,000h		;7a63
	ld a,(de)			;7a65
	call puesto_e4		;7a66   ; puesto_e4: En que puesto del Mundial va el piloto A
	cp b			;7a69
	ret nc			;7a6a
	ld a,(0d002h)		;7a6b   ; 0xD002 carrera, 0 a 15
	add a,00eh		;7a6e
	cp 016h		;7a70
	jr c,consejo4_e4		;7a72   ; consejo4_e4: Lo dice
consejo2_e4:		; Otro numero
	call azar_b_e4		;7a74   ; azar_b_e4: Azar por debajo de B
	cp 016h		;7a77
	jr nc,consejo2_e4		;7a79   ; consejo2_e4: Otro numero
	cp 00fh		;7a7b
	jr nc,consejo4_e4		;7a7d   ; consejo4_e4: Lo dice
consejo3_e4:		; De cuatro en cuatro
	add a,004h		;7a7f
	cp 00fh		;7a81
	jr c,consejo3_e4		;7a83   ; consejo3_e4: De cuatro en cuatro
consejo4_e4:		; Lo dice
	call di_e4		;7a85   ; di_e4: Un mensaje
	call 0d155h		;7a88   ; b48 cambia_pagina: La que se veia pasa a pintarse, y al reves
	call espera_boton_e4		;7a8b   ; espera_boton_e4: Una pausa, y espera un boton
	pop af			;7a8e
	scf			;7a8f   ; acarreo
	ret			;7a90
premio_e4:		; Dos puntos de mejora por puntuar
	ld a,(hl)			;7a91
	add a,002h		;7a92
	ld (hl),a			;7a94
	ld a,007h		;7a95
	ret			;7a97
mejora_e4:		; Si los puntos pasan del liston de su equipo, una mejora
	ld e,000h		;7a98
	ld a,(de)			;7a9a
	ld e,(hl)			;7a9b
	srl a		;7a9c
	ld hl,07b1bh		;7a9e
	add a,l			;7aa1   ; HL + A
	ld l,a			;7aa2
	jr nc,mejora_equipo_e4		;7aa3   ; mejora_equipo_e4: La lista de su equipo
	inc h			;7aa5
mejora_equipo_e4:		; La lista de su equipo
	ld a,(hl)			;7aa6
	ld hl,07b27h		;7aa7
	add a,l			;7aaa   ; HL + A
	ld l,a			;7aab
	jr nc,mejora_nivel_e4		;7aac   ; mejora_nivel_e4: Segun las que lleva
	inc h			;7aae
mejora_nivel_e4:		; Segun las que lleva
	ld a,(bc)			;7aaf
	add a,l			;7ab0   ; HL + A
	ld l,a			;7ab1
	jr nc,mejora_mira_e4		;7ab2   ; mejora_mira_e4: El liston
	inc h			;7ab4
mejora_mira_e4:		; El liston
	ld a,(hl)			;7ab5
	cp e			;7ab6
	jr c,mejora_da_e4		;7ab7   ; mejora_da_e4: La tercera, siempre el motor
	call compara_j2_e4		;7ab9   ; compara_j2_e4: A dos
	ld a,00ah		;7abc
	call di_e4		;7abe   ; di_e4: Un mensaje
	scf			;7ac1   ; acarreo
	ret			;7ac2
mejora_da_e4:		; La tercera, siempre el motor: deja de gastarse
	push bc			;7ac3
	push de			;7ac4
	xor a			;7ac5
	call di_e4		;7ac6   ; di_e4: Un mensaje
	pop de			;7ac9
	pop bc			;7aca
	ld a,(bc)			;7acb
	inc a			;7acc
	ld (bc),a			;7acd
	cp 003h		;7ace
	jr nz,mejora_neumaticos_e4		;7ad0   ; mejora_neumaticos_e4: Neumaticos, hasta cuatro
	ld (0c863h),a		;7ad2   ; 0xC863 J1: motor que no se gasta
	or a			;7ad5
	ret			;7ad6
mejora_neumaticos_e4:		; Neumaticos, hasta cuatro
	ld hl,0c704h		;7ad7   ; 0xC704 J1: neumaticos
	ld a,003h		;7ada
	cp (hl)			;7adc
	jr c,mejora_volante_e4		;7add   ; mejora_volante_e4: Volante, hasta cuatro
	inc (hl)			;7adf
	ld e,010h		;7ae0
	ld a,(de)			;7ae2
	dec a			;7ae3
	dec a			;7ae4
	ld (de),a			;7ae5
	ld a,004h		;7ae6
	or a			;7ae8
	ret			;7ae9
mejora_volante_e4:		; Volante, hasta cuatro
	dec hl			;7aea
	ld a,003h		;7aeb
	cp (hl)			;7aed
	jr c,mejora_motor_e4		;7aee   ; mejora_motor_e4: 5 km/h mas de maxima, si no pasa de 350
	inc (hl)			;7af0
mejora_volante2_e4:		; Un paso mas
	ld e,00ch		;7af1
	ld a,(de)			;7af3
	inc a			;7af4
	ld (de),a			;7af5
	ld a,005h		;7af6
	or a			;7af8
	ret			;7af9
mejora_motor_e4:		; 5 km/h mas de maxima, si no pasa de 350
	ld e,00ah		;7afa
	ld a,(de)			;7afc
	ld l,a			;7afd
	inc de			;7afe
	ld a,(de)			;7aff
	ld h,a			;7b00
	ld bc,00350h		;7b01
	or a			;7b04
	push hl			;7b05
	sbc hl,bc		;7b06
	pop hl			;7b08
	jr nc,mejora_volante2_e4		;7b09   ; mejora_volante2_e4: Un paso mas
	ld a,005h		;7b0b
	add a,l			;7b0d
	daa			;7b0e   ; en BCD
	ld l,a			;7b0f
	jr nc,mejora_motor2_e4		;7b10   ; mejora_motor2_e4: La guarda
	inc h			;7b12
mejora_motor2_e4:		; La guarda
	ex de,hl			;7b13   ; cambia DE y HL
	ld (hl),d			;7b14
	dec hl			;7b15
	ld (hl),e			;7b16
	ld a,002h		;7b17
	or a			;7b19
	ret			;7b1a

; ----------------------------------------------------------------------
; DATOS listones_equipo_e4: Que lista de listones usa cada equipo
;   0x7b1b..0x7b27  (12 bytes)
DATA_listones_equipo_e4:
	defb 000h,007h,007h,007h,011h,011h,007h,007h,011h,011h,000h,007h	; 7b1b  ............

; ----------------------------------------------------------------------
; DATOS listones_e4: Las tres listas: puntos que hacen falta para cada mejora
;   0x7b27..0x7b45  (30 bytes)
DATA_listones_e4:
	defb 007h,00fh,01fh,027h,030h,03bh,063h,002h,006h,00ch,012h,019h,022h,02bh,033h,03bh	; 7b27  ...'0.c....."+3.
	defb 063h,001h,002h,004h,006h,009h,00ch,011h,015h,01fh,023h,02eh,03bh,063h	; 7b37  c.........#..c

; ======================================================================
; CODIGO 0x7b45..0x7b5b  (22 bytes)
; ======================================================================


azar_b_e4:		; Azar por debajo de B
	push bc			;7b45
	ld b,a			;7b46
	ld a,(0d023h)		;7b47   ; 0xD023 semilla del azar
	rrca			;7b4a
	ld c,a			;7b4b
	ld a,r		;7b4c   ; azar
	dec a			;7b4e
	xor c			;7b4f
azar_b2_e4:		; Parte por dos
	cp b			;7b50
	jr c,azar_b3_e4		;7b51   ; azar_b3_e4: Lo guarda
	rra			;7b53   ; de bit en bit
	jr azar_b2_e4		;7b54   ; azar_b2_e4: Parte por dos
azar_b3_e4:		; Lo guarda
	ld (0d023h),a		;7b56   ; 0xD023 semilla del azar
	pop bc			;7b59
	ret			;7b5a

; ----------------------------------------------------------------------
; DATOS textos_e4: Los mensajes
;   0x7b5b..0x7d1e  (451 bytes)
DATA_textos_e4:
	defb 0e2h,097h,0deh,0e9h,0dah,02dh,0bdh,096h,0f7h,000h,0c6h,0c4h,0dbh,0e9h,09eh,092h	; 7b5b  .....-..........
	defb 0e9h,093h,096h,0deh,000h,0b4h,0ddh,0bch,0deh,0ddh,0e9h,0cah,0dfh,0dch,02dh,096h	; 7b6b  ..............-.
	defb 0deh,000h,0b4h,0ddh,0bch,0deh,0ddh,0e9h,09ch,0fdh,0f7h,092h,09eh,092h,096h,0deh	; 7b7b  ................
	defb 000h,0c0h,0b2h,0d4h,0e9h,09eh,092h,0e9h,093h,096h,0deh,000h,0cah,0ddh,0c4h,0deh	; 7b8b  ................
	defb 0d9h,0e9h,09fh,093h,09bh,09eh,092h,096h,0deh,000h,096h,0fdh,09fh,093h,095h,0f2h	; 7b9b  ................
	defb 0e3h,0deh,0e4h,093h,0a1h,000h,0e6h,08dh,093h,09ch,08eh,093h,095h,0f2h,0e3h,0deh	; 7bab  ................
	defb 0e4h,093h,0a1h,000h,0f5h,093h,09ch,08eh,093h,095h,0f2h,0e3h,0deh,0e4h,093h,0a1h	; 7bbb  ................
	defb 000h,09bh,0deh,0fdh,0e8h,0fdh,0e8h,0a1h,0e3h,0deh,0f3h,020h,020h,020h,020h,020h	; 7bcb  ...........
	defb 020h,000h,09ah,0e9h,0e2h,097h,0deh,0e9h,0dah,02dh,0bdh,0f3h,00dh,096h,0deh,0fdh	; 7bdb   ........-......
	defb 0eah,0deh,08fh,0e3h,021h,000h,09bh,0fdh,0a4h,00dh,000h,09ah,093h,0eah,0fdh,0e9h	; 7beb  ....!...........
	defb 038h,09eh,0fdh,0eah,0e6h,08dh,093h,09ch,08eh,093h,09ch,0e5h,092h,0e4h,0b9h,0deh	; 7bfb  8...............
	defb 02dh,0d1h,0b5h,0b0h,0cah,0deh,0b0h,0e6h,0e5h,0f9h,0e9h,0e3h,0deh,097h,086h,0e2h	; 7c0b  -...............
	defb 099h,0e3h,0e8h,021h,000h,092h,08fh,0e3h,095h,092h,0e0h,0eah,09dh,0deh,0f6h,0a4h	; 7c1b  ...!............
	defb 0e6h,08dh,093h,09ch,08eh,093h,09ch,0e5h,099h,0fah,0eah,0deh,0b9h,0deh,02dh,0d1h	; 7c2b  ..............-.
	defb 0b5h,0cah,0deh,02dh,0e0h,0deh,08fh,0e3h,0a1h,000h,0b1h,0b8h,0beh,0d9h,086h,0ech	; 7c3b  ...-............
	defb 0f0h,08fh,0eah,0dfh,0e5h,09ch,0e6h,09dh,0fah,0eah,0deh,092h,092h,08fh,0e3h,0f3h	; 7c4b  ................
	defb 0e9h,0e3h,0deh,0f3h,0e5h,092h,0e9h,0f6h,0a1h,000h,0e5h,0fdh,0e4h,092h,08fh,0e3h	; 7c5b  ................
	defb 0f3h,0a4h,097h,091h,092h,096h,0deh,0e0h,0deh,092h,09ch,0deh,0e3h,0deh,09dh,0a1h	; 7c6b  ................
	defb 000h,095h,09fh,092h,0fdh,0e0h,0deh,096h,0f7h,0a4h,096h,0f7h,0e0h,0deh,0e6h,0e0h	; 7c7b  ................
	defb 0deh,099h,0eah,097h,086h,0e2h,099h,0e3h,0a1h,000h,0e3h,0deh,0f3h,0a4h,0cch,0a7h	; 7c8b  ................
	defb 0b2h,0c5h,0d9h,0d7h,0afh,0cch,0dfh,0e3h,0deh,0fah,0fdh,09ch,08dh,093h,09ch,0e0h	; 7c9b  ................
	defb 0f7h,0a1h,000h,0e3h,0deh,0f3h,0a4h,0a5h,0a5h,0a5h,0edh,0e0h,0e6h,0e2h,099h,0f9h	; 7cab  ................
	defb 098h,09dh,0f8h,0eah,0e5h,092h,0a1h,000h,0e3h,0deh,0f3h,0a4h,0a5h,0a5h,09bh,092h	; 7cbb  ................
	defb 0e9h,093h,0e9h,0e5h,092h,0f3h,0e9h,0e9h,0e4h,0deh,0f8h,08eh,098h,0eah,0f1h,0e5h	; 7ccb  ................
	defb 09ch,092h,0a1h,000h,0e3h,0deh,0f3h,0a4h,0efh,099h,0e3h,092h,0f9h,0e9h,0eah,096h	; 7cdb  ................
	defb 095h,0e0h,0deh,099h,09ch,0deh,08ch,0e5h,092h,0e9h,0e8h,0a1h,000h,0e3h,0deh,0f3h	; 7ceb  ................
	defb 0e8h,0a4h,095h,09fh,092h,0ebh,0e4h,0eah,097h,0f7h,092h,0f6h,021h,000h,047h,041h	; 7cfb  ............!.GA
	defb 04dh,045h,020h,04fh,056h,045h,052h,000h,0a4h,0b1h,0afh,0cch,0dfh,09dh,0f9h,0fch	; 7d0b  ME OVER.........
	defb 0f6h,0a1h,000h	; 7d1b

; ======================================================================
; CODIGO 0x7d1e..0x7d9c  (126 bytes)
; ======================================================================


di_e4:		; Un mensaje
	ld de,07b5bh		;7d1e
	call mensaje_e4		;7d21   ; mensaje_e4: DE, el mensaje A
	ex de,hl			;7d24   ; cambia DE y HL
	call di_texto_e4		;7d25   ; di_texto_e4: Hasta un codigo menor de 0x20
	call 0d466h		;7d28   ; b48 sprites_si_c: Enciende los sprites
	ret			;7d2b
hueco_e4:		; La rejilla de sprites donde se escriben las letras: DE, el sitio
	call papel_borra_e4		;7d2c   ; papel_borra_e4: Colores de los sprites, y sus dibujos en blanco
	ld hl,0a600h		;7d2f
	ld c,000h		;7d32
	call vram_pag_e4		;7d34   ; vram_pag_e4: Escritura en la pagina oculta
	ex de,hl			;7d37   ; cambia DE y HL
hueco_fila_e4:		; Una fila
	push hl			;7d38
	ld b,006h		;7d39
	call fila_sprites_e4		;7d3b   ; fila_sprites_e4: B sprites seguidos, de 16 en 16 puntos
	pop hl			;7d3e
	ld a,07fh		;7d3f
	cp c			;7d41
	jr c,hueco_fila_e4_7D4A		;7d42   ; hueco_fila_e4_7D4A
	ld de,01000h		;7d44
	add hl,de			;7d47
	jr hueco_fila_e4		;7d48   ; hueco_fila_e4: Una fila
hueco_fila_e4_7D4A:
	ld a,0d8h		;7d4a
	out (098h),a		;7d4c   ; a la VRAM
	ret			;7d4e
hueco_fila_e4_7D4F:
	call 0d44bh		;7d4f   ; b48 sprites_estampa: Los dibujos de los sprites en C800, para las letras de encima de la es
	ld de,00878h		;7d52
	ld b,021h		;7d55
	call hueco_e4		;7d57   ; hueco_e4: La rejilla de sprites donde se escriben las letras
	exx			;7d5a   ; cambia de registros
	ld de,0c808h		;7d5b   ; 0xC808 J1: velocidad (BCD, alto)
	exx			;7d5e   ; cambia de registros
	ret			;7d5f
papel_borra_e4:		; Colores de los sprites, y sus dibujos en blanco
	ld hl,0a400h		;7d60
	call vram_pag_e4		;7d63   ; vram_pag_e4: Escritura en la pagina oculta
	ld a,b			;7d66
	ld bc,00200h		;7d67
	call llena_v_e4		;7d6a   ; llena_v_e4: BC veces A
	ld hl,0c800h		;7d6d   ; 0xC800 J1: piloto, 0 a 23
	or a			;7d70
	call vram_abajo_e4		;7d71   ; vram_abajo_e4: En los 64 KB de abajo
	ld bc,00800h		;7d74
	xor a			;7d77
	call llena_v_e4		;7d78   ; llena_v_e4: BC veces A
	ret			;7d7b
mensaje_e4:		; DE, el mensaje A
	or a			;7d7c
	ret z			;7d7d   ; nada que hacer
	ld b,a			;7d7e
mensaje2_e4:		; Se salta uno
	ld a,(de)			;7d7f
	inc de			;7d80
	or a			;7d81
	jr nz,mensaje2_e4		;7d82   ; mensaje2_e4: Se salta uno
	djnz mensaje2_e4		;7d84   ; mensaje2_e4: Se salta uno
	ret			;7d86
di_nombre_e4:		; Las doce letras del nombre
	ld b,00ch		;7d87   ; doce
di_nombre2_e4:		; Una
	ld a,(hl)			;7d89
	exx			;7d8a   ; cambia de registros
	call di_letra_e4		;7d8b   ; di_letra_e4: Letra, fin de linea
	exx			;7d8e   ; cambia de registros
	inc hl			;7d8f
	djnz di_nombre2_e4		;7d90   ; di_nombre2_e4: Una
	ret			;7d92
di_texto_e4:		; Hasta un codigo menor de 0x20
	ld a,(hl)			;7d93
	exx			;7d94   ; cambia de registros
	call di_letra_e4		;7d95   ; di_letra_e4: Letra, fin de linea
	exx			;7d98   ; cambia de registros
	inc hl			;7d99
	jr di_texto_e4		;7d9a   ; di_texto_e4: Hasta un codigo menor de 0x20

; ----------------------------------------------------------------------
; DATOS resto_e4b2: Lo que hubiera en el sector. Nadie lo lee
;   0x7d9c..0x7d9d  (1 bytes)
DATA_resto_e4b2:
	defb 0c9h	; 7d9c

; ======================================================================
; CODIGO 0x7d9d..0x7eec  (335 bytes)
; ======================================================================


di_letra_e4:		; Letra, fin de linea (0D) o final
	cp 00dh		;7d9d   ; ¿fin de linea?
	jp z,linea_nueva_e4		;7d9f   ; linea_nueva_e4: A la linea siguiente
	cp 020h		;7da2   ; ¿un espacio?
	jr nc,di_letra2_e4		;7da4   ; di_letra2_e4: Una letra
	pop hl			;7da6
	exx			;7da7   ; cambia de registros
	ret			;7da8
di_letra2_e4:		; Una letra
	ld c,a			;7da9
	call lee_letra_e4		;7daa   ; lee_letra_e4: Lee el dibujo de la letra de la VRAM
	ld a,c			;7dad
	cp 0deh		;7dae   ; dakuten
	jr z,di_dakuten_e4		;7db0   ; di_dakuten_e4: El dakuten, 24 bytes antes
	cp 0dfh		;7db2   ; circulito
	jr nz,di_normal_e4		;7db4   ; di_normal_e4: La pinta y avanza 16 bytes
di_dakuten_e4:		; El dakuten, 24 bytes antes
	push de			;7db6
	ld a,e			;7db7
	sub 018h		;7db8
	ld e,a			;7dba
	jr nc,di_dakuten2_e4		;7dbb   ; di_dakuten2_e4: Lo pinta
	dec d			;7dbd
di_dakuten2_e4:		; Lo pinta
	call pon_letra_e4		;7dbe   ; pon_letra_e4: La escribe en el dibujo del sprite
	pop de			;7dc1
	ret			;7dc2
di_normal_e4:		; La pinta y avanza 16 bytes
	call pon_letra_e4		;7dc3   ; pon_letra_e4: La escribe en el dibujo del sprite
	ld a,010h		;7dc6
	add a,e			;7dc8   ; DE + A
	ld e,a			;7dc9
	jr nc,di_normal2_e4		;7dca   ; di_normal2_e4: Vuelve
	inc d			;7dcc
di_normal2_e4:		; Vuelve
	ret			;7dcd
lee_letra_e4:		; Lee el dibujo de la letra de la VRAM
	ld l,a			;7dce   ; HL = A
	ld h,000h		;7dcf
	add hl,hl			;7dd1   ; x2
	add hl,hl			;7dd2   ; x4
	add hl,hl			;7dd3   ; x8
	ld b,008h		;7dd4   ; ocho
	call 0d2ach		;7dd6   ; b48 vram_lee_alta: Lectura de los 64 KB de arriba
	ld hl,0d052h		;7dd9   ; 0xD052 una letra, 8 bytes
lee_letra2_e4:		; Una linea
	in a,(098h)		;7ddc   ; de la VRAM
	ld (hl),a			;7dde
	inc hl			;7ddf
	djnz lee_letra2_e4		;7de0   ; lee_letra2_e4: Una linea
	ret			;7de2
pon_letra_e4:		; La escribe en el dibujo del sprite
	ld h,d			;7de3
	ld l,e			;7de4
	or a			;7de5
	call vram_abajo_e4		;7de6   ; vram_abajo_e4: En los 64 KB de abajo
	ld hl,0d052h		;7de9   ; 0xD052 una letra, 8 bytes
	ld b,008h		;7dec   ; ocho
pon_letra2_e4:		; Una linea
	ld a,(hl)			;7dee
	inc hl			;7def
	out (098h),a		;7df0   ; a la VRAM
	djnz pon_letra2_e4		;7df2   ; pon_letra2_e4: Una linea
	ret			;7df4
fila_sprites_e4:		; B sprites seguidos, de 16 en 16 puntos
	ld a,h			;7df5
	out (098h),a		;7df6   ; a la VRAM
	ld a,010h		;7df8
	add a,l			;7dfa
	out (098h),a		;7dfb   ; a la VRAM
	ld l,a			;7dfd
	ld a,c			;7dfe
	out (098h),a		;7dff   ; a la VRAM
	add a,004h		;7e01
	ld c,a			;7e03
	out (098h),a		;7e04   ; a la VRAM
	djnz fila_sprites_e4		;7e06   ; fila_sprites_e4: B sprites seguidos, de 16 en 16 puntos
	ret			;7e08
puesto_e4:		; En que puesto del Mundial va el piloto A
	ld c,000h		;7e09
	ld hl,0d05ah		;7e0b   ; 0xD05A la clasificacion: ocho pilotos
puesto2_e4:		; Lo busca
	cp (hl)			;7e0e
	jr z,puesto2_e4_7E15		;7e0f   ; puesto2_e4_7E15
	inc hl			;7e11
	inc c			;7e12
	jr puesto2_e4		;7e13   ; puesto2_e4: Lo busca
puesto2_e4_7E15:
	ld a,c			;7e15
	ret			;7e16
puesto2_e4_7E17:
	ei			;7e17
	push bc			;7e18
	ld b,010h		;7e19
puesto2_e4_7E1B:
	call puesto2_e4_7E22		;7e1b   ; puesto2_e4_7E22
	djnz puesto2_e4_7E1B		;7e1e   ; puesto2_e4_7E1B
	pop bc			;7e20
	ret			;7e21
puesto2_e4_7E22:
	push bc			;7e22
	ld c,01ch		;7e23
espera_vuelta2_e4:		; 256 veces
	ld b,000h		;7e25
espera_vuelta3_e4:		; Tiempo
	push hl			;7e27
	pop hl			;7e28
	djnz espera_vuelta3_e4		;7e29   ; espera_vuelta3_e4: Tiempo
	dec c			;7e2b
	jr nz,espera_vuelta2_e4		;7e2c   ; espera_vuelta2_e4: 256 veces
	pop bc			;7e2e
	ret			;7e2f
llena_v_e4:		; BC veces A
	out (098h),a		;7e30   ; a la VRAM
	dec c			;7e32
	jr nz,llena_v_e4		;7e33   ; llena_v_e4: BC veces A
	djnz llena_v_e4		;7e35   ; llena_v_e4: BC veces A
	ret			;7e37
vram_pag_e4:		; Escritura en la pagina oculta
	ld a,(0d010h)		;7e38   ; 0xD010 0x40: que pagina se pinta
	add a,h			;7e3b
vram_pag2_e4:		; R#14 y la direccion
	rla			;7e3c
	rla			;7e3d
	rla			;7e3e
	and 007h		;7e3f   ; 0 a 7
	di			;7e41
	out (099h),a		;7e42
	ld a,08eh		;7e44   ; R#14
	out (099h),a		;7e46
	ld a,l			;7e48
	out (099h),a		;7e49   ; al VDP
	ld a,h			;7e4b
	and 03fh		;7e4c
	or 040h		;7e4e
	out (099h),a		;7e50   ; al VDP
	ret			;7e52
sube_abajo_e4:		; B bytes de DE a los 64 KB de abajo
	or a			;7e53
	call vram_abajo_e4		;7e54   ; vram_abajo_e4: En los 64 KB de abajo
sube_abajo2_e4:		; Uno
	ld a,(de)			;7e57
	inc de			;7e58
	out (098h),a		;7e59   ; a la VRAM
	djnz sube_abajo2_e4		;7e5b   ; sube_abajo2_e4: Uno
	ei			;7e5d
	ret			;7e5e
vram_abajo_e4:		; En los 64 KB de abajo
	or a			;7e5f
	ld a,h			;7e60
	jr vram_pag2_e4		;7e61   ; vram_pag2_e4: R#14 y la direccion
espera_boton_e4:		; Una pausa, y espera un boton
	call puesto2_e4_7E17		;7e63   ; puesto2_e4_7E17
espera_boton2_e4:		; Mando o teclado
	call 0c027h		;7e66   ; b02 r_mando1: Jugador 1 por el mando 1
	ld b,a			;7e69
	push bc			;7e6a
	call 0c021h		;7e6b   ; b02 r_teclas1: Jugador 1 por el teclado
	pop bc			;7e6e
	or b			;7e6f
	jr z,espera_boton2_e4		;7e70   ; espera_boton2_e4: Mando o teclado
	ret			;7e72
espera_boton2_e4_7E73:
	push af			;7e73
	call di_e4		;7e74   ; di_e4: Un mensaje
	ld a,017h		;7e77
	call di_e4		;7e79   ; di_e4: Un mensaje
	pop af			;7e7c
	ld hl,l7eebh		;7e7d
	add a,l			;7e80   ; HL + A
	ld l,a			;7e81
	jr nc,di_mejora2_e4		;7e82   ; di_mejora2_e4: Cual
	inc h			;7e84
di_mejora2_e4:		; Cual
	ld a,(hl)			;7e85
	exx			;7e86   ; cambia de registros
	push af			;7e87
	ld hl,00020h		;7e88
	add hl,de			;7e8b
	ld a,l			;7e8c
	and 0e0h		;7e8d
	ld l,a			;7e8f
	push hl			;7e90
	ld de,07effh		;7e91
	ld b,020h		;7e94   ; 32
	call sube_abajo_e4		;7e96   ; sube_abajo_e4: B bytes de DE a los 64 KB de abajo
	pop hl			;7e99
	ld de,0c800h		;7e9a   ; 0xC800 J1: piloto, 0 a 23
	or a			;7e9d   ; sin acarreo
	sbc hl,de		;7e9e
	srl h		;7ea0
	rr l		;7ea2
	push hl			;7ea4
	ld de,0a400h		;7ea5
	add hl,de			;7ea8
	ld b,040h		;7ea9   ; 64 veces
	ld a,027h		;7eab
	call 0d2c9h		;7ead   ; b48 llena: B veces A en la pagina oculta
	pop hl			;7eb0
	srl h		;7eb1
	rr l		;7eb3
	srl h		;7eb5
	rr l		;7eb7
	push hl			;7eb9
	ld de,0a600h		;7eba
	add hl,de			;7ebd
	call vram_pag_e4		;7ebe   ; vram_pag_e4: Escritura en la pagina oculta
	pop hl			;7ec1
	ld a,l			;7ec2
	ex af,af'			;7ec3   ; guarda A
	pop af			;7ec4
	ld b,001h		;7ec5
	cp 003h		;7ec7
	jr nz,di_mejora3_e4		;7ec9   ; di_mejora3_e4: Sus sprites
	ld b,004h		;7ecb
di_mejora3_e4:		; Sus sprites
	add a,a			;7ecd   ; x2
	ld hl,07ef1h		;7ece
	add a,l			;7ed1   ; HL + A
	ld l,a			;7ed2
	jr nc,di_mejora4_e4		;7ed3   ; di_mejora4_e4: Uno
	inc h			;7ed5
di_mejora4_e4:		; Uno
	ld a,(hl)			;7ed6
	out (098h),a		;7ed7   ; a la VRAM
	inc hl			;7ed9
	ld a,(hl)			;7eda
	out (098h),a		;7edb   ; a la VRAM
	ex af,af'			;7edd   ; guarda A
	inc hl			;7ede
	out (098h),a		;7edf   ; a la VRAM
	ex af,af'			;7ee1   ; guarda A
	out (098h),a		;7ee2   ; a la VRAM
	djnz di_mejora4_e4		;7ee4   ; di_mejora4_e4: Uno
	ld a,0d8h		;7ee6
	out (098h),a		;7ee8   ; a la VRAM
	ei			;7eea
L_7EEB:
	ret			;7eeb

; ----------------------------------------------------------------------
; DATOS dib_mejora_e4: Que dibujo va con cada mejora, y sus 32 bytes
;   0x7eec..0x7f1f  (51 bytes)
DATA_dib_mejora_e4:
	defb 002h,001h,001h,003h,000h,06ch,0b2h,092h,0b2h,09ch,0b2h,06bh,0a3h,06bh,0c0h,0a0h	; 7eec  .....l.....k.k..
	defb 0a2h,0a0h,0c1h,00fh,03fh,070h,060h,0c0h,0c0h,0c0h,0c0h,0e0h,060h,070h,03ch,01ch	; 7efc  ....?p`.....`p<.
	defb 000h,000h,003h,0c0h,0f0h,038h,01ch,00ch,00eh,006h,006h,006h,006h,00ch,00ch,018h	; 7f0c  .....8..........
	defb 030h,060h,080h	; 7f1c

; ======================================================================
; CODIGO 0x7f1f..0x7f3b  (28 bytes)
; ======================================================================


linea_nueva_e4:		; A la linea siguiente
	ld hl,07f3bh		;7f1f
linea_nueva2_e4:		; Mira en que linea esta
	push de			;7f22
	ld c,(hl)			;7f23
	inc hl			;7f24
	ld b,(hl)			;7f25
	inc hl			;7f26
	ex de,hl			;7f27   ; cambia DE y HL
	or a			;7f28   ; sin acarreo
	sbc hl,bc		;7f29
	jr c,linea_nueva3_e4		;7f2b   ; linea_nueva3_e4: Su principio
	ld a,l			;7f2d   ; ¿HL = 0?
	or h			;7f2e
	jr z,linea_nueva4_e4		;7f2f   ; linea_nueva4_e4: Vuelve
	ex de,hl			;7f31   ; cambia DE y HL
	pop de			;7f32
	jr linea_nueva2_e4		;7f33   ; linea_nueva2_e4: Mira en que linea esta
linea_nueva3_e4:		; Su principio
	ld e,c			;7f35
	ld d,b			;7f36
	pop bc			;7f37
	push de			;7f38
linea_nueva4_e4:		; Vuelve
	pop de			;7f39
	ret			;7f3a

; ----------------------------------------------------------------------
; DATOS lineas_e4: Donde empieza cada linea
;   0x7f3b..0x7f4f  (20 bytes)
DATA_lineas_e4:
	defb 0c8h,0c8h,088h,0c9h,048h,0cah,008h,0cbh,0c8h,0cbh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f3b  ....H...........
	defb 0ffh,0ffh,0ffh,0ffh	; 7f4b

; ----------------------------------------------------------------------
; DATOS resto_e4b3: Lo que hubiera en el sector. Nadie lo lee
;   0x7f4f..0x8000  (177 bytes)
DATA_resto_e4b3:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f4f  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f5f  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f6f  ................
	defb 0ffh,0c0h,0f0h,038h,01ch,00ch,00eh,006h,006h,006h,006h,00ch,00ch,018h,030h,060h	; 7f7f  ...8..........0`
	defb 080h,021h,0bch,07fh,0d5h,04eh,023h,046h,023h,0ebh,0b7h,0edh,042h,038h,008h,07dh	; 7f8f  .!...N#F#...B8.}
	defb 0b4h,028h,008h,0ebh,0d1h,018h,0edh,059h,050h,0c1h,0d5h,0d1h,0c9h,0c8h,0c8h,088h	; 7f9f  .(.....YP.......
	defb 0c9h,048h,0cah,008h,0cbh,0c8h,0cbh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7faf  .H..............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fbf  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fcf  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fdf  ................
	defb 0ffh,000h,000h,000h,000h,000h,000h,00bh,02dh,000h,000h,000h,000h,000h,000h,000h	; 7fef  ........-.......
	defb 000h	; 7fff
