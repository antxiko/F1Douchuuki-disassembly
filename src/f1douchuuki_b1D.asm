; ==========================================================================
; F1 Douchuuki - Namcot (1990) - MSX2 - disquete - 1D: estampa 5, segunda mitad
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
l7f6ch:	equ 0x07f6c

; ----------------------------------------------------------------------
; DATOS dib_e5b: Sigue el dibujo
;   0x6000..0x6d28  (3368 bytes)
DATA_dib_e5b:
	defb 0ddh,002h,0dch,0b6h,022h,022h,00eh,026h,0abh,0cch,0cch,003h,0bbh,0aah,01bh,0cch	; 6000  ...."".&........
	defb 0cch,004h,0cbh,0eeh,0eeh,00ah,022h,0e6h,0e2h,011h,011h,00ah,021h,011h,011h,002h	; 6010  ......".....!...
	defb 021h,011h,011h,002h,021h,011h,011h,002h,021h,071h,011h,011h,001h,071h,011h,011h	; 6020  !...!...!q...q..
	defb 002h,071h,011h,011h,001h,071h,021h,011h,011h,002h,021h,011h,011h,002h,021h,011h	; 6030  .q...q!...!...!.
	defb 011h,002h,021h,011h,011h,009h,012h,0e6h,0e2h,02eh,0eeh,0eeh,00eh,0ech,0ddh,0ddh	; 6040  ..!.............
	defb 003h,0dch,0b6h,022h,022h,00eh,06bh,0cch,0cch,004h,0cbh,0bah,01bh,0cch,0cch,004h	; 6050  ..."".k.........
	defb 0cbh,0eeh,0eeh,00ah,022h,0e6h,0e2h,011h,011h,00ah,021h,011h,011h,002h,021h,011h	; 6060  ....".....!...!.
	defb 011h,002h,021h,011h,011h,002h,021h,071h,011h,011h,001h,071h,011h,011h,002h,071h	; 6070  ..!...!q...q...q
	defb 011h,011h,001h,071h,021h,011h,011h,002h,021h,011h,011h,002h,021h,011h,011h,002h	; 6080  ...q!...!...!...
	defb 021h,011h,011h,009h,012h,0e6h,0e2h,02eh,0eeh,0eeh,00eh,0ech,0ddh,0ddh,003h,0dch	; 6090  !...............
	defb 0b6h,022h,022h,00dh,026h,0bch,0cdh,0ddh,0dch,0cch,0cch,002h,0bbh,01bh,0cch,0cch	; 60a0  ."".&...........
	defb 004h,0beh,0eeh,0eeh,00ah,022h,0e6h,0e2h,011h,011h,00ah,021h,011h,011h,002h,021h	; 60b0  .....".....!...!
	defb 011h,011h,002h,021h,011h,011h,002h,021h,071h,011h,011h,001h,071h,011h,011h,002h	; 60c0  ...!...!q...q...
	defb 071h,011h,011h,001h,071h,021h,011h,011h,002h,021h,011h,011h,002h,021h,011h,011h	; 60d0  q...q!...!...!..
	defb 002h,021h,011h,011h,009h,012h,0e6h,0e2h,02eh,0eeh,0eeh,00eh,0cdh,0ddh,0ddh,003h	; 60e0  .!..............
	defb 0dch,0b6h,022h,022h,00dh,02bh,0cdh,0ddh,0ddh,002h,0cch,0cch,002h,0cbh,01bh,0cch	; 60f0  .."".+..........
	defb 0cch,004h,0beh,0eeh,0eeh,00ah,022h,0e6h,0e2h,011h,011h,00ah,021h,011h,011h,002h	; 6100  ......".....!...
	defb 021h,011h,011h,002h,021h,011h,011h,002h,021h,071h,011h,017h,011h,011h,003h,017h	; 6110  !...!...!q......
	defb 011h,011h,001h,071h,021h,011h,011h,002h,021h,011h,011h,002h,021h,011h,011h,002h	; 6120  ...q!...!...!...
	defb 021h,011h,011h,009h,012h,0e6h,0e2h,02eh,0eeh,0eeh,00eh,0cdh,0ddh,0ddh,003h,0dch	; 6130  !...............
	defb 0b6h,022h,022h,00ch,026h,0bch,0ddh,0ddh,003h,0cch,0cch,002h,0cbh,01ah,0bch,0cch	; 6140  ."".&...........
	defb 0cch,003h,0beh,0eeh,0eeh,00ah,022h,0e6h,0e2h,011h,011h,00ah,021h,011h,011h,002h	; 6150  ......".....!...
	defb 021h,011h,011h,002h,021h,011h,011h,002h,021h,071h,011h,017h,011h,011h,003h,017h	; 6160  !...!...!q......
	defb 011h,011h,001h,071h,021h,011h,011h,002h,021h,011h,011h,002h,021h,011h,011h,002h	; 6170  ...q!...!...!...
	defb 021h,011h,011h,009h,012h,0e6h,0e2h,02eh,0eeh,0eeh,00dh,0ech,0ddh,0ddh,004h,0dch	; 6180  !...............
	defb 0b6h,022h,022h,00ch,02bh,0cdh,0ddh,0ddh,003h,0dch,0cch,0cch,001h,0cbh,0a1h,0bch	; 6190  ."".+...........
	defb 0cch,0cch,003h,0beh,0eeh,0eeh,00ah,022h,0e6h,0e2h,011h,011h,00ah,022h,022h,00ch	; 61a0  ......."....."".
	defb 071h,011h,017h,011h,011h,003h,017h,011h,011h,001h,072h,022h,022h,00bh,021h,011h	; 61b0  q.........r"".!.
	defb 011h,009h,012h,0e6h,0e2h,02eh,0eeh,0eeh,00dh,0ech,0ddh,0ddh,004h,0dch,0b6h,022h	; 61c0  ..............."
	defb 022h,00bh,026h,0bdh,0ddh,0ddh,004h,0dch,0cch,0cch,002h,0b1h,0bch,0cch,0cch,003h	; 61d0  ".&.............
	defb 0beh,0eeh,0eeh,00ah,022h,0e6h,0e2h,011h,011h,00ah,021h,011h,011h,002h,021h,011h	; 61e0  ....".....!...!.
	defb 011h,002h,021h,011h,011h,002h,021h,071h,011h,017h,011h,011h,003h,017h,011h,011h	; 61f0  ..!...!q........
	defb 001h,071h,021h,011h,011h,002h,021h,011h,011h,002h,021h,011h,011h,002h,021h,011h	; 6200  .q!...!...!...!.
	defb 011h,009h,012h,0e6h,0e2h,02eh,0eeh,0eeh,00dh,0cdh,0ddh,0ddh,005h,0b6h,022h,022h	; 6210  ..............""
	defb 00bh,02bh,0cdh,0ddh,0ddh,004h,0dch,0cch,0cch,002h,0b1h,0bch,0cch,0cch,003h,0beh	; 6220  .+..............
	defb 0eeh,0eeh,00ah,022h,0e6h,0e2h,011h,011h,00ah,021h,011h,011h,002h,021h,011h,011h	; 6230  ...".....!...!..
	defb 002h,021h,011h,011h,002h,021h,071h,011h,011h,001h,071h,011h,011h,002h,071h,011h	; 6240  .!...!q...q...q.
	defb 011h,001h,071h,021h,011h,011h,002h,021h,011h,011h,002h,021h,011h,011h,002h,021h	; 6250  ..q!...!...!...!
	defb 011h,011h,009h,012h,0e6h,0e2h,02eh,0eeh,0eeh,00dh,0cdh,0ddh,0ddh,005h,0b6h,022h	; 6260  ..............."
	defb 022h,00ah,026h,0bdh,0ddh,0ddh,005h,0dch,0cch,0cch,002h,0b1h,0bch,0cch,0cch,003h	; 6270  ".&.............
	defb 0beh,0eeh,0eeh,00ah,022h,0e6h,0e2h,011h,011h,00ah,021h,011h,011h,002h,021h,011h	; 6280  ....".....!...!.
	defb 011h,002h,021h,011h,011h,002h,021h,071h,011h,011h,001h,071h,011h,011h,002h,071h	; 6290  ..!...!q...q...q
	defb 011h,011h,001h,071h,021h,011h,011h,002h,021h,011h,011h,002h,021h,011h,011h,002h	; 62a0  ...q!...!...!...
	defb 021h,011h,011h,009h,012h,0e6h,0e2h,02eh,0eeh,0eeh,00ch,0ech,0ddh,0ddh,006h,0cbh	; 62b0  !...............
	defb 062h,022h,022h,009h,06bh,0cdh,0ddh,0ddh,006h,0cch,0cch,002h,0bah,01bh,0cch,0cch	; 62c0  b"".k...........
	defb 003h,0beh,0eeh,0eeh,00ah,022h,0e6h,0e2h,011h,011h,00ah,021h,011h,011h,002h,021h	; 62d0  .....".....!...!
	defb 011h,011h,002h,021h,011h,011h,002h,021h,071h,011h,011h,001h,071h,011h,011h,002h	; 62e0  ...!...!q...q...
	defb 071h,011h,011h,001h,071h,021h,011h,011h,002h,021h,011h,011h,002h,021h,011h,011h	; 62f0  q...q!...!...!..
	defb 002h,021h,011h,011h,009h,012h,0e6h,0e2h,02eh,0eeh,0eeh,00ch,0ech,0ddh,0ddh,006h	; 6300  .!..............
	defb 0cbh,062h,022h,022h,008h,026h,0bdh,0ddh,0ddh,007h,0cch,0cch,002h,0bbh,01bh,0cch	; 6310  .b"".&..........
	defb 0cch,003h,0beh,0eeh,0eeh,00ah,022h,0e6h,0e2h,011h,011h,00ah,021h,011h,011h,002h	; 6320  ......".....!...
	defb 021h,011h,011h,002h,021h,011h,011h,002h,021h,071h,011h,011h,001h,071h,011h,011h	; 6330  !...!...!q...q..
	defb 002h,071h,011h,011h,001h,071h,021h,011h,011h,002h,021h,011h,011h,002h,021h,011h	; 6340  .q...q!...!...!.
	defb 011h,002h,021h,011h,011h,009h,012h,0e6h,0e2h,02eh,0eeh,0eeh,00ch,0cdh,0ddh,0ddh	; 6350  ..!.............
	defb 006h,0cbh,066h,022h,022h,008h,06bh,0ddh,0ddh,008h,0cch,0cch,002h,0cbh,01bh,0cch	; 6360  ..f"".k.........
	defb 0cch,003h,0beh,0eeh,0eeh,00ah,022h,0e6h,0e2h,011h,011h,00ah,021h,011h,011h,002h	; 6370  ......".....!...
	defb 021h,011h,011h,002h,021h,011h,011h,002h,021h,077h,011h,011h,001h,071h,011h,011h	; 6380  !...!...!w...q..
	defb 002h,071h,011h,017h,071h,021h,011h,011h,002h,021h,011h,011h,002h,021h,011h,011h	; 6390  .q..q!...!...!..
	defb 002h,021h,011h,011h,009h,012h,0e6h,0e2h,02eh,0eeh,0eeh,00ch,0cdh,0ddh,0ddh,006h	; 63a0  .!..............
	defb 0cbh,066h,022h,022h,007h,066h,0bch,0ddh,0ddh,008h,0cch,0cch,002h,0cbh,01bh,0cch	; 63b0  .f"".f..........
	defb 0cch,003h,0beh,0eeh,0eeh,00ah,022h,0e6h,0e2h,011h,011h,00ah,021h,011h,011h,002h	; 63c0  ......".....!...
	defb 021h,011h,011h,002h,021h,011h,011h,002h,021h,011h,071h,011h,017h,011h,011h,001h	; 63d0  !...!...!.q.....
	defb 017h,011h,011h,001h,071h,011h,021h,011h,011h,002h,021h,011h,011h,002h,021h,011h	; 63e0  ....q.!...!...!.
	defb 011h,002h,021h,011h,011h,009h,012h,0e6h,0e2h,02eh,0eeh,0eeh,00bh,0ech,0ddh,0ddh	; 63f0  ..!.............
	defb 007h,0cbh,066h,022h,022h,006h,026h,06bh,0ddh,0ddh,009h,0cch,0cch,002h,0cbh,01bh	; 6400  ..f"".&k........
	defb 0cch,0cch,003h,0beh,0eeh,0eeh,00ah,022h,0e6h,0e2h,011h,011h,00ah,022h,022h,00dh	; 6410  ......."....."".
	defb 027h,011h,017h,011h,011h,001h,017h,011h,017h,022h,022h,00dh,021h,011h,011h,009h	; 6420  '........"".!...
	defb 012h,0e6h,0e2h,02eh,0eeh,0eeh,00bh,0ech,0ddh,0ddh,007h,0cbh,066h,062h,022h,022h	; 6430  ............fb""
	defb 005h,066h,0bdh,0ddh,0ddh,009h,0cch,0cch,002h,0cbh,01bh,0cch,0cch,003h,0beh,0eeh	; 6440  .f..............
	defb 0eeh,00ah,022h,0e6h,0e2h,011h,011h,00ah,021h,011h,011h,002h,021h,011h,011h,002h	; 6450  ..".....!...!...
	defb 021h,011h,011h,002h,021h,011h,017h,011h,017h,011h,011h,001h,017h,011h,017h,011h	; 6460  !...!...........
	defb 011h,001h,021h,011h,011h,002h,021h,011h,011h,002h,021h,011h,011h,002h,021h,011h	; 6470  ..!...!...!...!.
	defb 011h,009h,012h,0e6h,0e2h,02eh,0eeh,0eeh,00bh,0ech,0ddh,0ddh,007h,0cbh,066h,066h	; 6480  ..............ff
	defb 001h,062h,022h,022h,003h,066h,06bh,0cdh,0ddh,0ddh,009h,0cch,0cch,002h,0cbh,01bh	; 6490  .b"".fk.........
	defb 0cch,0cch,003h,0beh,0eeh,0eeh,00ah,022h,0e6h,0e2h,011h,011h,00ah,021h,011h,011h	; 64a0  .......".....!..
	defb 002h,021h,011h,011h,002h,021h,077h,077h,003h,011h,011h,001h,071h,017h,011h,011h	; 64b0  .!...!ww....q...
	defb 001h,017h,011h,071h,011h,017h,077h,077h,002h,071h,021h,011h,011h,002h,021h,011h	; 64c0  ...q..ww.q!...!.
	defb 011h,002h,021h,011h,011h,009h,012h,0e6h,0e2h,02eh,0eeh,0eeh,00bh,0cdh,0ddh,0ddh	; 64d0  ..!.............
	defb 007h,0cbh,066h,066h,002h,062h,022h,022h,001h,026h,066h,0bdh,0ddh,0ddh,00ah,0cch	; 64e0  ..ff.b"".&f.....
	defb 0cch,002h,0cbh,01bh,0cch,0cch,003h,0aeh,0eeh,0eeh,00ah,022h,0e6h,0e2h,011h,011h	; 64f0  ..........."....
	defb 00ah,021h,011h,011h,002h,021h,011h,011h,002h,027h,011h,011h,003h,071h,011h,071h	; 6500  .!...!...'...q.q
	defb 017h,011h,011h,001h,017h,011h,071h,011h,071h,011h,011h,002h,017h,021h,011h,011h	; 6510  ......q.q....!..
	defb 002h,021h,011h,011h,002h,021h,011h,011h,009h,012h,0e6h,0e2h,02eh,0eeh,0eeh,00bh	; 6520  .!...!..........
	defb 0cdh,0ddh,0ddh,007h,0cbh,066h,066h,006h,06bh,0cdh,0ddh,0ddh,00ah,0cch,0cch,002h	; 6530  .....ff.k.......
	defb 0cbh,01bh,0bch,0cch,0cch,002h,0cah,0eeh,0eeh,00ah,022h,0e6h,0e2h,011h,011h,00ah	; 6540  ..........".....
	defb 021h,011h,011h,002h,021h,011h,011h,002h,027h,011h,011h,003h,071h,017h,071h,017h	; 6550  !...!...'...q.q.
	defb 011h,011h,001h,017h,011h,077h,011h,071h,011h,011h,002h,017h,021h,011h,011h,002h	; 6560  .....w.q....!...
	defb 021h,011h,011h,002h,021h,011h,011h,009h,012h,0e6h,0e2h,02eh,0eeh,0eeh,00bh,0cdh	; 6570  !...!...........
	defb 0ddh,0ddh,007h,0cbh,0b6h,066h,066h,005h,0bch,0ddh,0ddh,00bh,0cch,0cch,002h,0bbh	; 6580  .....ff.........
	defb 01ah,0bch,0cch,0cch,002h,0cah,0eeh,0eeh,00ah,022h,0e6h,0e2h,011h,011h,00ah,021h	; 6590  .........".....!
	defb 011h,011h,002h,021h,011h,011h,002h,027h,011h,011h,003h,071h,071h,001h,017h,017h	; 65a0  ...!...'...qq...
	defb 001h,011h,011h,001h,017h,017h,001h,011h,071h,071h,001h,011h,011h,002h,017h,021h	; 65b0  ........qq.....!
	defb 011h,011h,002h,021h,011h,011h,002h,021h,011h,011h,009h,012h,0e6h,0e2h,02eh,0eeh	; 65c0  ...!...!........
	defb 0eeh,00ah,0ech,0ddh,0ddh,008h,0cbh,0b6h,066h,066h,005h,0bch,0ddh,0ddh,00bh,0cch	; 65d0  ........ff......
	defb 0cch,002h,0bah,01ah,0bch,0cch,0cch,003h,0aeh,0eeh,0eeh,009h,022h,0e6h,0e2h,011h	; 65e0  ............"...
	defb 011h,00ah,021h,011h,011h,002h,021h,011h,011h,002h,027h,011h,011h,003h,077h,011h	; 65f0  ..!...!...'...w.
	defb 017h,017h,001h,011h,011h,001h,017h,017h,001h,011h,017h,071h,011h,011h,002h,017h	; 6600  ...........q....
	defb 021h,011h,011h,002h,021h,011h,011h,002h,021h,011h,011h,009h,012h,0e6h,0e2h,02eh	; 6610  !...!...!.......
	defb 0eeh,0eeh,00ah,0ech,0ddh,0ddh,007h,0dch,0cbh,0b6h,066h,066h,004h,06bh,0cdh,0ddh	; 6620  ..........ff.k..
	defb 0ddh,00bh,0cch,0cch,002h,0b1h,01ah,0bch,0cch,0cch,003h,0c1h,0eeh,0eeh,009h,022h	; 6630  ..............."
	defb 0e6h,0e2h,011h,011h,00ah,021h,011h,011h,002h,021h,011h,011h,002h,027h,011h,011h	; 6640  .....!...!...'..
	defb 003h,077h,077h,002h,017h,011h,011h,001h,017h,017h,001h,077h,077h,001h,071h,011h	; 6650  .ww........ww.q.
	defb 011h,002h,017h,021h,011h,011h,002h,021h,011h,011h,002h,021h,011h,011h,009h,012h	; 6660  ...!...!...!....
	defb 0e6h,0e2h,02eh,0eeh,0eeh,00ah,0ech,0ddh,0ddh,007h,0dch,0cch,0b1h,066h,066h,004h	; 6670  .............ff.
	defb 0bch,0ddh,0ddh,00bh,0dch,0cch,0cch,002h,0b1h,01ah,0bch,0cch,0cch,004h,0aeh,0eeh	; 6680  ................
	defb 0eeh,008h,022h,0e6h,0e2h,011h,011h,00ah,022h,022h,007h,027h,011h,011h,003h,077h	; 6690  .."....."".'...w
	defb 077h,002h,017h,011h,011h,001h,017h,017h,001h,077h,077h,001h,071h,011h,011h,002h	; 66a0  w........ww.q...
	defb 017h,022h,022h,007h,021h,011h,011h,009h,012h,0e6h,0e2h,02eh,0eeh,0eeh,00ah,0cdh	; 66b0  ."".!...........
	defb 0ddh,0ddh,007h,0dch,0cch,0b1h,066h,066h,004h,0bch,0ddh,0ddh,00bh,0dch,0cch,0cch	; 66c0  ......ff........
	defb 002h,0b1h,01ah,0bch,0cch,0cch,004h,0c1h,0eeh,0eeh,008h,022h,0e6h,0e2h,011h,011h	; 66d0  ..........."....
	defb 00ah,021h,011h,011h,002h,021h,011h,011h,002h,027h,011h,011h,003h,077h,011h,017h	; 66e0  .!...!...'...w..
	defb 017h,001h,011h,011h,001h,017h,017h,001h,011h,017h,071h,011h,011h,002h,017h,021h	; 66f0  ..........q....!
	defb 011h,011h,002h,021h,011h,011h,002h,021h,011h,011h,009h,012h,0e6h,0e2h,02eh,0eeh	; 6700  ...!...!........
	defb 0eeh,00ah,0cdh,0ddh,0ddh,007h,0dch,0cch,0b1h,016h,066h,066h,002h,06bh,0cdh,0ddh	; 6710  ..........ff.k..
	defb 0ddh,00bh,0dch,0cch,0cch,002h,0b1h,01ah,0bbh,0cch,0cch,005h,0a1h,0eeh,0eeh,007h	; 6720  ................
	defb 022h,0e6h,0e2h,011h,011h,00ah,021h,011h,011h,002h,021h,011h,011h,002h,027h,011h	; 6730  ".....!...!...'.
	defb 011h,003h,071h,071h,001h,017h,017h,001h,011h,011h,001h,017h,017h,001h,011h,071h	; 6740  ..qq...........q
	defb 071h,001h,011h,011h,002h,017h,021h,011h,011h,002h,021h,011h,011h,002h,021h,011h	; 6750  q.....!...!...!.
	defb 011h,009h,012h,0e6h,0e2h,02eh,0eeh,0eeh,009h,0ech,0ddh,0ddh,008h,0dch,0cch,0bah	; 6760  ................
	defb 016h,066h,066h,002h,0bch,0ddh,0ddh,00ch,0dch,0cch,0cch,002h,0b1h,01ah,0bbh,0cch	; 6770  .ff.............
	defb 0cch,004h,01ch,0cch,0a1h,0eeh,0eeh,006h,022h,0e6h,0e2h,011h,011h,00ah,021h,011h	; 6780  ........".....!.
	defb 011h,002h,021h,011h,011h,002h,027h,011h,011h,003h,071h,017h,017h,002h,011h,011h	; 6790  ..!...'...q.....
	defb 001h,017h,017h,002h,011h,071h,011h,011h,002h,017h,021h,011h,011h,002h,021h,011h	; 67a0  .....q....!...!.
	defb 011h,002h,021h,011h,011h,009h,012h,0e6h,0e2h,02eh,0eeh,0eeh,009h,0ech,0ddh,0ddh	; 67b0  ..!.............
	defb 008h,0cch,0cch,001h,0bbh,011h,066h,066h,001h,06bh,0cdh,0ddh,0ddh,00ch,0dch,0cch	; 67c0  ......ff.k......
	defb 0cch,002h,0b1h,011h,0abh,0cch,0cch,004h,0c1h,0bch,0cch,0a1h,0eeh,0eeh,005h,022h	; 67d0  ..............."
	defb 0e6h,0e2h,011h,011h,00ah,021h,011h,011h,002h,021h,011h,011h,002h,027h,011h,011h	; 67e0  .....!...!...'..
	defb 003h,071h,011h,077h,017h,011h,011h,001h,017h,017h,001h,071h,011h,071h,011h,011h	; 67f0  .q.w.......q.q..
	defb 002h,017h,021h,011h,011h,002h,021h,011h,011h,002h,021h,011h,011h,009h,012h,0e6h	; 6800  ..!...!...!.....
	defb 0e2h,02eh,0eeh,0eeh,009h,0cdh,0ddh,0ddh,008h,0cch,0cch,001h,0cbh,011h,016h,066h	; 6810  ...............f
	defb 0bch,0ddh,0ddh,00dh,0cch,0cch,003h,0b1h,011h,0abh,0bch,0cch,0cch,004h,011h,0bch	; 6820  ................
	defb 0cch,0a1h,0eeh,0eeh,004h,022h,0e6h,0e2h,011h,011h,00ah,021h,011h,011h,002h,021h	; 6830  .....".....!...!
	defb 011h,011h,002h,027h,011h,011h,003h,071h,011h,017h,017h,001h,011h,011h,001h,017h	; 6840  ...'...q........
	defb 017h,001h,011h,011h,001h,071h,011h,011h,002h,017h,021h,011h,011h,002h,021h,011h	; 6850  .....q....!...!.
	defb 011h,002h,021h,011h,011h,009h,012h,0e6h,0e2h,02eh,0eeh,0eeh,009h,0cdh,0ddh,0ddh	; 6860  ..!.............
	defb 008h,0cch,0cch,001h,0cbh,011h,011h,001h,01bh,0cdh,0ddh,0ddh,00dh,0cch,0cch,002h	; 6870  ................
	defb 0cbh,0b1h,011h,01ah,0abh,0bbh,0cch,0cch,001h,0cbh,0bbh,0bbh,001h,01bh,0bbh,0bbh	; 6880  ................
	defb 001h,01eh,0eeh,0eeh,003h,022h,0e6h,0e2h,011h,011h,00ah,021h,011h,011h,002h,021h	; 6890  .....".....!...!
	defb 011h,011h,002h,021h,077h,077h,003h,011h,071h,017h,017h,001h,011h,011h,001h,017h	; 68a0  ...!ww..q.......
	defb 017h,001h,011h,071h,017h,077h,077h,002h,071h,021h,011h,011h,002h,021h,011h,011h	; 68b0  ...q.ww.q!...!..
	defb 002h,021h,011h,011h,009h,012h,0e6h,0e2h,02eh,0eeh,0eeh,009h,0cdh,0ddh,0ddh,008h	; 68c0  .!..............
	defb 0cch,0cch,001h,0cbh,0a1h,011h,0bch,0ddh,0ddh,00eh,0cch,0cch,002h,0cbh,0a1h,011h	; 68d0  ................
	defb 011h,001h,01ah,0abh,0bbh,0bbh,002h,0aah,0aah,001h,0a1h,0aah,0aah,001h,0a3h,033h	; 68e0  ...............3
	defb 0eeh,0eeh,002h,022h,0e6h,0e2h,011h,011h,00ah,021h,011h,011h,002h,021h,011h,011h	; 68f0  ...".....!...!..
	defb 002h,021h,011h,011h,002h,021h,011h,077h,077h,007h,071h,011h,021h,011h,011h,002h	; 6900  .!...!.ww.q.!...
	defb 021h,011h,011h,002h,021h,011h,011h,002h,021h,011h,011h,009h,012h,0e6h,0e2h,02eh	; 6910  !...!...!.......
	defb 0eeh,0eeh,005h,033h,033h,002h,03ch,0ddh,0ddh,008h,0dch,0cch,0cch,001h,0cbh,0a1h	; 6920  ...33.<.........
	defb 011h,0bdh,0ddh,0ddh,00dh,0dch,0cch,0cch,002h,0cbh,011h,011h,00bh,033h,033h,003h	; 6930  .............33.
	defb 0eeh,0eeh,001h,022h,0e6h,0e2h,011h,011h,00ah,022h,022h,00dh,071h,011h,011h,006h	; 6940  ..."....."".q...
	defb 072h,022h,022h,00ch,021h,011h,011h,009h,012h,0e6h,0e2h,02eh,0eeh,0eeh,004h,033h	; 6950  r"".!..........3
	defb 033h,003h,03ch,0ddh,0ddh,008h,0dch,0cch,0cch,001h,0cbh,0a1h,01bh,0ddh,0ddh,00eh	; 6960  3.<.............
	defb 0dch,0cch,0cch,002h,0cbh,011h,011h,006h,033h,033h,008h,0eeh,0eeh,001h,022h,0e6h	; 6970  ........33....".
	defb 0e2h,011h,011h,00ah,021h,011h,011h,002h,021h,011h,011h,002h,021h,011h,011h,002h	; 6980  ....!...!...!...
	defb 021h,011h,077h,077h,007h,071h,011h,021h,011h,011h,002h,021h,011h,011h,002h,021h	; 6990  !.ww.q.!...!...!
	defb 011h,011h,002h,021h,011h,011h,009h,012h,0e6h,0e2h,02eh,0eeh,0eeh,004h,033h,033h	; 69a0  ...!..........33
	defb 003h,03ch,0ddh,0ddh,008h,0cch,0cch,002h,0bbh,0a1h,01bh,0ddh,0ddh,00eh,0dch,0cch	; 69b0  .<..............
	defb 0cch,002h,0cbh,011h,011h,004h,013h,033h,033h,009h,03eh,0eeh,022h,0e6h,0e2h,011h	; 69c0  .......33.>."...
	defb 011h,00ah,021h,011h,011h,002h,021h,011h,011h,002h,021h,011h,011h,002h,021h,011h	; 69d0  ..!...!...!...!.
	defb 071h,011h,011h,006h,071h,011h,021h,011h,011h,002h,021h,011h,011h,002h,021h,011h	; 69e0  q...q.!...!...!.
	defb 011h,002h,021h,011h,011h,009h,012h,0e6h,0e2h,02eh,0eeh,0eeh,003h,0e3h,033h,033h	; 69f0  ..!...........33
	defb 003h,0cdh,0ddh,0ddh,008h,0cch,0cch,002h,0bah,011h,0bdh,0ddh,0ddh,00eh,0cch,0cch	; 6a00  ................
	defb 003h,0bah,011h,011h,003h,033h,033h,00bh,03eh,0eeh,022h,0e6h,0e2h,011h,011h,00ah	; 6a10  .....33.>.".....
	defb 021h,011h,011h,002h,021h,011h,011h,002h,021h,011h,011h,002h,021h,011h,071h,011h	; 6a20  !...!...!...!.q.
	defb 011h,006h,071h,011h,021h,011h,011h,002h,021h,011h,011h,002h,021h,011h,011h,002h	; 6a30  ..q.!...!...!...
	defb 021h,011h,011h,009h,012h,0e6h,0e2h,02eh,0eeh,0eeh,003h,0e3h,033h,033h,003h,0cdh	; 6a40  !...........33..
	defb 0ddh,0ddh,007h,0dch,0cch,0cch,002h,0bah,01bh,0ddh,0ddh,00fh,0cch,0cch,003h,0b1h	; 6a50  ................
	defb 011h,011h,002h,033h,033h,00ch,03eh,0eeh,022h,0e6h,0e2h,011h,011h,00ah,021h,011h	; 6a60  ...33.>.".....!.
	defb 011h,002h,021h,011h,011h,002h,021h,011h,011h,002h,021h,011h,077h,077h,007h,071h	; 6a70  ..!...!...!.ww.q
	defb 011h,021h,011h,011h,002h,021h,011h,011h,002h,021h,011h,011h,002h,021h,011h,011h	; 6a80  .!...!...!...!..
	defb 009h,012h,0e6h,0e2h,02eh,0eeh,0eeh,003h,0e3h,033h,033h,003h,0cdh,0ddh,0ddh,007h	; 6a90  .........33.....
	defb 0dch,0cch,0cch,001h,0cbh,0a1h,0bdh,0ddh,0ddh,00fh,0cch,0cch,002h,0cbh,0b1h,011h	; 6aa0  ................
	defb 011h,002h,033h,033h,00ch,03eh,0eeh,022h,0e6h,0e2h,011h,011h,00ah,021h,011h,011h	; 6ab0  ..33.>.".....!..
	defb 002h,021h,011h,011h,002h,021h,011h,011h,002h,021h,011h,011h,002h,021h,011h,011h	; 6ac0  .!...!...!...!..
	defb 002h,021h,011h,011h,002h,021h,011h,011h,002h,021h,011h,011h,002h,021h,011h,011h	; 6ad0  .!...!...!...!..
	defb 002h,021h,011h,011h,009h,012h,0e6h,0e2h,02eh,0eeh,0eeh,003h,0e3h,033h,033h,002h	; 6ae0  .!...........33.
	defb 03ch,0ddh,0ddh,008h,0cch,0cch,002h,0cbh,0a1h,0bdh,0ddh,0ddh,00eh,0dch,0cch,0cch	; 6af0  <...............
	defb 002h,0cbh,0a1h,011h,011h,001h,013h,033h,033h,00ch,03eh,0eeh,022h,0e6h,0e2h,011h	; 6b00  .......33.>."...
	defb 011h,00ah,021h,011h,011h,002h,021h,011h,011h,002h,021h,011h,011h,002h,021h,011h	; 6b10  ..!...!...!...!.
	defb 011h,002h,021h,011h,011h,002h,021h,011h,011h,002h,021h,011h,011h,002h,021h,011h	; 6b20  ..!...!...!...!.
	defb 011h,002h,021h,011h,011h,002h,021h,011h,011h,009h,012h,0e6h,0e2h,02eh,0eeh,0eeh	; 6b30  ..!...!.........
	defb 003h,0e3h,033h,033h,002h,03ch,0ddh,0ddh,008h,0cch,0cch,002h,0bah,01bh,0ddh,0ddh	; 6b40  ..33.<..........
	defb 00fh,0dch,0cch,0cch,002h,0cbh,011h,011h,002h,013h,033h,033h,00ch,03eh,0eeh,022h	; 6b50  ..........33.>."
	defb 0e6h,0e2h,011h,011h,00ah,021h,011h,011h,002h,021h,011h,011h,002h,021h,011h,011h	; 6b60  .....!...!...!..
	defb 002h,021h,011h,011h,002h,021h,011h,011h,002h,021h,011h,011h,002h,021h,011h,011h	; 6b70  .!...!...!...!..
	defb 002h,021h,011h,011h,002h,021h,011h,011h,002h,021h,011h,011h,009h,012h,0e6h,0e2h	; 6b80  .!...!...!......
	defb 02eh,0eeh,0eeh,003h,0e3h,033h,033h,002h,03ch,0ddh,0ddh,007h,0dch,0cch,0cch,002h	; 6b90  .....33.<.......
	defb 0bah,01bh,0ddh,0ddh,00fh,0cch,0cch,003h,0bah,011h,011h,002h,013h,033h,033h,00ch	; 6ba0  .............33.
	defb 03eh,0eeh,022h,0e6h,0e2h,011h,011h,00ah,022h,022h,023h,021h,011h,011h,009h,012h	; 6bb0  >.".....""#!....
	defb 0e6h,0e2h,02eh,0eeh,0eeh,003h,0e3h,033h,033h,002h,0cdh,0ddh,0ddh,007h,0dch,0cch	; 6bc0  .......33.......
	defb 0cch,001h,0cbh,0a1h,0bdh,0ddh,0ddh,00fh,0cch,0cch,003h,0b1h,011h,011h,002h,013h	; 6bd0  ................
	defb 033h,033h,00ch,03eh,0eeh,022h,0e6h,0e2h,011h,011h,039h,012h,0e6h,0e2h,02eh,0eeh	; 6be0  33.>."....9.....
	defb 0eeh,003h,0e3h,033h,033h,002h,0cdh,0ddh,0ddh,007h,0cch,0cch,002h,0cbh,0a1h,0bdh	; 6bf0  ...33...........
	defb 0ddh,0ddh,00eh,0dch,0cch,0cch,002h,0cbh,0a1h,011h,011h,003h,033h,033h,00ch,03eh	; 6c00  ............33.>
	defb 0eeh,022h,0e6h,0e2h,011h,011h,039h,012h,0e6h,0e2h,02eh,0eeh,0eeh,003h,0e3h,033h	; 6c10  ."....9........3
	defb 033h,002h,0cdh,0ddh,0ddh,007h,0cch,0cch,002h,0bah,01bh,0ddh,0ddh,00fh,0dch,0cch	; 6c20  3...............
	defb 0cch,002h,0cbh,011h,011h,004h,033h,033h,00ch,03eh,0eeh,022h,0e6h,0e2h,022h,022h	; 6c30  ......33.>."..""
	defb 03ah,0e6h,0e2h,02eh,0eeh,0eeh,003h,0e3h,033h,033h,001h,03ch,0ddh,0ddh,007h,0dch	; 6c40  :.......33.<....
	defb 0cch,0cch,002h,0bah,01dh,0ddh,0ddh,00fh,0cch,0cch,003h,0bah,011h,011h,004h,033h	; 6c50  ...............3
	defb 033h,00ch,03eh,0eeh,022h,0e6h,0eeh,0eeh,03bh,0e6h,0e2h,02eh,0eeh,0eeh,003h,0e3h	; 6c60  3.>."...........
	defb 033h,033h,001h,03ch,0ddh,0ddh,007h,0dch,0cch,0cch,001h,0cbh,0a1h,0bdh,0ddh,0ddh	; 6c70  33.<............
	defb 00fh,0cch,0cch,003h,0b1h,011h,011h,004h,033h,033h,00ch,03eh,0eeh,022h,0e6h,066h	; 6c80  ........33.>.".f
	defb 066h,03ch,0e2h,02eh,0eeh,0eeh,003h,0e3h,033h,033h,001h,03ch,0ddh,0ddh,007h,0cch	; 6c90  f<......33.<....
	defb 0cch,002h,0cbh,0a1h,0ddh,0ddh,00fh,0dch,0cch,0cch,002h,0cbh,0a1h,011h,011h,004h	; 6ca0  ................
	defb 013h,033h,033h,00bh,03eh,0eeh,022h,0eeh,0eeh,03dh,0e2h,02eh,0eeh,0eeh,003h,0e3h	; 6cb0  .33.>."..=......
	defb 033h,033h,001h,0cdh,0ddh,0ddh,007h,0cch,0cch,002h,0bah,01bh,0ddh,0ddh,00fh,0dch	; 6cc0  33..............
	defb 0cch,0cch,002h,0cbh,011h,011h,005h,013h,033h,033h,00bh,03eh,0eeh,022h,022h,03fh	; 6cd0  ........33.>.""?
	defb 02eh,0eeh,0eeh,003h,0e3h,033h,033h,001h,0cdh,0ddh,0ddh,006h,0dch,0cch,0cch,002h	; 6ce0  .....33.........
	defb 0bah,01dh,0ddh,0ddh,00fh,0cch,0cch,003h,0cah,011h,011h,005h,013h,033h,033h,00bh	; 6cf0  .............33.
	defb 03eh,0eeh,022h,022h,03fh,02eh,0eeh,0eeh,003h,0e3h,033h,033h,001h,0cdh,0ddh,0ddh	; 6d00  >.""?.....33....
	defb 006h,0dch,0cch,0cch,001h,0cbh,0a1h,0bdh,0ddh,0ddh,00fh,0cch,0cch,003h,0c1h,011h	; 6d10  ................
	defb 011h,005h,013h,033h,033h,00bh,01eh,0a3h	; 6d20  ...33...

; ----------------------------------------------------------------------
; DATOS resto_e5b1: Lo que hubiera en el sector. Nadie lo lee
;   0x6d28..0x7a00  (3288 bytes)
DATA_resto_e5b1:
	defb 0d8h,01eh,0b8h,001h,000h,050h,089h,00eh,0c4h,01eh,089h,00eh,0c6h,01eh,089h,016h	; 6d28  .....P..........
	defb 0d6h,01eh,089h,01eh,0bah,01eh,0e8h,01bh,038h,08bh,0e5h,083h,07eh,012h,000h,074h	; 6d38  ........8...~..t
	defb 014h,0ffh,036h,016h,01fh,0e8h,072h,0e3h,08bh,0e5h,0c7h,006h,0c8h,01eh,000h,000h	; 6d48  ..6...r.........
	defb 0c6h,006h,0deh,01eh,001h,08bh,046h,008h,083h,0c4h,00ah,05dh,0c3h,055h,083h,0ech	; 6d58  ......F....].U..
	defb 002h,08bh,0ech,083h,03eh,00eh,01fh,001h,075h,01ch,0a1h,02eh,01fh,08bh,01eh,034h	; 6d68  ....>...u......4
	defb 01fh,08bh,04eh,006h,0c6h,006h,03ah,01fh,000h,0a3h,030h,01fh,088h,00eh,03ch,01fh	; 6d78  ..N...:...0...<.
	defb 089h,01eh,036h,01fh,0ebh,015h,0a1h,02eh,01fh,08bh,01eh,034h,01fh,08bh,04eh,006h	; 6d88  ..6........4..N.
	defb 0a3h,032h,01fh,088h,00eh,03dh,01fh,089h,01eh,038h,01fh,0e8h,030h,0f6h,083h,0c4h	; 6d98  .2...=...8..0...
	defb 002h,05dh,0c3h,055h,083h,0ech,002h,08bh,0ech,0e8h,0c7h,001h,085h,0c0h,074h,005h	; 6da8  .].U..........t.
	defb 083h,0c4h,002h,05dh,0c3h,0e8h,005h,000h,083h,0c4h,002h,05dh,0c3h,055h,081h,0ech	; 6db8  ...].......].U..
	defb 008h,005h,08bh,0ech,0a1h,038h,01fh,08ah,01eh,03dh,01fh,030h,0ffh,085h,0dbh,089h	; 6dc8  .....8...=.0....
	defb 046h,006h,075h,006h,081h,0c4h,008h,005h,05dh,0c3h,0b8h,002h,000h,0a3h,00eh,01fh	; 6dd8  F.u.....].......
	defb 0a3h,062h,019h,0e8h,07ah,0f4h,0c7h,006h,00eh,01fh,000h,000h,0a0h,03dh,01fh,030h	; 6de8  .b..z........=.0
	defb 0e4h,048h,075h,04dh,0b8h,019h,001h,050h,08dh,046h,008h,050h,0e8h,020h,02ch,08bh	; 6df8  .HuM...P.F.P. ,.
	defb 0e5h,0c7h,046h,004h,000h,000h,08bh,076h,004h,082h,07ah,008h,000h,074h,005h,0ffh	; 6e08  ..F....v..z..t..
	defb 046h,004h,0ebh,0f2h,08bh,076h,004h,08ah,042h,007h,030h,0e4h,03dh,0feh,000h,07dh	; 6e18  F....v..B.0.=..}
	defb 00bh,08bh,0c6h,0ffh,046h,004h,08bh,0f0h,0c6h,042h,008h,0ffh,0ffh,076h,004h,08dh	; 6e28  ....F....B...v..
	defb 046h,008h,050h,0b8h,0ffh,0ffh,050h,033h,0c0h,050h,0e8h,09ah,006h,08bh,0e5h,0ebh	; 6e38  F.P...P3.P......
	defb 06bh,033h,0c0h,050h,033h,0c0h,050h,033h,0dbh,053h,0ffh,036h,072h,01eh,0e8h,0ffh	; 6e48  k3.P3.P3.S.6r...
	defb 03eh,08bh,0e5h,083h,07eh,006h,000h,07eh,010h,0ffh,076h,006h,08dh,046h,008h,050h	; 6e58  >...~..~..v..F.P
	defb 0ffh,036h,072h,01eh,0e8h,00ch,03fh,08bh,0e5h,08bh,046h,006h,085h,0c0h,07eh,017h	; 6e68  .6r...?...F...~.
	defb 08bh,0f0h,08ah,042h,007h,030h,0e4h,03dh,0feh,000h,07dh,00bh,08bh,0c6h,0ffh,046h	; 6e78  ...B.0.=..}....F
	defb 006h,08bh,0f0h,0c6h,042h,008h,0ffh,0ffh,036h,072h,01eh,033h,0c0h,050h,0e8h,046h	; 6e88  ....B...6r.3.P.F
	defb 006h,08bh,0e5h,083h,07eh,006h,000h,07eh,013h,0ffh,076h,006h,08dh,046h,008h,050h	; 6e98  ....~..~..v..F.P
	defb 0b8h,0ffh,0ffh,050h,033h,0c0h,050h,0e8h,02dh,006h,08bh,0e5h,0b8h,001h,000h,050h	; 6ea8  ...P3.P.-......P
	defb 0e8h,02bh,0f6h,08bh,0e5h,081h,0c4h,008h,005h,05dh,0c3h,055h,083h,0ech,004h,08bh	; 6eb8  .+.......].U....
	defb 0ech,0a1h,0b6h,01eh,048h,048h,089h,046h,002h,08bh,076h,002h,08ah,004h,030h,0e4h	; 6ec8  ....HH.F..v...0.
	defb 03dh,0feh,000h,07dh,005h,0ffh,04eh,002h,0ebh,0efh,08bh,046h,002h,040h,08bh,01eh	; 6ed8  =..}..N....F.@..
	defb 0b6h,01eh,02bh,0d8h,08bh,0c3h,083h,0c4h,004h,05dh,0c3h,055h,083h,0ech,002h,08bh	; 6ee8  ..+......].U....
	defb 0ech,033h,0c0h,050h,033h,0c0h,050h,033h,0dbh,053h,0ffh,036h,084h,01eh,0e8h,04fh	; 6ef8  .3.P3.P3.S.6...O
	defb 03eh,08bh,0e5h,0a1h,084h,01eh,0c7h,006h,0d3h,000h,001h,000h,08bh,01eh,0d7h,000h	; 6f08  >...............
	defb 0b9h,0d3h,000h,0a3h,0d5h,000h,089h,01eh,0d9h,000h,089h,01eh,0dbh,000h,08bh,0c1h	; 6f18  ................
	defb 083h,0c4h,002h,05dh,0c3h,055h,083h,0ech,008h,08bh,0ech,08bh,046h,00eh,0ffh,076h	; 6f28  ...].U......F..v
	defb 00ch,089h,046h,006h,0e8h,06ch,038h,08bh,0e5h,089h,046h,004h,040h,075h,008h,0b8h	; 6f38  ..F..l8...F.@u..
	defb 0ffh,0ffh,083h,0c4h,008h,05dh,0c3h,08bh,046h,004h,085h,0c0h,074h,015h,08bh,076h	; 6f48  .....]..F...t..v
	defb 00eh,0ffh,046h,00eh,088h,004h,0ffh,076h,00ch,0e8h,047h,038h,08bh,0e5h,089h,046h	; 6f58  ..F....v..G8...F
	defb 004h,0ebh,0e4h,08bh,076h,00eh,0c6h,004h,000h,08bh,0c6h,02bh,046h,006h,083h,0c4h	; 6f68  ....v......+F...
	defb 008h,05dh,0c3h,055h,081h,0ech,074h,007h,08bh,0ech,0a1h,00eh,01fh,089h,046h,004h	; 6f78  .].U..t.......F.
	defb 085h,0c0h,075h,003h,0e9h,0e2h,001h,03dh,004h,000h,074h,003h,0e9h,0ceh,001h,0a0h	; 6f88  ..u....=..t.....
	defb 03ah,01fh,030h,0e4h,085h,0c0h,074h,003h,0e9h,0c2h,001h,0b8h,02bh,000h,050h,0e8h	; 6f98  :.0...t.....+.P.
	defb 0c2h,058h,08bh,0e5h,0e8h,0bbh,0b7h,085h,0c0h,075h,003h,0e9h,0aah,001h,0e8h,01dh	; 6fa8  .X.......u......
	defb 0f4h,0a1h,0c4h,01eh,08bh,01eh,024h,01fh,03bh,0c3h,089h,046h,014h,076h,009h,0a1h	; 6fb8  ......$....F.v..
	defb 0bch,01eh,03bh,006h,010h,01fh,077h,009h,0b8h,001h,000h,081h,0c4h,074h,007h,05dh	; 6fc8  ......w......t.]
	defb 0c3h,0e8h,0bfh,0f6h,089h,046h,004h,040h,08bh,01eh,024h,01fh,08bh,04eh,014h,02bh	; 6fd8  .....F.@..$..N.+
	defb 0cbh,08bh,01eh,0c6h,01eh,08bh,016h,000h,01fh,089h,046h,004h,033h,0c0h,0a3h,0ech	; 6fe8  ..........F.3...
	defb 017h,0a3h,000h,01fh,0a0h,03ch,01fh,030h,0e4h,085h,0c0h,089h,04eh,00eh,089h,056h	; 6ff8  .....<.0....N..V
	defb 00ch,089h,05eh,014h,075h,010h,0c7h,046h,012h,001h,000h,0a1h,015h,000h,089h,046h	; 7008  ..^.u..F.......F
	defb 018h,089h,046h,016h,0ebh,056h,0a0h,03ch,01fh,030h,0e4h,048h,075h,01dh,0b8h,019h	; 7018  ..F..V.<.0.Hu...
	defb 003h,089h,046h,016h,089h,046h,018h,08bh,076h,018h,082h,03ch,000h,074h,005h,0ffh	; 7028  ..F..F..v..<.t..
	defb 046h,018h,0ebh,0f3h,0c7h,046h,012h,001h,000h,0ebh,031h,033h,0c0h,050h,033h,0c0h	; 7038  F....F....13.P3.
	defb 050h,033h,0dbh,053h,0ffh,036h,084h,01eh,0e8h,005h,03dh,08bh,0e5h,0ffh,036h,036h	; 7048  P3.S.6....=...66
	defb 01fh,08dh,046h,01ch,050h,0ffh,036h,084h,01eh,0e8h,017h,03dh,08bh,0e5h,0a1h,015h	; 7058  ..F.P.6....=....
	defb 000h,0c7h,046h,012h,000h,000h,089h,046h,018h,089h,046h,016h,033h,0c0h,0c6h,006h	; 7068  ..F....F..F.3...
	defb 03ah,019h,000h,089h,046h,006h,089h,046h,010h,08bh,046h,006h,03bh,046h,004h,07ch	; 7078  :...F..F..F..F.|
	defb 003h,0e9h,0cch,000h,0a1h,0c6h,01eh,08bh,05eh,014h,03bh,0c3h,089h,046h,000h,073h	; 7088  ........^....F.s
	defb 020h,02bh,0d8h,0c7h,046h,008h,000h,000h,089h,05eh,00ah,08bh,046h,008h,08bh,05eh	; 7098   +..F....^..F..^
	defb 00ah,03bh,0d8h,07eh,011h,0ffh,046h,008h,08bh,0f0h,0c6h,082h,01ch,005h,020h,0ebh	; 70a8  ...~..F....... .
	defb 0eah,0c7h,046h,008h,000h,000h,08dh,086h,01ch,005h,08bh,05eh,008h,003h,0d8h,0c7h	; 70b8  ..F........^....
	defb 046h,010h,000h,000h,089h,05eh,01ah,08dh,046h,010h,050h,08dh,046h,01ah,050h,0ffh	; 70c8  F....^..F.P.F.P.
	defb 076h,00eh,0ffh,076h,012h,0ffh,076h,018h,0ffh,076h,016h,0e8h,081h,039h,08bh,0e5h	; 70d8  v..v..v..v...9..
	defb 08bh,05eh,010h,03bh,05eh,00eh,089h,046h,016h,07dh,03ch,0b8h,000h,010h,050h,0ffh	; 70e8  .^..^..F.}<...P.
	defb 036h,015h,000h,0ffh,036h,084h,01eh,0e8h,079h,03ch,08bh,0e5h,085h,0c0h,089h,046h	; 70f8  6...6...y<.....F
	defb 008h,075h,016h,08dh,046h,01ch,08bh,01eh,036h,01fh,003h,0d8h,0c7h,046h,012h,001h	; 7108  .u..F...6....F..
	defb 000h,089h,046h,016h,089h,05eh,018h,0ebh,0aeh,0a1h,015h,000h,089h,046h,016h,003h	; 7118  ..F..^.......F..
	defb 046h,008h,089h,046h,018h,0ebh,0a0h,0c6h,006h,03bh,01fh,001h,08dh,086h,01ch,005h	; 7128  F..F............
	defb 050h,0e8h,0a1h,0b9h,08bh,0e5h,0c6h,006h,03bh,01fh,000h,0e8h,077h,056h,08bh,046h	; 7138  P...........wV.F
	defb 014h,0a3h,0c4h,01eh,0e8h,0deh,08ah,0e8h,06bh,056h,0ffh,046h,006h,0e9h,029h,0ffh	; 7148  ........kV.F..).
	defb 08bh,046h,00ch,0a3h,000h,01fh,0ebh,008h,0e8h,073h,0f2h,0ebh,003h,0e8h,06eh,0f2h	; 7158  .F.......s....n.
	defb 0b8h,001h,000h,081h,0c4h,074h,007h,05dh,0c3h,033h,0c0h,081h,0c4h,074h,007h,05dh	; 7168  .....t.].3...t.]
	defb 0c3h,055h,083h,0ech,002h,08bh,0ech,0e8h,0f9h,0fdh,085h,0c0h,074h,005h,083h,0c4h	; 7178  .U..........t...
	defb 002h,05dh,0c3h,0e8h,005h,000h,083h,0c4h,002h,05dh,0c3h,055h,081h,0ech,018h,00ah	; 7188  .].......].U....
	defb 08bh,0ech,0a1h,036h,01fh,08bh,01eh,030h,01fh,089h,046h,010h,089h,05eh,012h,082h	; 7198  ...6...0..F..^..
	defb 03eh,03ah,01fh,000h,075h,003h,0e9h,07ch,001h,0b8h,027h,000h,050h,0e8h,0b4h,056h	; 71a8  >:..u..|..'.P..V
	defb 08bh,0e5h,0e8h,0d3h,02fh,083h,03eh,040h,01fh,000h,0a3h,04ch,01fh,074h,0f3h,0e8h	; 71b8  ..../.>@...L.t..
	defb 051h,057h,083h,03eh,040h,01fh,003h,074h,006h,081h,0c4h,018h,00ah,05dh,0c3h,0a1h	; 71c8  QW.>@..t.....]..
	defb 000h,01fh,0c7h,006h,0ech,017h,000h,000h,08bh,01eh,04ch,01fh,083h,0fbh,009h,089h	; 71d8  ..........L.....
	defb 046h,00ch,074h,005h,083h,0fbh,013h,075h,018h,0a1h,0c6h,01eh,0c7h,046h,00eh,000h	; 71e8  F.t....u.....F..
	defb 000h,0c7h,006h,000h,01fh,001h,000h,0c6h,006h,07ch,019h,001h,089h,046h,00ah,0ebh	; 71f8  .........|...F..
	defb 062h,0a1h,04ch,01fh,03dh,008h,000h,074h,005h,03dh,012h,000h,075h,012h,0a1h,03eh	; 7208  b.L.=..t.=..u..>
	defb 019h,0bbh,001h,000h,089h,046h,00ah,089h,01eh,000h,01fh,089h,05eh,00eh,0ebh,043h	; 7218  .....F......^..C
	defb 0a1h,04ch,01fh,03dh,007h,000h,074h,005h,03dh,011h,000h,075h,00dh,0c7h,046h,00eh	; 7228  .L.=..t.=..u..F.
	defb 002h,000h,0c7h,006h,000h,01fh,001h,000h,0ebh,029h,0a1h,04ch,01fh,03dh,00ah,000h	; 7238  .........).L.=..
	defb 074h,005h,03dh,014h,000h,075h,016h,0a1h,0c6h,01eh,033h,0dbh,0c6h,006h,07ch,019h	; 7248  t.=..u....3...|.
	defb 001h,089h,046h,00ah,089h,01eh,000h,01fh,089h,05eh,00eh,0ebh,006h,081h,0c4h,018h	; 7258  ..F......^......
	defb 00ah,05dh,0c3h,0e8h,085h,0fch,089h,046h,016h,0b0h,000h,0a2h,0fbh,017h,030h,0e4h	; 7268  .].....F......0.
	defb 083h,07eh,00eh,000h,089h,046h,004h,075h,025h,0a1h,0c6h,01eh,03bh,046h,00ah,07dh	; 7278  .~...F.u%....F.}
	defb 01dh,08bh,05eh,00ah,02bh,0d8h,089h,05eh,006h,08bh,046h,004h,08bh,05eh,006h,03bh	; 7288  ..^.+..^..F..^..
	defb 0d8h,07eh,00bh,0ffh,046h,004h,08bh,0f0h,0c6h,042h,018h,020h,0ebh,0ebh,08dh,046h	; 7298  .~..F....B. ...F
	defb 018h,08bh,05eh,004h,003h,0d8h,053h,0ffh,076h,016h,0e8h,078h,0fch,08bh,0e5h,089h	; 72a8  ..^...S.v..x....
	defb 046h,006h,040h,074h,058h,08bh,046h,006h,085h,0c0h,07eh,027h,08bh,05eh,004h,003h	; 72b8  F.@tX.F...~'.^..
	defb 0d8h,053h,0e8h,07fh,0bah,08bh,0e5h,083h,07eh,00eh,002h,074h,005h,0c6h,006h,03bh	; 72c8  .S......~..t....
	defb 01fh,001h,08dh,046h,018h,050h,0e8h,0fch,0b7h,08bh,0e5h,0c6h,006h,03bh,01fh,000h	; 72d8  ...F.P..........
	defb 0e8h,0d2h,054h,08bh,046h,00eh,03dh,002h,000h,07dh,013h,08bh,05eh,00ah,085h,0c0h	; 72e8  ..T.F.=..}..^...
	defb 089h,01eh,0c4h,01eh,075h,005h,0e8h,02ch,089h,0ebh,003h,0e8h,00fh,0c0h,0e8h,0b4h	; 72f8  ....u..,........
	defb 054h,082h,03eh,0fbh,017h,000h,075h,003h,0e9h,05eh,0ffh,0ebh,000h,0c6h,006h,07ch	; 7308  T.>...u..^.....|
	defb 019h,000h,08bh,076h,016h,0c7h,004h,000h,000h,08bh,046h,00ch,0a3h,000h,01fh,081h	; 7318  ...v......F.....
	defb 0c4h,018h,00ah,05dh,0c3h,0a0h,03ch,01fh,030h,0e4h,085h,0c0h,075h,006h,081h,0c4h	; 7328  ...]..<.0...u...
	defb 018h,00ah,05dh,0c3h,0b8h,001h,000h,0a3h,00eh,01fh,0a3h,062h,019h,0e8h,020h,0efh	; 7338  ..]........b.. .
	defb 033h,0c0h,08ah,01eh,03ch,01fh,030h,0ffh,04bh,0a3h,00eh,01fh,074h,003h,0e9h,0c0h	; 7348  3...<.0.K...t...
	defb 000h,089h,046h,004h,08bh,076h,004h,082h,0bch,019h,003h,000h,074h,005h,0ffh,046h	; 7358  ..F..v......t..F
	defb 004h,0ebh,0f1h,08bh,046h,004h,02bh,046h,010h,08bh,05eh,012h,02bh,0c3h,085h,0dbh	; 7368  ....F.+F..^.+...
	defb 089h,046h,006h,07eh,04eh,053h,0b8h,019h,003h,050h,08dh,046h,018h,050h,0e8h,0b3h	; 7378  .F.~NS...P.F.P..
	defb 026h,08bh,0e5h,0a1h,0bch,01eh,03bh,006h,0b6h,01eh,075h,01bh,0ffh,076h,012h,08dh	; 7388  &.........u..v..
	defb 046h,018h,050h,0b8h,0ffh,0ffh,050h,033h,0c0h,050h,0e8h,03ah,001h,08bh,0e5h,0e8h	; 7398  F.P...P3.P.:....
	defb 019h,0fbh,0a3h,02ch,01fh,0ebh,01ch,0a1h,0bch,01eh,02bh,006h,0b6h,01eh,08dh,05eh	; 73a8  ...,......+....^
	defb 018h,053h,089h,046h,014h,0e8h,01dh,0b7h,08bh,0e5h,0e8h,0feh,0fah,02bh,046h,014h	; 73b8  .S.F.........+F.
	defb 0a3h,02ch,01fh,08bh,046h,012h,005h,019h,003h,0ffh,076h,006h,050h,08dh,046h,018h	; 73c8  .,..F.....v.P.F.
	defb 050h,0e8h,060h,026h,08bh,0e5h,083h,07eh,006h,000h,07eh,013h,0ffh,076h,006h,08dh	; 73d8  P.`&...~..~..v..
	defb 046h,018h,050h,0b8h,0ffh,0ffh,050h,033h,0c0h,050h,0e8h,0eah,000h,08bh,0e5h,08bh	; 73e8  F.P...P3.P......
	defb 046h,012h,005h,019h,003h,003h,046h,006h,0ffh,076h,010h,050h,08dh,046h,018h,050h	; 73f8  F.....F..v.P.F.P
	defb 0e8h,031h,026h,08bh,0e5h,08dh,046h,018h,050h,0e8h,0c9h,0b6h,08bh,0e5h,0e9h,0b7h	; 7408  .1&...F.P.......
	defb 000h,033h,0c0h,050h,033h,0c0h,050h,033h,0dbh,053h,0ffh,036h,084h,01eh,0e8h,02fh	; 7418  .3.P3.P3.S.6.../
	defb 039h,08bh,0e5h,083h,07eh,010h,000h,07eh,010h,0ffh,076h,010h,08dh,046h,018h,050h	; 7428  9...~..~..v..F.P
	defb 0ffh,036h,084h,01eh,0e8h,03ch,039h,08bh,0e5h,08bh,076h,010h,0c6h,042h,018h,000h	; 7438  .6...<9...v..B..
	defb 083h,07eh,012h,000h,07eh,011h,0ffh,076h,012h,08dh,086h,018h,005h,050h,0ffh,036h	; 7448  .~..~..v.....P.6
	defb 084h,01eh,0e8h,01eh,039h,08bh,0e5h,08bh,076h,012h,0c6h,082h,018h,005h,000h,085h	; 7458  ....9...v.......
	defb 0f6h,07eh,04ah,0a1h,0bch,01eh,03bh,006h,0b6h,01eh,075h,01ah,056h,08dh,086h,018h	; 7468  .~J.......u.V...
	defb 005h,050h,0b8h,0ffh,0ffh,050h,033h,0c0h,050h,0e8h,05bh,000h,08bh,0e5h,0e8h,03ah	; 7478  .P...P3.P.[....:
	defb 0fah,0a3h,02ch,01fh,0ebh,027h,0a1h,0bch,01eh,02bh,006h,0b6h,01eh,08dh,09eh,018h	; 7488  ..,..'...+......
	defb 005h,053h,089h,046h,014h,0e8h,03dh,0b6h,08bh,0e5h,085h,0c0h,074h,006h,081h,0c4h	; 7498  .S.F..=.....t...
	defb 018h,00ah,05dh,0c3h,0e8h,014h,0fah,02bh,046h,014h,0a3h,02ch,01fh,0ffh,036h,084h	; 74a8  ..]....+F..,..6.
	defb 01eh,033h,0c0h,050h,0e8h,020h,000h,08bh,0e5h,083h,07eh,010h,000h,07eh,009h,08dh	; 74b8  .3.P. ....~..~..
	defb 046h,018h,050h,0e8h,00fh,0b6h,08bh,0e5h,0b8h,001h,000h,050h,0e8h,00fh,0f0h,08bh	; 74c8  F.P........P....
	defb 0e5h,081h,0c4h,018h,00ah,05dh,0c3h,055h,081h,0ech,042h,001h,08bh,0ech,0b0h,000h	; 74d8  .....].U..B.....
	defb 0a2h,079h,019h,030h,0e4h,08dh,05eh,004h,083h,0beh,046h,001h,000h,0a2h,0b8h,018h	; 74e8  .y.0..^...F.....
	defb 089h,086h,030h,001h,089h,086h,034h,001h,089h,09eh,038h,001h,075h,01fh,083h,0beh	; 74f8  ..0...4...8.u...
	defb 048h,001h,0ffh,075h,018h,08bh,086h,04ch,001h,08bh,09eh,04ah,001h,0c7h,086h,032h	; 7508  H..u...L...J...2
	defb 001h,001h,000h,089h,086h,03eh,001h,089h,09eh,036h,001h,0ebh,04fh,083h,0beh,046h	; 7518  .....>...6..O..F
	defb 001h,000h,075h,025h,0b8h,000h,008h,050h,0ffh,036h,013h,000h,0ffh,0b6h,048h,001h	; 7528  ..u%...P.6....H.
	defb 0e8h,040h,038h,08bh,0e5h,08bh,01eh,013h,000h,0c7h,086h,032h,001h,000h,000h,089h	; 7538  .@8........2....
	defb 086h,03eh,001h,089h,09eh,036h,001h,0ebh,023h,0b8h,000h,008h,050h,0ffh,036h,013h	; 7548  .>...6..#...P.6.
	defb 000h,0ffh,0b6h,046h,001h,0e8h,0c9h,04ah,08bh,0e5h,08bh,01eh,013h,000h,0c7h,086h	; 7558  ...F...J........
	defb 032h,001h,000h,000h,089h,086h,03eh,001h,089h,09eh,036h,001h,083h,0beh,03eh,001h	; 7568  2.....>...6...>.
	defb 000h,075h,008h,033h,0c0h,081h,0c4h,042h,001h,05dh,0c3h,083h,0beh,046h,001h,000h	; 7578  .u.3...B.]...F..
	defb 075h,05eh,0a1h,0b6h,01eh,03bh,006h,0bah,01eh,074h,055h,0e8h,069h,08bh,0b8h,0ffh	; 7588  u^.......tU.i...
	defb 000h,050h,0e8h,0d4h,0b7h,08bh,0e5h,0e8h,01bh,052h,0ebh,044h,083h,0beh,046h,001h	; 7598  .P.......R.D..F.
	defb 000h,075h,017h,0b8h,000h,008h,050h,0ffh,036h,013h,000h,0ffh,0b6h,048h,001h,0e8h	; 75a8  .u....P.6....H..
	defb 0c1h,037h,08bh,0e5h,089h,086h,03eh,001h,0ebh,015h,0b8h,000h,008h,050h,0ffh,036h	; 75b8  .7....>......P.6
	defb 013h,000h,0ffh,0b6h,046h,001h,0e8h,058h,04ah,08bh,0e5h,089h,086h,03eh,001h,083h	; 75c8  ....F..XJ....>..
	defb 0beh,03eh,001h,000h,075h,003h,0e9h,01ch,001h,0a1h,013h,000h,089h,086h,036h,001h	; 75d8  .>..u.........6.
	defb 08bh,086h,03eh,001h,08bh,09eh,036h,001h,003h,0d8h,089h,09eh,03ch,001h,08bh,086h	; 75e8  ..>...6.....<...
	defb 036h,001h,03bh,086h,03ch,001h,072h,003h,0e9h,0e0h,000h,08dh,086h,034h,001h,050h	; 75f8  6...<.r......4.P
	defb 0ffh,0b6h,03ch,001h,08dh,086h,036h,001h,050h,0ffh,0b6h,038h,001h,0e8h,0cfh,027h	; 7608  ..<...6.P..8...'
	defb 08bh,0e5h,08bh,0f0h,08ah,004h,030h,0e4h,03dh,0fdh,000h,089h,0b6h,038h,001h,07ch	; 7618  ......0.=....8.|
	defb 0cdh,08bh,0c6h,040h,08dh,05eh,004h,02bh,0c3h,08bh,01eh,0b4h,01eh,089h,086h,040h	; 7628  ...@.^.+.......@
	defb 001h,003h,0c3h,02bh,01eh,0b6h,01eh,053h,0ffh,036h,0b4h,01eh,050h,0e8h,00eh,02fh	; 7638  ...+...S.6..P../
	defb 08bh,0e5h,0ffh,0b6h,040h,001h,08dh,046h,004h,050h,0ffh,036h,0b6h,01eh,0e8h,0f7h	; 7648  ....@..F.P.6....
	defb 02eh,08bh,0e5h,0c6h,006h,0deh,01eh,001h,08bh,086h,040h,001h,001h,006h,0b4h,01eh	; 7658  ..........@.....
	defb 001h,006h,0b6h,01eh,001h,006h,0bah,01eh,001h,006h,0bch,01eh,001h,006h,0b8h,01eh	; 7668  ................
	defb 0ffh,006h,0c2h,01eh,0ffh,006h,0d8h,01eh,08bh,0b6h,038h,001h,08ah,004h,030h,0e4h	; 7678  ..........8...0.
	defb 03dh,0feh,000h,07ch,004h,0ffh,006h,0d6h,01eh,0a1h,0c2h,01eh,03bh,006h,0eeh,01eh	; 7688  =..|............
	defb 072h,003h,0e8h,0cfh,086h,08dh,046h,004h,0c7h,086h,034h,001h,000h,000h,08bh,09eh	; 7698  r.....F...4.....
	defb 030h,001h,043h,083h,0fbh,004h,089h,086h,038h,001h,089h,09eh,030h,001h,075h,00ch	; 76a8  0.C.....8...0.u.
	defb 0e8h,023h,032h,0e8h,0ffh,050h,0c7h,086h,030h,001h,000h,000h,082h,03eh,0b8h,018h	; 76b8  .#2..P..0....>..
	defb 000h,075h,003h,0e9h,028h,0ffh,0e8h,00dh,032h,0b8h,00eh,000h,050h,0e8h,094h,051h	; 76c8  .u..(...2...P..Q
	defb 08bh,0e5h,0b8h,001h,000h,081h,0c4h,042h,001h,05dh,0c3h,083h,0beh,032h,001h,000h	; 76d8  .......B.]...2..
	defb 075h,003h,0e9h,0b7h,0feh,083h,0beh,030h,001h,000h,07eh,003h,0e8h,0e7h,031h,081h	; 76e8  u......0..~...1.
	defb 0c4h,042h,001h,05dh,0c3h,083h,0beh,030h,001h,000h,07eh,003h,0e8h,0d7h,031h,081h	; 76f8  .B.]...0..~...1.
	defb 0c4h,042h,001h,05dh,0c3h,055h,083h,0ech,006h,08bh,0ech,08bh,036h,0bch,01eh,08ah	; 7708  .B.].U......6...
	defb 004h,088h,046h,004h,030h,0e4h,08bh,0f0h,08ah,09ch,04bh,015h,030h,0ffh,081h,0e3h	; 7718  ..F.0.....K.0...
	defb 001h,000h,089h,046h,000h,074h,01dh,03dh,060h,000h,07eh,013h,03dh,07bh,000h,07dh	; 7728  ...F.t.=`.~.={.}
	defb 00eh,08bh,036h,0bch,01eh,08ah,046h,004h,030h,0e4h,02dh,020h,000h,088h,004h,0c6h	; 7738  ..6...F.0.- ....
	defb 006h,0deh,01eh,001h,0e8h,05fh,07dh,083h,0c4h,006h,05dh,0c3h,055h,083h,0ech,006h	; 7748  ....._}...].U...
	defb 08bh,0ech,08bh,036h,0bch,01eh,08ah,004h,088h,046h,004h,030h,0e4h,08bh,0f0h,08ah	; 7758  ...6.....F.0....
	defb 09ch,04bh,015h,030h,0ffh,081h,0e3h,001h,000h,089h,046h,000h,074h,01dh,03dh,040h	; 7768  .K.0......F.t.=@
	defb 000h,07eh,013h,03dh,05bh,000h,07dh,00eh,08bh,036h,0bch,01eh,08ah,046h,004h,030h	; 7778  .~.=[.}..6...F.0
	defb 0e4h,005h,020h,000h,088h,004h,0c6h,006h,0deh,01eh,001h,0e8h,018h,07dh,083h,0c4h	; 7788  .. ..........}..
	defb 006h,05dh,0c3h,055h,08bh,0ech,082h,03eh,0eah,018h,000h,074h,00dh,0b8h,001h,073h	; 7798  .].U...>...t...s
	defb 050h,0b8h,002h,000h,050h,0e8h,002h,0c3h,08bh,0e5h,05dh,0c3h,055h,08bh,0ech,033h	; 77a8  P...P.....].U..3
	defb 0c0h,050h,0e8h,004h,000h,08bh,0e5h,05dh,0c3h,055h,081h,0ech,0e0h,000h,08bh,0ech	; 77b8  .P.....].U......
	defb 08dh,046h,060h,050h,0b8h,0d4h,03dh,050h,0e8h,020h,026h,08bh,0e5h,085h,0c0h,089h	; 77c8  .F`P..=P. &.....
	defb 046h,008h,07eh,015h,08bh,0f0h,08ah,05ah,05fh,030h,0ffh,083h,0fbh,05ch,074h,009h	; 77d8  F.~....Z_0...\t.
	defb 0ffh,046h,008h,08bh,0f0h,0c6h,042h,060h,05ch,083h,0beh,0e4h,000h,000h,074h,003h	; 77e8  .F....B`\.....t.
	defb 0e9h,0adh,000h,08dh,046h,060h,08bh,05eh,008h,003h,0d8h,0b8h,098h,03dh,050h,053h	; 77f8  ....F`.^.....=PS
	defb 0e8h,01ch,022h,08bh,0e5h,08dh,046h,060h,0bbh,0a2h,03dh,053h,08dh,05eh,010h,053h	; 7808  .."...F`..=S.^.S
	defb 0ffh,036h,0d2h,03dh,0bbh,03ch,000h,053h,0bbh,002h,000h,053h,0a3h,0a2h,03dh,0e8h	; 7818  .6.=.<.S...S..=.
	defb 091h,064h,08bh,0e5h,089h,046h,00ah,0e8h,05ah,092h,08bh,046h,00ah,03dh,001h,000h	; 7828  .d...F..Z..F.=..
	defb 07dh,00fh,085h,0c0h,075h,005h,0c6h,006h,0eah,018h,000h,081h,0c4h,0e0h,000h,05dh	; 7838  }...u..........]
	defb 0c3h,0c6h,046h,018h,000h,082h,03eh,081h,019h,000h,074h,00fh,0b8h,0ffh,07fh,050h	; 7848  ..F...>...t....P
	defb 0e8h,0dah,0c2h,08bh,0e5h,081h,0c4h,0e0h,000h,05dh,0c3h,0c7h,046h,00ah,000h,000h	; 7858  .........]..F...
	defb 08bh,076h,00ah,08ah,042h,010h,030h,0e4h,085h,0c0h,075h,01dh,08ah,084h,0eah,018h	; 7868  .v..B.0...u.....
	defb 030h,0e4h,085h,0c0h,075h,013h,0b8h,001h,073h,050h,0b8h,002h,000h,050h,0e8h,029h	; 7878  0...u...sP...P.)
	defb 0c2h,08bh,0e5h,081h,0c4h,0e0h,000h,05dh,0c3h,08bh,076h,00ah,08ah,084h,0eah,018h	; 7888  .......]..v.....
	defb 030h,0e4h,08ah,05ah,010h,030h,0ffh,03bh,0d8h,075h,01bh,0ffh,046h,00ah,0ebh,0c0h	; 7898  0..Z.0...u..F...
	defb 0a1h,076h,019h,0d1h,0e0h,08bh,0f0h,08bh,084h,0dfh,000h,040h,050h,08dh,046h,010h	; 78a8  .v.........@P.F.
	defb 050h,0e8h,06bh,021h,08bh,0e5h,08bh,046h,008h,0c7h,046h,00ah,000h,000h,089h,046h	; 78b8  P.k!...F..F....F
	defb 00ch,08bh,076h,00ah,082h,07ah,010h,000h,074h,017h,08bh,046h,008h,0ffh,046h,008h	; 78c8  ..v..z..t..F..F.
	defb 08bh,0f8h,08bh,0c6h,0ffh,046h,00ah,08bh,0f0h,08ah,042h,010h,088h,043h,060h,0ebh	; 78d8  .....F....B..C`.
	defb 0e0h,08dh,046h,060h,08bh,05eh,008h,003h,0d8h,0b8h,0dch,03dh,050h,053h,0e8h,02eh	; 78e8  ..F`.^.....=PS..
	defb 021h,08bh,0e5h,08dh,046h,060h,08bh,05eh,00ch,003h,0d8h,033h,0c0h,050h,053h,0e8h	; 78f8  !...F`.^...3.PS.
	defb 00eh,034h,08bh,0e5h,089h,046h,00eh,040h,075h,00fh,033h,0c0h,050h,08dh,046h,060h	; 7908  .4...F.@u.3.P.F`
	defb 050h,0e8h,0fch,033h,08bh,0e5h,089h,046h,00eh,083h,07eh,00eh,0ffh,074h,05ah,0b8h	; 7918  P..3...F..~..tZ.
	defb 0e4h,00ch,050h,0ffh,036h,015h,000h,0ffh,076h,00eh,0e8h,046h,034h,08bh,0e5h,0ffh	; 7928  ..P.6...v..F4...
	defb 076h,00eh,0e8h,00fh,034h,08bh,0e5h,08bh,036h,015h,000h,08ah,004h,030h,0e4h,03dh	; 7938  v...4...6....0.=
	defb 0fdh,000h,075h,03eh,08bh,0c6h,005h,057h,000h,0bbh,08dh,00ch,053h,050h,0b8h,000h	; 7948  ..u>...W....SP..
	defb 073h,050h,0e8h,0ceh,021h,08bh,0e5h,0b8h,001h,073h,050h,0b8h,002h,000h,050h,0e8h	; 7958  sP..!....sP...P.
	defb 048h,0c1h,08bh,0e5h,08dh,046h,010h,050h,0b8h,0eah,018h,050h,0e8h,0b0h,020h,08bh	; 7968  H....F.P...P.. .
	defb 0e5h,0c7h,006h,0e2h,01ah,088h,000h,0ebh,009h,0b8h,007h,000h,050h,0e8h,0e4h,04eh	; 7978  ............P..N
	defb 08bh,0e5h,081h,0c4h,0e0h,000h,05dh,0c3h,055h,08bh,0ech,0c6h,006h,07bh,019h,001h	; 7988  ......].U....{..
	defb 0c6h,006h,07eh,019h,000h,0e8h,007h,000h,0c6h,006h,07bh,019h,000h,05dh,0c3h,055h	; 7998  ..~.......{..].U
	defb 081h,0ech,008h,005h,08bh,0ech,0a1h,038h,01fh,033h,0dbh,053h,0ffh,036h,0e8h,03dh	; 79a8  .......8.3.S.6.=
	defb 089h,046h,006h,0e8h,0b2h,032h,08bh,0e5h,033h,0c0h,050h,0b8h,014h,03eh,050h,0e8h	; 79b8  .F...2..3.P..>P.
	defb 0a6h,032h,08bh,0e5h,082h,03eh,07bh,019h,000h,074h,00eh,033h,0c0h,050h,0ffh,036h	; 79c8  .2...>{..t.3.P.6
	defb 012h,03eh,0e8h,093h,032h,08bh,0e5h,0ebh,00ch,033h,0c0h,050h,0ffh,036h,000h,03eh	; 79d8  .>..2....3.P.6.>
	defb 0e8h,085h,032h,08bh,0e5h,0b8h,001h,000h,050h,0ffh,036h,0eeh,03dh,0e8h,078h,032h	; 79e8  ..2.....P.6.=.x2
	defb 08bh,0e5h,0e8h,0f0h,023h,0c6h,006h,07ah	; 79f8  ....#..z

; ======================================================================
; CODIGO 0x7a00..0x7b9b  (411 bytes)
; ======================================================================


entrada_e5:		; Ha puntuado, y va primero del Mundial
	jp premia_e5		;7a00   ; premia_e5: Enhorabuena, puntos de mejora y lo que toque
entrada2_e5:		; El aviso de la mitad del campeonato
	jp aviso_e5		;7a03   ; aviso_e5: Tras la octava
premia_e5:		; Enhorabuena, puntos de mejora y lo que toque
	ld a,080h		;7a06
	call 0a000h		;7a08   ; b03 s_toca: Musica A en el proximo cuadro
	call papel_e5		;7a0b   ; papel_e5: Limpia y prepara el sitio del texto
	ld hl,0c70ch		;7a0e   ; 0xC70C J1: nombre, 12 letras
	call di_nombre_e5		;7a11   ; di_nombre_e5: Las doce letras del nombre
	ld a,00bh		;7a14
	call di_e5		;7a16   ; di_e5: Un mensaje
	ld a,(0c84dh)		;7a19   ; 0xC84D J1: ha pasado la meta
	ld b,a			;7a1c
	ld de,0c800h		;7a1d   ; 0xC800 J1: piloto, 0 a 23
	ld hl,0d0a6h		;7a20   ; 0xD0A6 J1: puntos de mejora
	call premio_e5		;7a23   ; premio_e5: Los puntos de mejora de la carrera
	jr c,premia3_e5		;7a26   ; premia3_e5: A dos, tambien el segundo
	call di_e5		;7a28   ; di_e5: Un mensaje
	ld hl,0d0a6h		;7a2b   ; 0xD0A6 J1: puntos de mejora
	ld bc,0d0a7h		;7a2e   ; 0xD0A7 J1: mejoras
	ld d,0c8h		;7a31
	call mejora_e5		;7a33   ; mejora_e5: Si los puntos pasan del listón de su equipo, una mejora
	jr c,premia2_e5		;7a36   ; premia2_e5: Sin mejora
	call di_mejora_e5		;7a38   ; di_mejora_e5: El mensaje, y un dibujo de lo mejorado
	jr premia3_e5		;7a3b   ; premia3_e5: A dos, tambien el segundo
premia2_e5:		; Sin mejora
	ld a,(0c70bh)		;7a3d   ; 0xC70B modo: 0 TESTING, 1 GP, 2 GP(VS), 3 demostracion
	dec a			;7a40
	jr nz,premia3_e5		;7a41   ; premia3_e5: A dos, tambien el segundo
	ld a,(0c800h)		;7a43   ; 0xC800 J1: piloto, 0 a 23
	call puesto_e5		;7a46   ; puesto_e5: En que puesto del Mundial va el piloto A
	cp 006h		;7a49   ; ¿seis?
	jr c,premia3_e5		;7a4b   ; premia3_e5: A dos, tambien el segundo
	call consejo_e5		;7a4d   ; consejo_e5: Un consejo al azar
	jr premia_fin_e5		;7a50   ; premia_fin_e5: Espera, y vuelve con acarreo
premia3_e5:		; A dos, tambien el segundo
	call 0d155h		;7a52   ; b48 cambia_pagina: La que se veia pasa a pintarse, y al reves
	call espera_boton_e5		;7a55   ; espera_boton_e5: Una pausa, y espera un boton
	ld a,(0c70bh)		;7a58   ; 0xC70B modo: 0 TESTING, 1 GP, 2 GP(VS), 3 demostracion
	cp 002h		;7a5b
	ret nz			;7a5d
	call papel_e5		;7a5e   ; papel_e5: Limpia y prepara el sitio del texto
	ld hl,0c718h		;7a61   ; 0xC718 J2: nombre
	call di_nombre_e5		;7a64   ; di_nombre_e5: Las doce letras del nombre
	ld a,00bh		;7a67
	call di_e5		;7a69   ; di_e5: Un mensaje
	ld a,(0c94dh)		;7a6c   ; 0xC94D J2: ha pasado la meta
	ld b,a			;7a6f
	ld de,0c900h		;7a70   ; 0xC900 J2: piloto, 0 a 23
	ld hl,0d0aah		;7a73   ; 0xD0AA J2: puntos de mejora
	call premio_e5		;7a76   ; premio_e5: Los puntos de mejora de la carrera
	jr c,premia_fin_e5		;7a79   ; premia_fin_e5: Espera, y vuelve con acarreo
	call di_e5		;7a7b   ; di_e5: Un mensaje
	ld hl,0d0aah		;7a7e   ; 0xD0AA J2: puntos de mejora
	ld bc,0d0abh		;7a81   ; 0xD0AB J2: mejoras
	ld d,0c9h		;7a84
	call mejora_e5		;7a86   ; mejora_e5: Si los puntos pasan del listón de su equipo, una mejora
	jr c,premia_fin_e5		;7a89   ; premia_fin_e5: Espera, y vuelve con acarreo
	call di_mejora_e5		;7a8b   ; di_mejora_e5: El mensaje, y un dibujo de lo mejorado
premia_fin_e5:		; Espera, y vuelve con acarreo
	call 0d155h		;7a8e   ; b48 cambia_pagina: La que se veia pasa a pintarse, y al reves
	call espera_boton_e5		;7a91   ; espera_boton_e5: Una pausa, y espera un boton
	scf			;7a94   ; acarreo
	ret			;7a95
aviso_e5:		; Tras la octava: a partir de ahora hay que puntuar
	ld a,080h		;7a96
	call 0a000h		;7a98   ; b03 s_toca: Musica A en el proximo cuadro
	ld a,(0d002h)		;7a9b   ; 0xD002 carrera, 0 a 15
	cp 007h		;7a9e
	ret nz			;7aa0
	ld a,(0c70bh)		;7aa1   ; 0xC70B modo: 0 TESTING, 1 GP, 2 GP(VS), 3 demostracion
	dec a			;7aa4
	ret nz			;7aa5
	call papel_e5		;7aa6   ; papel_e5: Limpia y prepara el sitio del texto
	ld a,00ch		;7aa9
	call di_e5		;7aab   ; di_e5: Un mensaje
	jr premia_fin_e5		;7aae   ; premia_fin_e5: Espera, y vuelve con acarreo
compara_j2_e5:		; A dos: si el rival va peor, no hay consejo
	ld a,(0c70bh)		;7ab0   ; 0xC70B modo: 0 TESTING, 1 GP, 2 GP(VS), 3 demostracion
	cp 002h		;7ab3
	ret nz			;7ab5
	ld e,000h		;7ab6
	ld a,(de)			;7ab8
	call puesto_e5		;7ab9   ; puesto_e5: En que puesto del Mundial va el piloto A
	ld b,a			;7abc
	ld a,d			;7abd
	xor 001h		;7abe
	ld d,a			;7ac0
	ld e,000h		;7ac1
	ld a,(de)			;7ac3
	call puesto_e5		;7ac4   ; puesto_e5: En que puesto del Mundial va el piloto A
	cp b			;7ac7
	ret nc			;7ac8
consejo_e5:		; Un consejo al azar: del 14 al 21 segun la carrera, y se acabo
	ld a,(0d002h)		;7ac9   ; 0xD002 carrera, 0 a 15
	add a,00eh		;7acc
	cp 016h		;7ace
	jr c,consejo4_e5		;7ad0   ; consejo4_e5: Lo dice
consejo2_e5:		; Otro numero
	call azar_b_e5		;7ad2   ; azar_b_e5: Azar por debajo de B
	cp 016h		;7ad5
	jr nc,consejo2_e5		;7ad7   ; consejo2_e5: Otro numero
	cp 00fh		;7ad9
	jr nc,consejo4_e5		;7adb   ; consejo4_e5: Lo dice
consejo3_e5:		; De cuatro en cuatro
	add a,004h		;7add
	cp 00fh		;7adf
	jr c,consejo3_e5		;7ae1   ; consejo3_e5: De cuatro en cuatro
consejo4_e5:		; Lo dice
	call di_e5		;7ae3   ; di_e5: Un mensaje
	call 0d155h		;7ae6   ; b48 cambia_pagina: La que se veia pasa a pintarse, y al reves
	call espera_boton_e5		;7ae9   ; espera_boton_e5: Una pausa, y espera un boton
	pop af			;7aec
	scf			;7aed   ; acarreo
	ret			;7aee
premio_e5:		; Los puntos de mejora de la carrera: 4 por ganar, 2 por puntuar y 1 por llegar
	push hl			;7aef
	ld a,(de)			;7af0
	call puesto_e5		;7af1   ; puesto_e5: En que puesto del Mundial va el piloto A
	pop hl			;7af4
	or a			;7af5
	jr z,premio_gana_e5		;7af6   ; premio_gana_e5: El primero
	cp 006h		;7af8   ; ¿seis?
	jr c,premio_puntua_e5		;7afa   ; premio_puntua_e5: Del segundo al sexto
	ld a,b			;7afc
	or a			;7afd
	jr nz,premio_llega_e5		;7afe   ; premio_llega_e5: Ha llegado sin puntuar
	call compara_j2_e5		;7b00   ; compara_j2_e5: A dos
	scf			;7b03   ; acarreo
	ret			;7b04
premio_llega_e5:		; Ha llegado sin puntuar
	inc (hl)			;7b05
	ld a,006h		;7b06
	or a			;7b08
	ret			;7b09
premio_puntua_e5:		; Del segundo al sexto
	ld a,(hl)			;7b0a
	add a,002h		;7b0b
	ld (hl),a			;7b0d
	ld a,007h		;7b0e
	ret			;7b10
premio_gana_e5:		; El primero
	ld a,(hl)			;7b11
	add a,004h		;7b12
	ld (hl),a			;7b14
	ld a,008h		;7b15
	ret			;7b17
mejora_e5:		; Si los puntos pasan del listón de su equipo, una mejora
	ld e,000h		;7b18
	ld a,(de)			;7b1a
	ld e,(hl)			;7b1b
	srl a		;7b1c
	ld hl,07b9bh		;7b1e
	add a,l			;7b21   ; HL + A
	ld l,a			;7b22
	jr nc,mejora_equipo_e5		;7b23   ; mejora_equipo_e5: La lista de su equipo
	inc h			;7b25
mejora_equipo_e5:		; La lista de su equipo
	ld a,(hl)			;7b26
	ld hl,07ba7h		;7b27
	add a,l			;7b2a   ; HL + A
	ld l,a			;7b2b
	jr nc,mejora_nivel_e5		;7b2c   ; mejora_nivel_e5: Segun las que lleva
	inc h			;7b2e
mejora_nivel_e5:		; Segun las que lleva
	ld a,(bc)			;7b2f
	add a,l			;7b30   ; HL + A
	ld l,a			;7b31
	jr nc,mejora_mira_e5		;7b32   ; mejora_mira_e5: El liston
	inc h			;7b34
mejora_mira_e5:		; El liston
	ld a,(hl)			;7b35
	cp e			;7b36
	jr c,mejora_da_e5		;7b37   ; mejora_da_e5: La tercera, siempre el motor
	call compara_j2_e5		;7b39   ; compara_j2_e5: A dos
	ld a,00ah		;7b3c
	call di_e5		;7b3e   ; di_e5: Un mensaje
	scf			;7b41   ; acarreo
	ret			;7b42
mejora_da_e5:		; La tercera, siempre el motor: deja de gastarse
	push bc			;7b43
	push de			;7b44
	xor a			;7b45
	call di_e5		;7b46   ; di_e5: Un mensaje
	pop de			;7b49
	pop bc			;7b4a
	ld a,(bc)			;7b4b
	inc a			;7b4c
	ld (bc),a			;7b4d
	cp 003h		;7b4e
	jr nz,mejora_neumaticos_e5		;7b50   ; mejora_neumaticos_e5: Neumaticos, hasta cuatro
	ld (0c863h),a		;7b52   ; 0xC863 J1: motor que no se gasta
	or a			;7b55
	ret			;7b56
mejora_neumaticos_e5:		; Neumaticos, hasta cuatro
	ld hl,0c704h		;7b57   ; 0xC704 J1: neumaticos
	ld a,003h		;7b5a
	cp (hl)			;7b5c
	jr c,mejora_volante_e5		;7b5d   ; mejora_volante_e5: Volante, hasta cuatro
	inc (hl)			;7b5f
	ld e,010h		;7b60
	ld a,(de)			;7b62
	dec a			;7b63
	dec a			;7b64
	ld (de),a			;7b65
	ld a,004h		;7b66
	or a			;7b68
	ret			;7b69
mejora_volante_e5:		; Volante, hasta cuatro
	dec hl			;7b6a
	ld a,003h		;7b6b
	cp (hl)			;7b6d
	jr c,mejora_motor_e5		;7b6e   ; mejora_motor_e5: 5 km/h mas de maxima, si no pasa de 350
	inc (hl)			;7b70
mejora_volante2_e5:		; Un paso mas
	ld e,00ch		;7b71
	ld a,(de)			;7b73
	inc a			;7b74
	ld (de),a			;7b75
	ld a,005h		;7b76
	or a			;7b78
	ret			;7b79
mejora_motor_e5:		; 5 km/h mas de maxima, si no pasa de 350
	ld e,00ah		;7b7a
	ld a,(de)			;7b7c
	ld l,a			;7b7d
	inc de			;7b7e
	ld a,(de)			;7b7f
	ld h,a			;7b80
	ld bc,00350h		;7b81
	or a			;7b84
	push hl			;7b85
	sbc hl,bc		;7b86
	pop hl			;7b88
	jr nc,mejora_volante2_e5		;7b89   ; mejora_volante2_e5: Un paso mas
	ld a,005h		;7b8b
	add a,l			;7b8d
	daa			;7b8e   ; en BCD
	ld l,a			;7b8f
	jr nc,mejora_motor2_e5		;7b90   ; mejora_motor2_e5: La guarda
	inc h			;7b92
mejora_motor2_e5:		; La guarda
	ex de,hl			;7b93   ; cambia DE y HL
	ld (hl),d			;7b94
	dec hl			;7b95
	ld (hl),e			;7b96
	ld a,002h		;7b97
	or a			;7b99
	ret			;7b9a

; ----------------------------------------------------------------------
; DATOS listones_equipo_e5: Que lista de listones usa cada equipo
;   0x7b9b..0x7ba7  (12 bytes)
DATA_listones_equipo_e5:
	defb 000h,007h,007h,007h,011h,011h,007h,007h,011h,011h,000h,007h	; 7b9b  ............

; ----------------------------------------------------------------------
; DATOS listones_e5: Las tres listas: puntos que hacen falta para cada mejora
;   0x7ba7..0x7bc5  (30 bytes)
DATA_listones_e5:
	defb 007h,00fh,01fh,027h,030h,03bh,063h,002h,006h,00ch,012h,019h,022h,02bh,033h,03bh	; 7ba7  ...'0.c....."+3.
	defb 063h,001h,002h,004h,006h,009h,00ch,011h,015h,01fh,023h,02eh,03bh,063h	; 7bb7  c.........#..c

; ======================================================================
; CODIGO 0x7bc5..0x7bdb  (22 bytes)
; ======================================================================


azar_b_e5:		; Azar por debajo de B
	push bc			;7bc5
	ld b,a			;7bc6
	ld a,(0d023h)		;7bc7   ; 0xD023 semilla del azar
	rrca			;7bca
	ld c,a			;7bcb
	ld a,r		;7bcc   ; azar
	dec a			;7bce
	xor c			;7bcf
azar_b2_e5:		; Parte por dos
	cp b			;7bd0
	jr c,azar_b3_e5		;7bd1   ; azar_b3_e5: Lo guarda
	rra			;7bd3   ; de bit en bit
	jr azar_b2_e5		;7bd4   ; azar_b2_e5: Parte por dos
azar_b3_e5:		; Lo guarda
	ld (0d023h),a		;7bd6   ; 0xD023 semilla del azar
	pop bc			;7bd9
	ret			;7bda

; ----------------------------------------------------------------------
; DATOS textos_e5: Los mensajes
;   0x7bdb..0x7d9f  (452 bytes)
DATA_textos_e5:
	defb 0e2h,097h,0deh,0e9h,0dah,02dh,0bdh,096h,0f7h,000h,0c6h,0c4h,0dbh,0e9h,09eh,092h	; 7bdb  .....-..........
	defb 0e9h,093h,096h,0deh,000h,0b4h,0ddh,0bch,0deh,0ddh,0e9h,0cah,0dfh,0dch,02dh,096h	; 7beb  ..............-.
	defb 0deh,000h,0b4h,0ddh,0bch,0deh,0ddh,0e9h,09ch,0fdh,0f7h,092h,09eh,092h,096h,0deh	; 7bfb  ................
	defb 000h,0c0h,0b2h,0d4h,0e9h,09eh,092h,0e9h,093h,096h,0deh,000h,0cah,0ddh,0c4h,0deh	; 7c0b  ................
	defb 0d9h,0e9h,09fh,093h,09bh,09eh,092h,096h,0deh,000h,096h,0fdh,09fh,093h,095h,0f2h	; 7c1b  ................
	defb 0e3h,0deh,0e4h,093h,0a1h,000h,0e6h,08dh,093h,09ch,08eh,093h,095h,0f2h,0e3h,0deh	; 7c2b  ................
	defb 0e4h,093h,0a1h,000h,0f5h,093h,09ch,08eh,093h,095h,0f2h,0e3h,0deh,0e4h,093h,0a1h	; 7c3b  ................
	defb 00dh,000h,09bh,0deh,0fdh,0e8h,0fdh,0e8h,0a1h,0e3h,0deh,0f3h,020h,020h,020h,020h	; 7c4b  ............
	defb 020h,020h,000h,09ah,0e9h,0e2h,097h,0deh,0e9h,0dah,02dh,0bdh,0f3h,00dh,096h,0deh	; 7c5b    ........-.....
	defb 0fdh,0eah,0deh,08fh,0e3h,021h,000h,09bh,0fdh,0a4h,00dh,000h,09ah,093h,0eah,0fdh	; 7c6b  .....!..........
	defb 0e9h,038h,09eh,0fdh,0eah,0e6h,08dh,093h,09ch,08eh,093h,09ch,0e5h,092h,0e4h,0b9h	; 7c7b  .8..............
	defb 0deh,02dh,0d1h,0b5h,0b0h,0cah,0deh,0b0h,0e6h,0e5h,0f9h,0e9h,0e3h,0deh,097h,086h	; 7c8b  .-..............
	defb 0e2h,099h,0e3h,0e8h,021h,000h,092h,08fh,0e3h,095h,092h,0e0h,0eah,09dh,0deh,0f6h	; 7c9b  ....!...........
	defb 0a4h,0e6h,08dh,093h,09ch,08eh,093h,09ch,0e5h,099h,0fah,0eah,0deh,0b9h,0deh,02dh	; 7cab  ...............-
	defb 0d1h,0b5h,0cah,0deh,02dh,0e0h,0deh,08fh,0e3h,0a1h,000h,0b1h,0b8h,0beh,0d9h,086h	; 7cbb  ....-...........
	defb 0ech,0f0h,08fh,0eah,0dfh,0e5h,09ch,0e6h,09dh,0fah,0eah,0deh,092h,092h,08fh,0e3h	; 7ccb  ................
	defb 0f3h,0e9h,0e3h,0deh,0f3h,0e5h,092h,0e9h,0f6h,0a1h,000h,0e5h,0fdh,0e4h,092h,08fh	; 7cdb  ................
	defb 0e3h,0f3h,0a4h,097h,091h,092h,096h,0deh,0e0h,0deh,092h,09ch,0deh,0e3h,0deh,09dh	; 7ceb  ................
	defb 0a1h,000h,095h,09fh,092h,0fdh,0e0h,0deh,096h,0f7h,0a4h,096h,0f7h,0e0h,0deh,0e6h	; 7cfb  ................
	defb 0e0h,0deh,099h,0eah,097h,086h,0e2h,099h,0e3h,0a1h,000h,0e3h,0deh,0f3h,0a4h,0cch	; 7d0b  ................
	defb 0a7h,0b2h,0c5h,0d9h,0d7h,0afh,0cch,0dfh,0e3h,0deh,0fah,0fdh,09ch,08dh,093h,09ch	; 7d1b  ................
	defb 0e0h,0f7h,0a1h,000h,0e3h,0deh,0f3h,0a4h,0a5h,0a5h,0a5h,0edh,0e0h,0e6h,0e2h,099h	; 7d2b  ................
	defb 0f9h,098h,09dh,0f8h,0eah,0e5h,092h,0a1h,000h,0e3h,0deh,0f3h,0a4h,0a5h,0a5h,09bh	; 7d3b  ................
	defb 092h,0e9h,093h,0e9h,0e5h,092h,0f3h,0e9h,0e9h,0e4h,0deh,0f8h,08eh,098h,0eah,0f1h	; 7d4b  ................
	defb 0e5h,09ch,092h,0a1h,000h,0e3h,0deh,0f3h,0a4h,0efh,099h,0e3h,092h,0f9h,0e9h,0eah	; 7d5b  ................
	defb 096h,095h,0e0h,0deh,099h,09ch,0deh,08ch,0e5h,092h,0e9h,0e8h,0a1h,000h,0e3h,0deh	; 7d6b  ................
	defb 0f3h,0e8h,0a4h,095h,09fh,092h,0ebh,0e4h,0eah,097h,0f7h,092h,0f6h,021h,000h,047h	; 7d7b  .............!.G
	defb 041h,04dh,045h,020h,04fh,056h,045h,052h,000h,0a4h,0b1h,0afh,0cch,0dfh,09dh,0f9h	; 7d8b  AME OVER........
	defb 0fch,0f6h,0a1h,000h	; 7d9b

; ======================================================================
; CODIGO 0x7d9f..0x7e1d  (126 bytes)
; ======================================================================


di_e5:		; Un mensaje
	ld de,07bdbh		;7d9f
	call mensaje_e5		;7da2   ; mensaje_e5: DE, el mensaje A
	ex de,hl			;7da5   ; cambia DE y HL
	call di_texto_e5		;7da6   ; di_texto_e5: Hasta un codigo menor de 0x20
	call 0d466h		;7da9   ; b48 sprites_si_c: Enciende los sprites
	ret			;7dac
hueco_e5:		; La rejilla de sprites donde se escriben las letras: DE, el sitio
	call papel_borra_e5		;7dad   ; papel_borra_e5: Colores de los sprites, y sus dibujos en blanco
	ld hl,0a600h		;7db0
	ld c,000h		;7db3
	call vram_pag_e5		;7db5   ; vram_pag_e5: Escritura en la pagina oculta
	ex de,hl			;7db8   ; cambia DE y HL
hueco_fila_e5:		; Una fila
	push hl			;7db9
	ld b,006h		;7dba
	call fila_sprites_e5		;7dbc   ; fila_sprites_e5: B sprites seguidos, de 16 en 16 puntos
	pop hl			;7dbf
	ld a,07fh		;7dc0
	cp c			;7dc2
	jr c,hueco_fin_e5		;7dc3   ; hueco_fin_e5: Fin de la lista de sprites
	ld de,01000h		;7dc5
	add hl,de			;7dc8
	jr hueco_fila_e5		;7dc9   ; hueco_fila_e5: Una fila
hueco_fin_e5:		; Fin de la lista de sprites
	ld a,0d8h		;7dcb
	out (098h),a		;7dcd   ; a la VRAM
	ret			;7dcf
papel_e5:		; Limpia y prepara el sitio del texto
	call 0d44bh		;7dd0   ; b48 sprites_estampa: Los dibujos de los sprites en C800, para las letras de encima de la es
	ld de,00800h		;7dd3
	ld b,02fh		;7dd6
	call hueco_e5		;7dd8   ; hueco_e5: La rejilla de sprites donde se escriben las letras
	exx			;7ddb   ; cambia de registros
	ld de,0c808h		;7ddc   ; 0xC808 J1: velocidad (BCD, alto)
	exx			;7ddf   ; cambia de registros
	ret			;7de0
papel_borra_e5:		; Colores de los sprites, y sus dibujos en blanco
	ld hl,0a400h		;7de1
	call vram_pag_e5		;7de4   ; vram_pag_e5: Escritura en la pagina oculta
	ld a,b			;7de7
	ld bc,00200h		;7de8
	call llena_v_e5		;7deb   ; llena_v_e5: BC veces A
	ld hl,0c800h		;7dee   ; 0xC800 J1: piloto, 0 a 23
	or a			;7df1
	call vram_abajo_e5		;7df2   ; vram_abajo_e5: En los 64 KB de abajo
	ld bc,00800h		;7df5
	xor a			;7df8
	call llena_v_e5		;7df9   ; llena_v_e5: BC veces A
	ret			;7dfc
mensaje_e5:		; DE, el mensaje A
	or a			;7dfd
	ret z			;7dfe   ; nada que hacer
	ld b,a			;7dff
mensaje2_e5:		; Se salta uno
	ld a,(de)			;7e00
	inc de			;7e01
	or a			;7e02
	jr nz,mensaje2_e5		;7e03   ; mensaje2_e5: Se salta uno
	djnz mensaje2_e5		;7e05   ; mensaje2_e5: Se salta uno
	ret			;7e07
di_nombre_e5:		; Las doce letras del nombre
	ld b,00ch		;7e08   ; doce
di_nombre2_e5:		; Una
	ld a,(hl)			;7e0a
	exx			;7e0b   ; cambia de registros
	call di_letra_e5		;7e0c   ; di_letra_e5: Letra, fin de linea
	exx			;7e0f   ; cambia de registros
	inc hl			;7e10
	djnz di_nombre2_e5		;7e11   ; di_nombre2_e5: Una
	ret			;7e13
di_texto_e5:		; Hasta un codigo menor de 0x20
	ld a,(hl)			;7e14
	exx			;7e15   ; cambia de registros
	call di_letra_e5		;7e16   ; di_letra_e5: Letra, fin de linea
	exx			;7e19   ; cambia de registros
	inc hl			;7e1a
	jr di_texto_e5		;7e1b   ; di_texto_e5: Hasta un codigo menor de 0x20

; ----------------------------------------------------------------------
; DATOS resto_e5b2: Lo que hubiera en el sector. Nadie lo lee
;   0x7e1d..0x7e1e  (1 bytes)
DATA_resto_e5b2:
	defb 0c9h	; 7e1d

; ======================================================================
; CODIGO 0x7e1e..0x7f6d  (335 bytes)
; ======================================================================


di_letra_e5:		; Letra, fin de linea (0D) o final
	cp 00dh		;7e1e   ; ¿fin de linea?
	jp z,linea_nueva_e5		;7e20   ; linea_nueva_e5: A la linea siguiente
	cp 020h		;7e23   ; ¿un espacio?
	jr nc,di_letra2_e5		;7e25   ; di_letra2_e5: Una letra
	pop hl			;7e27
	exx			;7e28   ; cambia de registros
	ret			;7e29
di_letra2_e5:		; Una letra
	ld c,a			;7e2a
	call lee_letra_e5		;7e2b   ; lee_letra_e5: Lee el dibujo de la letra de la VRAM
	ld a,c			;7e2e
	cp 0deh		;7e2f   ; dakuten
	jr z,di_dakuten_e5		;7e31   ; di_dakuten_e5: El dakuten, 24 bytes antes
	cp 0dfh		;7e33   ; circulito
	jr nz,di_normal_e5		;7e35   ; di_normal_e5: La pinta y avanza 16 bytes
di_dakuten_e5:		; El dakuten, 24 bytes antes
	push de			;7e37
	ld a,e			;7e38
	sub 018h		;7e39
	ld e,a			;7e3b
	jr nc,di_dakuten2_e5		;7e3c   ; di_dakuten2_e5: Lo pinta
	dec d			;7e3e
di_dakuten2_e5:		; Lo pinta
	call pon_letra_e5		;7e3f   ; pon_letra_e5: La escribe en el dibujo del sprite
	pop de			;7e42
	ret			;7e43
di_normal_e5:		; La pinta y avanza 16 bytes
	call pon_letra_e5		;7e44   ; pon_letra_e5: La escribe en el dibujo del sprite
	ld a,010h		;7e47
	add a,e			;7e49   ; DE + A
	ld e,a			;7e4a
	jr nc,di_normal2_e5		;7e4b   ; di_normal2_e5: Vuelve
	inc d			;7e4d
di_normal2_e5:		; Vuelve
	ret			;7e4e
lee_letra_e5:		; Lee el dibujo de la letra de la VRAM
	ld l,a			;7e4f   ; HL = A
	ld h,000h		;7e50
	add hl,hl			;7e52   ; x2
	add hl,hl			;7e53   ; x4
	add hl,hl			;7e54   ; x8
	ld b,008h		;7e55   ; ocho
	call 0d2ach		;7e57   ; b48 vram_lee_alta: Lectura de los 64 KB de arriba
	ld hl,0d052h		;7e5a   ; 0xD052 una letra, 8 bytes
lee_letra2_e5:		; Una linea
	in a,(098h)		;7e5d   ; de la VRAM
	ld (hl),a			;7e5f
	inc hl			;7e60
	djnz lee_letra2_e5		;7e61   ; lee_letra2_e5: Una linea
	ret			;7e63
pon_letra_e5:		; La escribe en el dibujo del sprite
	ld h,d			;7e64
	ld l,e			;7e65
	or a			;7e66
	call vram_abajo_e5		;7e67   ; vram_abajo_e5: En los 64 KB de abajo
	ld hl,0d052h		;7e6a   ; 0xD052 una letra, 8 bytes
	ld b,008h		;7e6d   ; ocho
pon_letra2_e5:		; Una linea
	ld a,(hl)			;7e6f
	inc hl			;7e70
	out (098h),a		;7e71   ; a la VRAM
	djnz pon_letra2_e5		;7e73   ; pon_letra2_e5: Una linea
	ret			;7e75
fila_sprites_e5:		; B sprites seguidos, de 16 en 16 puntos
	ld a,h			;7e76
	out (098h),a		;7e77   ; a la VRAM
	ld a,010h		;7e79
	add a,l			;7e7b
	out (098h),a		;7e7c   ; a la VRAM
	ld l,a			;7e7e
	ld a,c			;7e7f
	out (098h),a		;7e80   ; a la VRAM
	add a,004h		;7e82
	ld c,a			;7e84
	out (098h),a		;7e85   ; a la VRAM
	djnz fila_sprites_e5		;7e87   ; fila_sprites_e5: B sprites seguidos, de 16 en 16 puntos
	ret			;7e89
puesto_e5:		; En que puesto del Mundial va el piloto A
	ld c,000h		;7e8a
	ld hl,0d05ah		;7e8c   ; 0xD05A la clasificacion: ocho pilotos
puesto2_e5:		; Lo busca
	cp (hl)			;7e8f
	jr z,puesto2_e5_7E96		;7e90   ; puesto2_e5_7E96
	inc hl			;7e92
	inc c			;7e93
	jr puesto2_e5		;7e94   ; puesto2_e5: Lo busca
puesto2_e5_7E96:
	ld a,c			;7e96
	ret			;7e97
puesto2_e5_7E98:
	ei			;7e98
	push bc			;7e99
	ld b,010h		;7e9a
puesto2_e5_7E9C:
	call puesto2_e5_7EA3		;7e9c   ; puesto2_e5_7EA3
	djnz puesto2_e5_7E9C		;7e9f   ; puesto2_e5_7E9C
	pop bc			;7ea1
	ret			;7ea2
puesto2_e5_7EA3:
	push bc			;7ea3
	ld c,01ch		;7ea4
espera_vuelta2_e5:		; 256 veces
	ld b,000h		;7ea6
espera_vuelta3_e5:		; Tiempo
	push hl			;7ea8
	pop hl			;7ea9
	djnz espera_vuelta3_e5		;7eaa   ; espera_vuelta3_e5: Tiempo
	dec c			;7eac
	jr nz,espera_vuelta2_e5		;7ead   ; espera_vuelta2_e5: 256 veces
	pop bc			;7eaf
	ret			;7eb0
llena_v_e5:		; BC veces A
	out (098h),a		;7eb1   ; a la VRAM
	dec c			;7eb3
	jr nz,llena_v_e5		;7eb4   ; llena_v_e5: BC veces A
	djnz llena_v_e5		;7eb6   ; llena_v_e5: BC veces A
	ret			;7eb8
vram_pag_e5:		; Escritura en la pagina oculta
	ld a,(0d010h)		;7eb9   ; 0xD010 0x40: que pagina se pinta
	add a,h			;7ebc
vram_pag2_e5:		; R#14 y la direccion
	rla			;7ebd
	rla			;7ebe
	rla			;7ebf
	and 007h		;7ec0   ; 0 a 7
	di			;7ec2
	out (099h),a		;7ec3
	ld a,08eh		;7ec5   ; R#14
	out (099h),a		;7ec7
	ld a,l			;7ec9
	out (099h),a		;7eca   ; al VDP
	ld a,h			;7ecc
	and 03fh		;7ecd
	or 040h		;7ecf
	out (099h),a		;7ed1   ; al VDP
	ret			;7ed3
sube_abajo_e5:		; B bytes de DE a los 64 KB de abajo
	or a			;7ed4
	call vram_abajo_e5		;7ed5   ; vram_abajo_e5: En los 64 KB de abajo
sube_abajo2_e5:		; Uno
	ld a,(de)			;7ed8
	inc de			;7ed9
	out (098h),a		;7eda   ; a la VRAM
	djnz sube_abajo2_e5		;7edc   ; sube_abajo2_e5: Uno
	ei			;7ede
	ret			;7edf
vram_abajo_e5:		; En los 64 KB de abajo
	or a			;7ee0
	ld a,h			;7ee1
	jr vram_pag2_e5		;7ee2   ; vram_pag2_e5: R#14 y la direccion
espera_boton_e5:		; Una pausa, y espera un boton
	call puesto2_e5_7E98		;7ee4   ; puesto2_e5_7E98
espera_boton2_e5:		; Mando o teclado
	call 0c027h		;7ee7   ; b02 r_mando1: Jugador 1 por el mando 1
	ld b,a			;7eea
	push bc			;7eeb
	call 0c021h		;7eec   ; b02 r_teclas1: Jugador 1 por el teclado
	pop bc			;7eef
	or b			;7ef0
	jr z,espera_boton2_e5		;7ef1   ; espera_boton2_e5: Mando o teclado
	ret			;7ef3
di_mejora_e5:		; El mensaje, y un dibujo de lo mejorado
	push af			;7ef4
	call di_e5		;7ef5   ; di_e5: Un mensaje
	ld a,017h		;7ef8
	call di_e5		;7efa   ; di_e5: Un mensaje
	pop af			;7efd
	ld hl,l7f6ch		;7efe
	add a,l			;7f01   ; HL + A
	ld l,a			;7f02
	jr nc,di_mejora2_e5		;7f03   ; di_mejora2_e5: Cual
	inc h			;7f05
di_mejora2_e5:		; Cual
	ld a,(hl)			;7f06
	exx			;7f07   ; cambia de registros
	push af			;7f08
	ld hl,00020h		;7f09
	add hl,de			;7f0c
	ld a,l			;7f0d
	and 0e0h		;7f0e
	ld l,a			;7f10
	push hl			;7f11
	ld de,07f80h		;7f12
	ld b,020h		;7f15   ; 32
	call sube_abajo_e5		;7f17   ; sube_abajo_e5: B bytes de DE a los 64 KB de abajo
	pop hl			;7f1a
	ld de,0c800h		;7f1b   ; 0xC800 J1: piloto, 0 a 23
	or a			;7f1e   ; sin acarreo
	sbc hl,de		;7f1f
	srl h		;7f21
	rr l		;7f23
	push hl			;7f25
	ld de,0a400h		;7f26
	add hl,de			;7f29
	ld b,040h		;7f2a   ; 64 veces
	ld a,023h		;7f2c
	call 0d2c9h		;7f2e   ; b48 llena: B veces A en la pagina oculta
	pop hl			;7f31
	srl h		;7f32
	rr l		;7f34
	srl h		;7f36
	rr l		;7f38
	push hl			;7f3a
	ld de,0a600h		;7f3b
	add hl,de			;7f3e
	call vram_pag_e5		;7f3f   ; vram_pag_e5: Escritura en la pagina oculta
	pop hl			;7f42
	ld a,l			;7f43
	ex af,af'			;7f44   ; guarda A
	pop af			;7f45
	ld b,001h		;7f46
	cp 003h		;7f48
	jr nz,di_mejora3_e5		;7f4a   ; di_mejora3_e5: Sus sprites
	ld b,004h		;7f4c
di_mejora3_e5:		; Sus sprites
	add a,a			;7f4e   ; x2
	ld hl,07f72h		;7f4f
	add a,l			;7f52   ; HL + A
	ld l,a			;7f53
	jr nc,di_mejora4_e5		;7f54   ; di_mejora4_e5: Uno
	inc h			;7f56
di_mejora4_e5:		; Uno
	ld a,(hl)			;7f57
	out (098h),a		;7f58   ; a la VRAM
	inc hl			;7f5a
	ld a,(hl)			;7f5b
	out (098h),a		;7f5c   ; a la VRAM
	ex af,af'			;7f5e   ; guarda A
	inc hl			;7f5f
	out (098h),a		;7f60   ; a la VRAM
	ex af,af'			;7f62   ; guarda A
	out (098h),a		;7f63   ; a la VRAM
	djnz di_mejora4_e5		;7f65   ; di_mejora4_e5: Uno
	ld a,0d8h		;7f67
	out (098h),a		;7f69   ; a la VRAM
	ei			;7f6b
L_7F6C:
	ret			;7f6c

; ----------------------------------------------------------------------
; DATOS dib_mejora_e5: Que dibujo va con cada mejora, y sus 32 bytes
;   0x7f6d..0x7fa0  (51 bytes)
DATA_dib_mejora_e5:
	defb 002h,001h,001h,003h,000h,06ch,039h,092h,039h,09ch,039h,06bh,02ah,06bh,047h,0a0h	; 7f6d  .....l9.9.9k*kG.
	defb 029h,0a0h,048h,00fh,03fh,070h,060h,0c0h,0c0h,0c0h,0c0h,0e0h,060h,070h,03ch,01ch	; 7f7d  ).H.?p`.....`p<.
	defb 000h,000h,003h,0c0h,0f0h,038h,01ch,00ch,00eh,006h,006h,006h,006h,00ch,00ch,018h	; 7f8d  .....8..........
	defb 030h,060h,080h	; 7f9d

; ======================================================================
; CODIGO 0x7fa0..0x7fbc  (28 bytes)
; ======================================================================


linea_nueva_e5:		; A la linea siguiente
	ld hl,07fbch		;7fa0
linea_nueva2_e5:		; Mira en que linea esta
	push de			;7fa3
	ld c,(hl)			;7fa4
	inc hl			;7fa5
	ld b,(hl)			;7fa6
	inc hl			;7fa7
	ex de,hl			;7fa8   ; cambia DE y HL
	or a			;7fa9   ; sin acarreo
	sbc hl,bc		;7faa
	jr c,linea_nueva3_e5		;7fac   ; linea_nueva3_e5: Su principio
	ld a,l			;7fae   ; ¿HL = 0?
	or h			;7faf
	jr z,linea_nueva4_e5		;7fb0   ; linea_nueva4_e5: Vuelve
	ex de,hl			;7fb2   ; cambia DE y HL
	pop de			;7fb3
	jr linea_nueva2_e5		;7fb4   ; linea_nueva2_e5: Mira en que linea esta
linea_nueva3_e5:		; Su principio
	ld e,c			;7fb6
	ld d,b			;7fb7
	pop bc			;7fb8
	push de			;7fb9
linea_nueva4_e5:		; Vuelve
	pop de			;7fba
	ret			;7fbb

; ----------------------------------------------------------------------
; DATOS lineas_e5: Donde empieza cada linea
;   0x7fbc..0x7fd0  (20 bytes)
DATA_lineas_e5:
	defb 0c8h,0c8h,088h,0c9h,048h,0cah,008h,0cbh,0c8h,0cbh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fbc  ....H...........
	defb 0ffh,0ffh,0ffh,0ffh	; 7fcc

; ----------------------------------------------------------------------
; DATOS resto_e5b3: FF
;   0x7fd0..0x8000  (48 bytes)
DATA_resto_e5b3:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fd0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fe0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ff0  ................
