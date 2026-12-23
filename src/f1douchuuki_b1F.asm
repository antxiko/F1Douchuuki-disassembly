; ==========================================================================
; F1 Douchuuki - Namcot (1990) - MSX2 - disquete - 1F: estampa 6, segunda mitad
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x06000


; ----------------------------------------------------------------------
; DATOS dib_e6b: Sigue el dibujo
;   0x6000..0x66e9  (1769 bytes)
DATA_dib_e6b:
	defb 016h,066h,011h,011h,003h,066h,066h,002h,061h,016h,066h,066h,002h,061h,011h,011h	; 6000  .f...ff.a.ff.a..
	defb 001h,01eh,0eeh,0eeh,013h,0e2h,0aah,022h,011h,011h,03dh,02ah,0a2h,027h,07eh,0eeh	; 6010  ......."..=*.'~.
	defb 0eeh,009h,022h,022h,004h,021h,011h,011h,005h,066h,011h,011h,003h,066h,066h,002h	; 6020  .."".!...f...ff.
	defb 011h,011h,007h,0eeh,0eeh,014h,0e2h,0aah,022h,011h,011h,005h,015h,055h,051h,011h	; 6030  ........"....UQ.
	defb 011h,034h,02ah,0a2h,027h,07eh,0eeh,0eeh,009h,022h,022h,004h,021h,011h,011h,001h	; 6040  .4*.'~..."".!...
	defb 012h,022h,022h,001h,011h,011h,005h,066h,066h,001h,011h,011h,007h,01eh,0eeh,0eeh	; 6050  .""....ff.......
	defb 014h,0e2h,0aah,022h,011h,011h,005h,055h,011h,015h,011h,011h,034h,02ah,0a2h,027h	; 6060  ..."...U....4*.'
	defb 07eh,0eeh,0eeh,009h,022h,022h,005h,011h,012h,022h,022h,004h,011h,011h,007h,012h	; 6070  ~...""..."".....
	defb 022h,021h,011h,011h,002h,01eh,0eeh,0eeh,014h,0e2h,0aah,022h,011h,011h,005h,055h	; 6080  "!........."...U
	defb 051h,015h,011h,011h,034h,02ah,0a2h,027h,07eh,0eeh,0eeh,009h,022h,022h,005h,011h	; 6090  Q...4*.'~...""..
	defb 022h,022h,005h,011h,011h,003h,022h,022h,001h,021h,011h,022h,022h,002h,011h,011h	; 60a0  ""...."".!.""...
	defb 003h,0eeh,0eeh,014h,0e2h,0aah,022h,011h,011h,005h,015h,055h,051h,011h,011h,034h	; 60b0  ......"....UQ..4
	defb 02ah,0aah,027h,07eh,0eeh,0eeh,009h,022h,022h,005h,012h,022h,022h,005h,011h,011h	; 60c0  *.'~...""..""...
	defb 003h,022h,022h,002h,011h,022h,022h,002h,021h,011h,012h,011h,0eeh,0eeh,014h,0e2h	; 60d0  ."".."".!.......
	defb 0aah,022h,011h,011h,005h,051h,015h,055h,051h,011h,011h,033h,02ah,0a2h,027h,0eeh	; 60e0  ."...Q.UQ..3*.'.
	defb 0eeh,00ah,022h,022h,005h,012h,022h,022h,005h,011h,011h,003h,022h,022h,002h,011h	; 60f0  ..""..""....""..
	defb 022h,022h,002h,021h,011h,012h,011h,0eeh,0eeh,014h,0e2h,0aah,022h,011h,011h,005h	; 6100  "".!........"...
	defb 051h,011h,015h,051h,011h,011h,033h,02ah,0a2h,027h,07eh,0eeh,0eeh,008h,0e2h,022h	; 6110  Q..Q..3*.'~...."
	defb 0aah,0a2h,022h,022h,001h,021h,012h,022h,022h,005h,011h,011h,003h,022h,022h,002h	; 6120  .."".!.""...."".
	defb 021h,022h,022h,002h,021h,011h,012h,011h,0eeh,0eeh,005h,0e7h,0eeh,0eeh,00dh,0e2h	; 6130  !"".!...........
	defb 0aah,022h,011h,011h,005h,015h,055h,055h,001h,011h,011h,034h,02ah,0a2h,027h,07eh	; 6140  ."....UU...4*.'~
	defb 0eeh,0eeh,008h,0e2h,02ah,0aah,0aah,001h,022h,022h,001h,021h,022h,022h,006h,011h	; 6150  ....*..."".!""..
	defb 011h,003h,022h,022h,002h,021h,022h,022h,003h,011h,012h,011h,01eh,0eeh,0eeh,004h	; 6160  .."".!""........
	defb 0e7h,0e7h,001h,0eeh,0eeh,00ch,0e2h,0aah,022h,011h,011h,03dh,02ah,0a2h,027h,07eh	; 6170  ........"..=*.'~
	defb 0eeh,0eeh,008h,0e2h,0aah,0aah,002h,0a2h,022h,021h,022h,022h,006h,011h,011h,003h	; 6180  ........"!""....
	defb 022h,022h,002h,021h,022h,022h,003h,011h,012h,011h,01eh,0eeh,0eeh,013h,0e2h,0aah	; 6190  "".!""..........
	defb 022h,011h,011h,03dh,02ah,0a2h,027h,07eh,0eeh,0eeh,008h,0eah,0aah,0aah,003h,022h	; 61a0  "..=*.'~......."
	defb 022h,003h,02ah,0aah,0aah,001h,0a2h,022h,011h,011h,003h,022h,022h,003h,012h,02ah	; 61b0  ".*...."...""..*
	defb 0a2h,022h,021h,012h,011h,01eh,0eeh,0eeh,005h,07eh,07eh,001h,0eeh,0eeh,00bh,0e2h	; 61c0  ."!......~~.....
	defb 0aah,022h,011h,011h,03dh,02ah,0a2h,027h,07eh,0eeh,0eeh,008h,0eah,0aah,0aah,003h	; 61d0  ."..=*.'~.......
	defb 022h,022h,002h,02ah,0aah,0aah,003h,022h,011h,011h,003h,022h,022h,001h,02ah,0a2h	; 61e0  "".*..."..."".*.
	defb 012h,0aah,0aah,001h,022h,021h,012h,021h,01eh,0eeh,0eeh,013h,0e2h,0aah,022h,011h	; 61f0  ...."!.!......".
	defb 011h,03dh,02ah,0a2h,027h,07eh,0eeh,0eeh,008h,0aah,0aah,004h,0a2h,022h,02ah,0aah	; 6200  .=*.'~......."*.
	defb 0aah,004h,022h,011h,011h,003h,022h,022h,001h,0aah,0a2h,012h,0aah,0aah,001h,0a2h	; 6210  .."...""........
	defb 022h,012h,021h,011h,0eeh,0eeh,013h,0e2h,0aah,022h,011h,011h,03dh,02ah,0a2h,027h	; 6220  ".!......"..=*.'
	defb 0eeh,0eeh,009h,0aah,0aah,00ch,022h,011h,011h,003h,022h,022h,001h,0aah,0a2h,012h	; 6230  ......"...""....
	defb 0aah,0aah,002h,022h,012h,021h,011h,0eeh,0eeh,007h,0e7h,0eeh,0eeh,00ah,0e2h,0aah	; 6240  ...".!..........
	defb 022h,011h,011h,03ch,055h,02ah,0a2h,027h,07eh,0eeh,0eeh,008h,0aah,0aah,00ch,022h	; 6250  "..<U*.'~......"
	defb 011h,011h,003h,022h,02ah,0aah,0aah,001h,012h,0aah,0aah,002h,022h,012h,021h,011h	; 6260  ..."*.......".!.
	defb 0eeh,0eeh,007h,0e7h,07eh,0eeh,0eeh,009h,0e2h,0aah,022h,011h,011h,03ah,014h,041h	; 6270  ....~....."..:.A
	defb 055h,02ah,0a2h,027h,07eh,0eeh,0eeh,008h,0aah,0aah,00ch,022h,011h,011h,003h,022h	; 6280  U*.'~......"..."
	defb 02ah,0aah,0aah,001h,021h,02ah,0aah,0aah,001h,0a2h,012h,021h,011h,0eeh,0eeh,013h	; 6290  *...!*.....!....
	defb 0e2h,0aah,022h,011h,011h,03ah,014h,045h,053h,02ah,0a2h,027h,07eh,0eeh,0eeh,008h	; 62a0  .."..:.ES*.'~...
	defb 0aah,0aah,00ch,022h,011h,011h,003h,022h,02ah,0aah,0aah,001h,021h,02ah,0aah,0aah	; 62b0  ..."..."*...!*..
	defb 001h,0a2h,012h,021h,011h,0eeh,0eeh,013h,0e2h,0aah,022h,011h,011h,03ah,044h,045h	; 62c0  ...!......"..:DE
	defb 053h,02ah,0a2h,027h,07eh,0eeh,0eeh,008h,0aah,0aah,00ch,022h,011h,011h,003h,022h	; 62d0  S*.'~......"..."
	defb 02ah,0aah,0aah,001h,0a1h,02ah,0aah,0aah,001h,0a2h,012h,022h,011h,0eeh,0eeh,013h	; 62e0  *....*....."....
	defb 0e2h,0aah,022h,011h,011h,03ah,044h,047h,076h,02ah,0a2h,027h,07eh,0eeh,0eeh,008h	; 62f0  .."..:DGv*.'~...
	defb 0aah,0aah,00ch,0a2h,011h,011h,003h,022h,02ah,0aah,0aah,001h,0a2h,02ah,0aah,0aah	; 6300  ......."*....*..
	defb 001h,0a2h,021h,022h,011h,0eeh,0eeh,013h,0e2h,0aah,022h,011h,011h,03ah,077h,067h	; 6310  ..!"......"..:wg
	defb 076h,02ah,0a2h,027h,07eh,0eeh,0eeh,008h,0aah,0aah,00ch,0a2h,011h,011h,003h,022h	; 6320  v*.'~.........."
	defb 02ah,0aah,0aah,001h,0a2h,02ah,0aah,0aah,001h,0a2h,021h,022h,011h,0eeh,0eeh,013h	; 6330  *....*....!"....
	defb 0e2h,0aah,022h,011h,011h,03ah,077h,067h,076h,01ah,0aah,027h,07eh,0eeh,0eeh,008h	; 6340  .."..:wgv..'~...
	defb 0aah,0aah,00ch,0a2h,011h,011h,003h,022h,022h,001h,0aah,0aah,002h,02ah,0aah,0aah	; 6350  .......""....*..
	defb 001h,0a2h,021h,022h,011h,077h,07eh,0eeh,0eeh,011h,0e2h,0aah,022h,011h,011h,039h	; 6360  ..!".w~....."..9
	defb 017h,076h,067h,076h,01ah,0a2h,027h,07eh,0eeh,0eeh,008h,0aah,0aah,00ch,0a2h,011h	; 6370  .vgv..'~........
	defb 011h,003h,022h,022h,001h,0aah,0aah,002h,02ah,0aah,0aah,001h,0a2h,021h,022h,011h	; 6380  ..""....*....!".
	defb 077h,077h,002h,0eeh,0eeh,010h,0e2h,0aah,022h,011h,011h,039h,017h,076h,067h,076h	; 6390  ww......"..9.vgv
	defb 01ah,0aah,027h,07eh,0eeh,0eeh,008h,0aah,0aah,00ch,07eh,077h,011h,061h,061h,002h	; 63a0  ..'~......~w.aa.
	defb 022h,0aah,0aah,002h,02ah,0aah,0aah,001h,0a2h,021h,022h,011h,077h,077h,003h,0eeh	; 63b0  "...*....!".ww..
	defb 0eeh,006h,0e7h,0eeh,0eeh,007h,0e2h,0aah,022h,011h,011h,039h,017h,076h,017h,076h	; 63c0  ........"..9.v.v
	defb 01ah,0a2h,027h,0eeh,0eeh,009h,0aah,0aah,00bh,0aeh,07eh,07eh,001h,077h,076h,016h	; 63d0  ..'.......~~.wv.
	defb 016h,001h,012h,02ah,0aah,0aah,004h,0a2h,021h,022h,011h,077h,077h,003h,07eh,0eeh	; 63e0  ...*....!".ww.~.
	defb 0eeh,005h,07eh,0eeh,0eeh,007h,0e2h,0aah,022h,011h,011h,039h,017h,076h,017h,076h	; 63f0  ..~....."..9.v.v
	defb 01ah,0a2h,027h,0eeh,0eeh,009h,0aah,0aah,00bh,07eh,07eh,002h,077h,076h,016h,016h	; 6400  ..'......~~.wv..
	defb 001h,011h,02ah,0aah,0aah,005h,012h,022h,011h,077h,077h,004h,0eeh,0eeh,00eh,0e2h	; 6410  ..*....".ww.....
	defb 0aah,022h,011h,011h,039h,077h,061h,017h,076h,02ah,0a2h,027h,07eh,0eeh,0eeh,008h	; 6420  ."..9wa.v*.'~...
	defb 0aah,0aah,00bh,07eh,077h,0e7h,0e7h,001h,076h,016h,016h,001h,061h,062h,0aah,0aah	; 6430  ...~w...v...ab..
	defb 005h,012h,022h,011h,077h,077h,004h,0eeh,0eeh,006h,07eh,0eeh,0eeh,006h,0e2h,0aah	; 6440  ..".ww....~.....
	defb 022h,011h,011h,039h,077h,061h,017h,076h,01ah,0a2h,027h,0eeh,0eeh,009h,0aah,0aah	; 6450  "..9wa.v..'.....
	defb 00bh,07eh,077h,0e7h,0e7h,001h,076h,011h,016h,061h,062h,0aah,0aah,005h,012h,022h	; 6460  .~w...v..ab...."
	defb 011h,077h,077h,004h,07eh,0eeh,0eeh,00dh,0e2h,0aah,022h,011h,011h,039h,076h,061h	; 6470  .ww.~....."..9va
	defb 017h,076h,01ah,0a2h,027h,07eh,0eeh,0eeh,008h,0aah,0aah,00ah,0a7h,077h,0e7h,0e7h	; 6480  .v..'~.......w..
	defb 002h,076h,011h,011h,001h,016h,012h,0aah,0aah,005h,022h,022h,001h,011h,077h,077h	; 6490  .v........""..ww
	defb 004h,07eh,0eeh,0eeh,00dh,0e2h,0aah,022h,011h,011h,039h,066h,061h,017h,066h,01ah	; 64a0  .~....."..9fa.f.
	defb 0a2h,027h,07eh,0eeh,0eeh,008h,0aah,0aah,00ah,0a7h,0e7h,0e7h,003h,076h,016h,016h	; 64b0  .'~..........v..
	defb 002h,012h,02ah,0aah,0aah,004h,022h,022h,001h,011h,077h,077h,004h,07eh,0eeh,0eeh	; 64c0  ..*...""..ww.~..
	defb 00dh,0e2h,0aah,022h,011h,011h,038h,016h,076h,011h,017h,061h,01ah,0aah,027h,07eh	; 64d0  ..."..8.v..a..'~
	defb 0eeh,0eeh,008h,0eah,0aah,0aah,009h,0a7h,0e7h,0e7h,003h,066h,016h,016h,001h,011h	; 64e0  ...........f....
	defb 067h,02ah,0aah,0aah,004h,022h,022h,001h,011h,077h,077h,004h,07eh,0eeh,0eeh,00dh	; 64f0  g*...""..ww.~...
	defb 0e2h,0aah,022h,011h,011h,038h,017h,076h,011h,016h,071h,01ah,0a2h,027h,07eh,0eeh	; 6500  .."..8.v..q..'~.
	defb 0eeh,008h,0eah,0aah,0aah,009h,0a7h,0e7h,0eeh,07eh,076h,0e6h,016h,011h,011h,001h	; 6510  .........~v.....
	defb 067h,02ah,0aah,0aah,004h,0a2h,022h,011h,077h,077h,005h,0eeh,0eeh,00dh,0e2h,0aah	; 6520  g*....".ww......
	defb 022h,011h,011h,038h,017h,066h,011h,067h,061h,01ah,0aah,027h,07eh,0eeh,0eeh,003h	; 6530  "..8.f.ga..'~...
	defb 0e7h,0eeh,0eeh,003h,0eah,0aah,0aah,009h,0a7h,0e7h,0eeh,07eh,076h,0e6h,016h,011h	; 6540  ...........~v...
	defb 011h,001h,067h,02ah,0aah,0aah,004h,0a2h,022h,011h,077h,077h,005h,0eeh,0eeh,00dh	; 6550  ..g*....".ww....
	defb 0e2h,0aah,022h,011h,011h,038h,017h,066h,011h,067h,066h,01ah,0aah,027h,07eh,0eeh	; 6560  .."..8.f.gf..'~.
	defb 0eeh,003h,0e7h,0eeh,0eeh,003h,0e2h,0aah,0aah,009h,0a7h,0e7h,0eeh,076h,067h,0e6h	; 6570  .............vg.
	defb 011h,011h,001h,016h,077h,02ah,0aah,0aah,004h,0a2h,022h,011h,077h,077h,005h,07eh	; 6580  ....w*....".ww.~
	defb 0eeh,0eeh,00ch,0e2h,0aah,022h,011h,011h,038h,077h,061h,011h,067h,076h,01ah,0a2h	; 6590  ....."..8wa.gv..
	defb 027h,07eh,0eeh,0eeh,002h,0e7h,0eeh,0eeh,004h,0e2h,0aah,0aah,009h,0a7h,077h,076h	; 65a0  '~............wv
	defb 06eh,0e7h,0e6h,011h,016h,067h,077h,022h,0aah,0aah,004h,0a2h,022h,017h,077h,077h	; 65b0  n....gw"....".ww
	defb 006h,0eeh,0eeh,00ch,0e2h,0aah,022h,011h,011h,038h,077h,061h,016h,067h,076h,01ah	; 65c0  ......"..8wa.gv.
	defb 0a2h,027h,07eh,0eeh,0eeh,008h,0e2h,0aah,0aah,009h,0a7h,066h,06eh,0eeh,0e7h,0e6h	; 65d0  .'~........fn...
	defb 016h,067h,077h,077h,001h,022h,0aah,0aah,004h,0a2h,022h,017h,077h,077h,006h,07eh	; 65e0  .gww."....".ww.~
	defb 0eeh,0eeh,00bh,0e2h,0aah,022h,011h,011h,038h,077h,061h,016h,067h,076h,01ah,0aah	; 65f0  ....."..8wa.gv..
	defb 027h,07eh,0eeh,0eeh,008h,0e2h,0aah,0aah,009h,0a6h,0eeh,0eeh,002h,0e7h,0e6h,067h	; 6600  '~.............g
	defb 077h,077h,002h,022h,0aah,0aah,004h,0a2h,022h,017h,077h,077h,007h,07eh,0eeh,0eeh	; 6610  ww."....".ww.~..
	defb 00ah,0e2h,0aah,022h,022h,039h,077h,061h,012h,027h,076h,01ah,0a2h,027h,07eh,0eeh	; 6620  ...""9wa.'v..'~.
	defb 0eeh,008h,0e2h,0aah,0aah,009h,0a7h,0eeh,0eeh,002h,0e7h,0e6h,077h,077h,003h,022h	; 6630  ............ww."
	defb 0aah,0aah,004h,0a2h,022h,017h,077h,077h,007h,07eh,0eeh,0eeh,00ah,0e7h,07eh,0eeh	; 6640  ....".ww.~....~.
	defb 0eeh,03fh,0e7h,077h,07eh,0eeh,0eeh,008h,0e2h,0aah,0aah,009h,0a7h,0eeh,0eeh,002h	; 6650  .?.w~...........
	defb 0e7h,0e6h,077h,077h,002h,076h,022h,0aah,0aah,004h,0a2h,022h,017h,077h,077h,008h	; 6660  ..ww.v"....".ww.
	defb 07eh,0eeh,0eeh,009h,0e6h,067h,077h,077h,03fh,076h,067h,07eh,0eeh,0eeh,008h,0e2h	; 6670  ~....gww?vg~....
	defb 0aah,0aah,009h,0a7h,0eeh,07eh,0eeh,0e7h,0e6h,077h,077h,002h,076h,022h,0aah,0aah	; 6680  .....~...ww.v"..
	defb 004h,0a2h,021h,017h,077h,077h,009h,0eeh,0eeh,009h,0e6h,067h,077h,077h,03fh,076h	; 6690  ..!.ww.....gww?v
	defb 067h,07eh,0eeh,0eeh,009h,02ah,0aah,0aah,008h,0a7h,0eeh,07eh,0eeh,0e7h,0e6h,077h	; 66a0  g~...*.....~...w
	defb 077h,002h,076h,022h,0aah,0aah,004h,0a2h,021h,017h,077h,077h,009h,07eh,0eeh,0eeh	; 66b0  w.v"....!.ww.~..
	defb 008h,0e1h,016h,066h,066h,03fh,061h,017h,07eh,0eeh,0eeh,009h,0e2h,02ah,0aah,0aah	; 66c0  ...ff?a.~....*..
	defb 007h,0a7h,0eeh,07eh,0eeh,0e7h,0e6h,077h,067h,077h,076h,022h,0aah,0aah,004h,022h	; 66d0  ...~...wgwv"..."
	defb 021h,017h,077h,077h,009h,07eh,0eeh,0eeh,007h	; 66e0  !.ww.~...

; ----------------------------------------------------------------------
; DATOS resto_e6b1: Lo que hubiera en el sector. Nadie lo lee
;   0x66e9..0x7a00  (4887 bytes)
DATA_resto_e6b1:
	defb 066h,004h,0bch,0ddh,0ddh,00bh,0dch,0cch,0cch,002h,0b1h,01ah,0bch,0cch,0cch,004h	; 66e9  f...............
	defb 0c1h,0eeh,0eeh,008h,022h,0e6h,072h,011h,011h,00ch,071h,011h,011h,002h,071h,011h	; 66f9  ....".r...q...q.
	defb 011h,002h,021h,011h,011h,002h,012h,021h,011h,021h,021h,001h,011h,011h,001h,012h	; 6709  ..!....!.!!.....
	defb 012h,001h,011h,012h,021h,011h,011h,002h,012h,071h,011h,011h,002h,071h,011h,011h	; 6719  ....!....q...q..
	defb 002h,071h,011h,011h,007h,012h,076h,0e2h,02eh,0eeh,0eeh,00ah,0cdh,0ddh,0ddh,007h	; 6729  .q....v.........
	defb 0dch,0cch,0b1h,016h,066h,066h,002h,06bh,0cdh,0ddh,0ddh,00bh,0dch,0cch,0cch,002h	; 6739  ....ff.k........
	defb 0b1h,01ah,0bbh,0cch,0cch,005h,0a1h,0eeh,0eeh,007h,022h,0e6h,072h,011h,011h,00ch	; 6749  ..........".r...
	defb 071h,011h,011h,002h,071h,011h,011h,002h,021h,011h,011h,002h,012h,012h,001h,011h	; 6759  q...q...!.......
	defb 021h,021h,001h,011h,011h,001h,012h,012h,001h,011h,021h,021h,001h,011h,011h,002h	; 6769  !!........!!....
	defb 012h,071h,011h,011h,002h,071h,011h,011h,002h,071h,011h,011h,007h,012h,076h,0e2h	; 6779  .q...q...q....v.
	defb 02eh,0eeh,0eeh,009h,0ech,0ddh,0ddh,008h,0dch,0cch,0bah,016h,066h,066h,002h,0bch	; 6789  ............ff..
	defb 0ddh,0ddh,00ch,0dch,0cch,0cch,002h,0b1h,01ah,0bbh,0cch,0cch,004h,01ch,0cch,0a1h	; 6799  ................
	defb 0eeh,0eeh,006h,022h,0e6h,072h,011h,011h,00ch,071h,011h,011h,002h,071h,011h,011h	; 67a9  ...".r...q...q..
	defb 002h,021h,011h,011h,002h,012h,011h,021h,021h,002h,011h,011h,001h,012h,012h,002h	; 67b9  .!.....!!.......
	defb 011h,021h,011h,011h,002h,012h,071h,011h,011h,002h,071h,011h,011h,002h,071h,011h	; 67c9  .!....q...q...q.
	defb 011h,007h,012h,076h,0e2h,02eh,0eeh,0eeh,009h,0ech,0ddh,0ddh,008h,0cch,0cch,001h	; 67d9  ...v............
	defb 0bbh,011h,066h,066h,001h,06bh,0cdh,0ddh,0ddh,00ch,0dch,0cch,0cch,002h,0b1h,011h	; 67e9  ..ff.k..........
	defb 0abh,0cch,0cch,004h,0c1h,0bch,0cch,0a1h,0eeh,0eeh,005h,022h,0e6h,072h,011h,011h	; 67f9  ...........".r..
	defb 00ch,071h,011h,011h,002h,071h,011h,011h,002h,021h,011h,011h,002h,012h,011h,012h	; 6809  .q...q...!......
	defb 021h,021h,001h,011h,011h,001h,012h,012h,001h,021h,011h,021h,011h,011h,002h,012h	; 6819  !!.......!.!....
	defb 071h,011h,011h,002h,071h,011h,011h,002h,071h,011h,011h,007h,012h,076h,0e2h,02eh	; 6829  q...q...q....v..
	defb 0eeh,0eeh,009h,0cdh,0ddh,0ddh,008h,0cch,0cch,001h,0cbh,011h,016h,066h,0bch,0ddh	; 6839  .............f..
	defb 0ddh,00dh,0cch,0cch,003h,0b1h,011h,0abh,0bch,0cch,0cch,004h,011h,0bch,0cch,0a1h	; 6849  ................
	defb 0eeh,0eeh,004h,022h,0e6h,072h,011h,011h,00ch,071h,011h,011h,002h,071h,011h,011h	; 6859  ...".r...q...q..
	defb 002h,021h,011h,011h,002h,012h,011h,011h,001h,021h,021h,001h,011h,011h,001h,012h	; 6869  .!.......!!.....
	defb 012h,001h,011h,011h,001h,021h,011h,011h,002h,012h,071h,011h,011h,002h,071h,011h	; 6879  .....!....q...q.
	defb 011h,002h,071h,011h,011h,007h,012h,076h,0e2h,02eh,0eeh,0eeh,009h,0cdh,0ddh,0ddh	; 6889  ..q....v........
	defb 008h,0cch,0cch,001h,0cbh,011h,011h,001h,01bh,0cdh,0ddh,0ddh,00dh,0cch,0cch,002h	; 6899  ................
	defb 0cbh,0b1h,011h,01ah,0abh,0bbh,0cch,0cch,001h,0cbh,0bbh,0bbh,001h,01bh,0bbh,0bbh	; 68a9  ................
	defb 001h,01eh,0eeh,0eeh,003h,022h,0e6h,072h,011h,011h,00ch,071h,011h,011h,002h,071h	; 68b9  .....".r...q...q
	defb 011h,011h,002h,072h,022h,022h,002h,021h,012h,011h,021h,021h,001h,011h,011h,001h	; 68c9  ...r"".!..!!....
	defb 012h,012h,001h,011h,021h,012h,022h,022h,002h,021h,071h,011h,011h,002h,071h,011h	; 68d9  ....!."".!q...q.
	defb 011h,002h,071h,011h,011h,007h,012h,076h,0e2h,02eh,0eeh,0eeh,009h,0cdh,0ddh,0ddh	; 68e9  ..q....v........
	defb 008h,0cch,0cch,001h,0cbh,0a1h,011h,0bch,0ddh,0ddh,00eh,0cch,0cch,002h,0cbh,0a1h	; 68f9  ................
	defb 011h,011h,001h,01ah,0abh,0bbh,0bbh,002h,0aah,0aah,001h,0a1h,0aah,0aah,001h,0a3h	; 6909  ................
	defb 033h,0eeh,0eeh,002h,022h,0e6h,072h,011h,011h,00ch,071h,011h,011h,002h,071h,011h	; 6919  3...".r...q...q.
	defb 011h,002h,071h,011h,011h,002h,071h,012h,022h,022h,007h,021h,011h,071h,011h,011h	; 6929  ..q...q."".!.q..
	defb 002h,071h,011h,011h,002h,071h,011h,011h,002h,071h,011h,011h,007h,012h,076h,0e2h	; 6939  .q...q...q....v.
	defb 02eh,0eeh,0eeh,005h,033h,033h,002h,03ch,0ddh,0ddh,008h,0dch,0cch,0cch,001h,0cbh	; 6949  ....33.<........
	defb 0a1h,011h,0bdh,0ddh,0ddh,00dh,0dch,0cch,0cch,002h,0cbh,011h,011h,00bh,033h,033h	; 6959  ..............33
	defb 003h,0eeh,0eeh,001h,022h,0e6h,072h,011h,011h,00ch,077h,077h,00ch,072h,011h,011h	; 6969  ....".r...ww.r..
	defb 007h,027h,077h,077h,00ch,071h,011h,011h,007h,012h,076h,0e2h,02eh,0eeh,0eeh,004h	; 6979  .'ww.q....v.....
	defb 033h,033h,003h,03ch,0ddh,0ddh,008h,0dch,0cch,0cch,001h,0cbh,0a1h,01bh,0ddh,0ddh	; 6989  33.<............
	defb 00eh,0dch,0cch,0cch,002h,0cbh,011h,011h,006h,033h,033h,008h,0eeh,0eeh,001h,022h	; 6999  .........33...."
	defb 0e6h,072h,011h,011h,00ch,071h,011h,011h,002h,071h,011h,011h,002h,071h,011h,011h	; 69a9  .r...q...q...q..
	defb 002h,071h,012h,022h,022h,007h,021h,011h,071h,011h,011h,002h,071h,011h,011h,002h	; 69b9  .q."".!.q...q...
	defb 071h,011h,011h,002h,071h,011h,011h,007h,012h,076h,0e2h,02eh,0eeh,0eeh,004h,033h	; 69c9  q...q....v.....3
	defb 033h,003h,03ch,0ddh,0ddh,008h,0cch,0cch,002h,0bbh,0a1h,01bh,0ddh,0ddh,00eh,0dch	; 69d9  3.<.............
	defb 0cch,0cch,002h,0cbh,011h,011h,004h,013h,033h,033h,009h,03eh,0eeh,022h,0e6h,072h	; 69e9  ........33.>.".r
	defb 011h,011h,00ch,071h,011h,011h,002h,071h,011h,011h,002h,071h,011h,011h,002h,071h	; 69f9  ...q...q...q...q
	defb 012h,011h,011h,007h,021h,011h,071h,011h,011h,002h,071h,011h,011h,002h,071h,011h	; 6a09  ....!.q...q...q.
	defb 011h,002h,071h,011h,011h,007h,012h,076h,0e2h,02eh,0eeh,0eeh,003h,0e3h,033h,033h	; 6a19  ..q....v......33
	defb 003h,0cdh,0ddh,0ddh,008h,0cch,0cch,002h,0bah,011h,0bdh,0ddh,0ddh,00eh,0cch,0cch	; 6a29  ................
	defb 003h,0bah,011h,011h,003h,033h,033h,00bh,03eh,0eeh,022h,0e6h,072h,011h,011h,00ch	; 6a39  .....33.>.".r...
	defb 071h,011h,011h,002h,071h,011h,011h,002h,071h,011h,011h,002h,071h,012h,011h,011h	; 6a49  q...q...q...q...
	defb 007h,021h,011h,071h,011h,011h,002h,071h,011h,011h,002h,071h,011h,011h,002h,071h	; 6a59  .!.q...q...q...q
	defb 011h,011h,007h,012h,076h,0e2h,02eh,0eeh,0eeh,003h,0e3h,033h,033h,003h,0cdh,0ddh	; 6a69  ....v......33...
	defb 0ddh,007h,0dch,0cch,0cch,002h,0bah,01bh,0ddh,0ddh,00fh,0cch,0cch,003h,0b1h,011h	; 6a79  ................
	defb 011h,002h,033h,033h,00ch,03eh,0eeh,022h,0e6h,072h,011h,011h,00ch,071h,011h,011h	; 6a89  ..33.>.".r...q..
	defb 002h,071h,011h,011h,002h,071h,011h,011h,002h,071h,012h,022h,022h,007h,021h,011h	; 6a99  .q...q...q."".!.
	defb 071h,011h,011h,002h,071h,011h,011h,002h,071h,011h,011h,002h,071h,011h,011h,007h	; 6aa9  q...q...q...q...
	defb 012h,076h,0e2h,02eh,0eeh,0eeh,003h,0e3h,033h,033h,003h,0cdh,0ddh,0ddh,007h,0dch	; 6ab9  .v......33......
	defb 0cch,0cch,001h,0cbh,0a1h,0bdh,0ddh,0ddh,00fh,0cch,0cch,002h,0cbh,0b1h,011h,011h	; 6ac9  ................
	defb 002h,033h,033h,00ch,03eh,0eeh,022h,0e6h,072h,011h,011h,00ch,071h,011h,011h,002h	; 6ad9  .33.>.".r...q...
	defb 071h,011h,011h,002h,071h,011h,011h,002h,071h,011h,011h,002h,071h,011h,011h,002h	; 6ae9  q...q...q...q...
	defb 071h,011h,011h,002h,071h,011h,011h,002h,071h,011h,011h,002h,071h,011h,011h,002h	; 6af9  q...q...q...q...
	defb 071h,011h,011h,007h,012h,076h,0e2h,02eh,0eeh,0eeh,003h,0e3h,033h,033h,002h,03ch	; 6b09  q....v......33.<
	defb 0ddh,0ddh,008h,0cch,0cch,002h,0cbh,0a1h,0bdh,0ddh,0ddh,00eh,0dch,0cch,0cch,002h	; 6b19  ................
	defb 0cbh,0a1h,011h,011h,001h,013h,033h,033h,00ch,03eh,0eeh,022h,0e6h,072h,011h,011h	; 6b29  ......33.>.".r..
	defb 00ch,071h,011h,011h,002h,071h,011h,011h,002h,071h,011h,011h,002h,071h,011h,011h	; 6b39  .q...q...q...q..
	defb 002h,071h,011h,011h,002h,071h,011h,011h,002h,071h,011h,011h,002h,071h,011h,011h	; 6b49  .q...q...q...q..
	defb 002h,071h,011h,011h,002h,071h,011h,011h,007h,012h,076h,0e2h,02eh,0eeh,0eeh,003h	; 6b59  .q...q....v.....
	defb 0e3h,033h,033h,002h,03ch,0ddh,0ddh,008h,0cch,0cch,002h,0bah,01bh,0ddh,0ddh,00fh	; 6b69  .33.<...........
	defb 0dch,0cch,0cch,002h,0cbh,011h,011h,002h,013h,033h,033h,00ch,03eh,0eeh,022h,0e6h	; 6b79  .........33.>.".
	defb 072h,011h,011h,00ch,071h,011h,011h,002h,071h,011h,011h,002h,071h,011h,011h,002h	; 6b89  r...q...q...q...
	defb 071h,011h,011h,002h,071h,011h,011h,002h,071h,011h,011h,002h,071h,011h,011h,002h	; 6b99  q...q...q...q...
	defb 071h,011h,011h,002h,071h,011h,011h,002h,071h,011h,011h,007h,012h,076h,0e2h,02eh	; 6ba9  q...q...q....v..
	defb 0eeh,0eeh,003h,0e3h,033h,033h,002h,03ch,0ddh,0ddh,007h,0dch,0cch,0cch,002h,0bah	; 6bb9  ....33.<........
	defb 01bh,0ddh,0ddh,00fh,0cch,0cch,003h,0bah,011h,011h,002h,013h,033h,033h,00ch,03eh	; 6bc9  ............33.>
	defb 0eeh,022h,0e6h,072h,011h,011h,00ch,077h,077h,023h,071h,011h,011h,007h,012h,076h	; 6bd9  .".r...ww#q....v
	defb 0e2h,02eh,0eeh,0eeh,003h,0e3h,033h,033h,002h,0cdh,0ddh,0ddh,007h,0dch,0cch,0cch	; 6be9  ......33........
	defb 001h,0cbh,0a1h,0bdh,0ddh,0ddh,00fh,0cch,0cch,003h,0b1h,011h,011h,002h,013h,033h	; 6bf9  ...............3
	defb 033h,00ch,03eh,0eeh,022h,0e6h,072h,011h,011h,039h,012h,076h,0e2h,02eh,0eeh,0eeh	; 6c09  3.>.".r..9.v....
	defb 003h,0e3h,033h,033h,002h,0cdh,0ddh,0ddh,007h,0cch,0cch,002h,0cbh,0a1h,0bdh,0ddh	; 6c19  ..33............
	defb 0ddh,00eh,0dch,0cch,0cch,002h,0cbh,0a1h,011h,011h,003h,033h,033h,00ch,03eh,0eeh	; 6c29  ...........33.>.
	defb 022h,0e6h,072h,011h,011h,039h,012h,076h,0e2h,02eh,0eeh,0eeh,003h,0e3h,033h,033h	; 6c39  ".r..9.v......33
	defb 002h,0cdh,0ddh,0ddh,007h,0cch,0cch,002h,0bah,01bh,0ddh,0ddh,00fh,0dch,0cch,0cch	; 6c49  ................
	defb 002h,0cbh,011h,011h,004h,033h,033h,00ch,03eh,0eeh,022h,0e6h,072h,022h,022h,03ah	; 6c59  .....33.>.".r"":
	defb 076h,0e2h,02eh,0eeh,0eeh,003h,0e3h,033h,033h,001h,03ch,0ddh,0ddh,007h,0dch,0cch	; 6c69  v......33.<.....
	defb 0cch,002h,0bah,01dh,0ddh,0ddh,00fh,0cch,0cch,003h,0bah,011h,011h,004h,033h,033h	; 6c79  ..............33
	defb 00ch,03eh,0eeh,022h,0e6h,077h,077h,03bh,076h,0e2h,02eh,0eeh,0eeh,003h,0e3h,033h	; 6c89  .>.".ww.v......3
	defb 033h,001h,03ch,0ddh,0ddh,007h,0dch,0cch,0cch,001h,0cbh,0a1h,0bdh,0ddh,0ddh,00fh	; 6c99  3.<.............
	defb 0cch,0cch,003h,0b1h,011h,011h,004h,033h,033h,00ch,03eh,0eeh,022h,0e6h,066h,066h	; 6ca9  .......33.>.".ff
	defb 03ch,0e2h,02eh,0eeh,0eeh,003h,0e3h,033h,033h,001h,03ch,0ddh,0ddh,007h,0cch,0cch	; 6cb9  <......33.<.....
	defb 002h,0cbh,0a1h,0ddh,0ddh,00fh,0dch,0cch,0cch,002h,0cbh,0a1h,011h,011h,004h,013h	; 6cc9  ................
	defb 033h,033h,00bh,03eh,0eeh,022h,0eeh,0eeh,03dh,0e2h,02eh,0eeh,0eeh,003h,0e3h,033h	; 6cd9  33.>."..=......3
	defb 033h,001h,0cdh,0ddh,0ddh,007h,0cch,0cch,002h,0bah,01bh,0ddh,0ddh,00fh,0dch,0cch	; 6ce9  3...............
	defb 0cch,002h,0cbh,011h,011h,005h,013h,033h,033h,00bh,03eh,0eeh,022h,022h,03fh,02eh	; 6cf9  .......33.>.""?.
	defb 0eeh,0eeh,003h,0e3h,033h,033h,001h,0cdh,0ddh,0ddh,006h,0dch,0cch,0cch,002h,0bah	; 6d09  ....33..........
	defb 01dh,0ddh,0ddh,00fh,0cch,0cch,003h,0cah,011h,011h,005h,013h,033h,033h,00bh,03eh	; 6d19  ............33.>
	defb 0eeh,022h,022h,03fh,02eh,0eeh,0eeh,003h,0e3h,033h,033h,001h,0cdh,0ddh,0ddh,006h	; 6d29  .""?.....33.....
	defb 0dch,0cch,0cch,001h,0cbh,0a1h,0bdh,0ddh,0ddh,00fh,0cch,0cch,003h,0c1h,011h,011h	; 6d39  ................
	defb 005h,013h,033h,033h,00bh,0bbh,001h,099h,099h,001h,09ch,0cch,099h,0cch,0cch,002h	; 6d49  ..33............
	defb 0c8h,09ch,0c9h,0c9h,001h,099h,0cch,099h,09ch,0c9h,099h,099h,001h,0bbh,0bbh,001h	; 6d59  ................
	defb 0bah,0aah,01ah,0bbh,0bbh,003h,0a4h,044h,034h,044h,044h,003h,045h,054h,044h,054h	; 6d69  .......D4DD.ETDT
	defb 055h,044h,055h,055h,002h,045h,055h,044h,055h,055h,009h,054h,045h,045h,001h,054h	; 6d79  UDUU.EUDUU.TEE.T
	defb 055h,044h,044h,00ah,034h,034h,001h,033h,033h,006h,032h,022h,022h,006h,023h,033h	; 6d89  UDD.44.33.2"".#3
	defb 033h,001h,023h,033h,033h,001h,032h,022h,032h,034h,033h,034h,044h,0eeh,0edh,0ddh	; 6d99  3.#33.2"2434D...
	defb 0ddh,012h,0e4h,0aah,0abh,0bbh,099h,099h,001h,09ch,0cch,099h,0cch,099h,09ch,0c8h	; 6da9  ................
	defb 09ch,0c9h,0cch,0c9h,0cch,099h,09ch,0c9h,099h,099h,001h,0bbh,0bbh,001h,0bah,0aah	; 6db9  ................
	defb 01ah,0bbh,0bbh,002h,0bah,0a4h,044h,034h,044h,044h,004h,054h,044h,054h,055h,044h	; 6dc9  ......D4DD.TDTUD
	defb 054h,055h,055h,001h,045h,055h,044h,055h,055h,006h,054h,055h,055h,001h,054h,045h	; 6dd9  TUU.EUDUU.TUU.TE
	defb 045h,001h,054h,055h,044h,044h,00ah,034h,034h,001h,033h,033h,005h,023h,032h,022h	; 6de9  E.TUDD.44.33.#2"
	defb 022h,006h,023h,023h,001h,033h,023h,033h,033h,001h,022h,022h,001h,032h,034h,033h	; 6df9  ".##.3#33."".243
	defb 034h,04eh,0eeh,0eeh,002h,0deh,0edh,0deh,0ddh,0ddh,00eh,0deh,0aah,0abh,0bbh,099h	; 6e09  4N..............
	defb 099h,001h,09ch,0cch,099h,0cch,099h,09ch,0c8h,09ch,0c9h,09ch,0c9h,09ch,0cch,0cch	; 6e19  ................
	defb 001h,099h,099h,002h,0bbh,0bbh,001h,0bah,0aah,01ah,0abh,0bbh,0bbh,001h,0aah,044h	; 6e29  ...............D
	defb 044h,001h,034h,044h,044h,002h,034h,044h,054h,044h,054h,055h,044h,055h,055h,001h	; 6e39  D.4DD.4DTDTUDUU.
	defb 054h,045h,055h,044h,055h,055h,002h,045h,055h,055h,002h,054h,055h,055h,001h,054h	; 6e49  TEUDUU.EUU.TUU.T
	defb 044h,045h,054h,045h,044h,044h,00ah,034h,034h,001h,033h,033h,005h,023h,032h,022h	; 6e59  DETEDD.44.33.#2"
	defb 022h,006h,023h,023h,001h,032h,023h,033h,023h,022h,022h,001h,032h,033h,033h,001h	; 6e69  ".##.2#3#"".233.
	defb 034h,04ch,0cch,0cch,00fh,0ddh,0ddh,004h,0deh,0aah,0abh,0bbh,0bbh,001h,099h,099h	; 6e79  4L..............
	defb 006h,098h,099h,099h,007h,09bh,0bbh,0bbh,002h,0bah,0aah,01ah,0abh,0bbh,0bah,0aah	; 6e89  ................
	defb 044h,044h,001h,034h,044h,044h,002h,034h,044h,044h,002h,054h,055h,044h,055h,055h	; 6e99  DD.4DD.4DD.TUDUU
	defb 001h,054h,045h,055h,044h,055h,055h,006h,054h,055h,055h,001h,054h,044h,045h,054h	; 6ea9  .TEUDUU.TUU.TDET
	defb 045h,044h,044h,00ah,034h,034h,001h,033h,033h,005h,023h,032h,022h,022h,006h,023h	; 6eb9  EDD.44.33.#2"".#
	defb 023h,001h,032h,023h,033h,023h,022h,022h,002h,033h,033h,002h,0cbh,0a9h,081h,0eeh	; 6ec9  #.2#3#"".33.....
	defb 0eeh,002h,0ddh,0cch,0aah,099h,088h,088h,001h,0eeh,0eeh,004h,0cdh,0ddh,0ddh,004h	; 6ed9  ................
	defb 0aah,0abh,0bbh,0bbh,008h,0bah,0bbh,0bbh,00bh,0bah,0aah,01ah,0abh,0bah,0abh,0a4h	; 6ee9  ................
	defb 044h,044h,001h,034h,044h,034h,044h,034h,044h,044h,003h,055h,044h,045h,055h,054h	; 6ef9  DD.4D4D4DD.UDEUT
	defb 045h,055h,044h,055h,055h,006h,054h,045h,055h,054h,044h,044h,001h,054h,044h,044h	; 6f09  EUDUU.TEUTDD.TDD
	defb 00bh,034h,034h,001h,033h,033h,005h,023h,022h,022h,008h,023h,032h,023h,023h,002h	; 6f19  .44.33.#"".#2##.
	defb 022h,022h,002h,033h,033h,002h,0cbh,0a9h,081h,0eeh,0eeh,002h,0ddh,0bbh,0aah,099h	; 6f29  "".33...........
	defb 011h,011h,001h,0eeh,0eeh,003h,0c9h,0bch,0ddh,0ddh,004h,0cah,0abh,0bbh,0bbh,008h	; 6f39  ................
	defb 0abh,0bbh,0bbh,00bh,0bah,0aah,01ah,0aah,0bbh,0bah,0a4h,044h,044h,001h,034h,044h	; 6f49  ...........DD.4D
	defb 034h,044h,034h,044h,044h,003h,055h,044h,045h,055h,054h,044h,055h,044h,055h,055h	; 6f59  4D4DD.UDEUTDUDUU
	defb 001h,054h,055h,055h,002h,054h,054h,001h,045h,054h,054h,001h,044h,044h,001h,054h	; 6f69  .TUU.TT.ETT.DD.T
	defb 044h,044h,00bh,034h,033h,033h,006h,023h,022h,022h,008h,023h,032h,023h,023h,002h	; 6f79  DD.433.#"".#2##.
	defb 022h,022h,002h,033h,033h,001h,03ch,0bah,098h,01eh,0eeh,0eeh,001h,0edh,0dbh,0bah	; 6f89  "".33.<.........
	defb 0a9h,091h,011h,01eh,0eeh,0eeh,003h,099h,0bch,0ddh,0ddh,004h,0cah,0abh,0bbh,0bbh	; 6f99  ................
	defb 008h,0abh,0bbh,0bbh,00ah,0bah,0aah,0a1h,01ah,0aah,0aah,002h,0a4h,044h,044h,001h	; 6fa9  .............DD.
	defb 034h,044h,034h,044h,034h,044h,044h,003h,045h,044h,045h,055h,054h,044h,054h,044h	; 6fb9  4D4D4DD.EDEUTDTD
	defb 055h,055h,001h,054h,055h,055h,002h,054h,054h,001h,045h,054h,054h,001h,044h,044h	; 6fc9  UU.TUU.TT.ETT.DD
	defb 00eh,033h,033h,006h,032h,023h,022h,022h,009h,032h,023h,023h,001h,022h,022h,003h	; 6fd9  .33.2#"".2##."".
	defb 033h,033h,001h,03ch,0bah,098h,01eh,0eeh,0eeh,001h,0edh,0dbh,0bah,0a9h,091h,011h	; 6fe9  33.<............
	defb 01eh,0eeh,0eeh,003h,0ebh,0bch,0ddh,0ddh,004h,0cah,0abh,0bbh,0bbh,004h,0bah,0abh	; 6ff9  ................
	defb 0bbh,0bbh,001h,0abh,0bbh,0bbh,00ah,0bah,0aah,0a1h,01ah,0aah,0aah,002h,044h,044h	; 7009  ..............DD
	defb 002h,034h,044h,034h,044h,034h,043h,044h,044h,004h,045h,055h,054h,044h,054h,044h	; 7019  .4D4D4CDD.EUTDTD
	defb 055h,055h,001h,054h,055h,055h,002h,054h,054h,001h,045h,054h,044h,044h,00ah,043h	; 7029  UU.TUU.TT.ETDD.C
	defb 044h,044h,001h,034h,043h,033h,033h,006h,032h,023h,022h,022h,009h,032h,023h,023h	; 7039  DD.4C33.2#"".2##
	defb 001h,022h,022h,003h,033h,033h,001h,0cbh,0a9h,081h,0eeh,0eeh,002h,0ddh,0bbh,0aah	; 7049  ."".33..........
	defb 099h,011h,011h,001h,0eeh,0eeh,004h,0cbh,0bch,0ddh,0ddh,004h,0cah,0aah,0bbh,0bah	; 7059  ................
	defb 0abh,0bbh,0bbh,001h,0bah,0abh,0bbh,0bbh,001h,0abh,0bbh,0bbh,009h,0bah,0aah,0aah	; 7069  ................
	defb 001h,0a1h,01ch,0ddh,0dch,0cch,044h,044h,001h,043h,034h,044h,034h,044h,034h,043h	; 7079  ......DD.C4D4D4C
	defb 044h,044h,006h,054h,044h,054h,044h,045h,045h,001h,054h,055h,045h,054h,054h,002h	; 7089  DD.TDTDEE.TUETT.
	defb 045h,044h,044h,00bh,043h,044h,044h,001h,034h,043h,033h,033h,006h,032h,022h,022h	; 7099  EDD.CDD.4C33.2""
	defb 00ch,023h,022h,022h,003h,033h,033h,001h,0cbh,0a9h,081h,0eeh,0eeh,002h,0ddh,0bbh	; 70a9  .#"".33.........
	defb 0aah,099h,011h,011h,001h,0eeh,0eeh,004h,0bbh,0a9h,0cdh,0ddh,0ddh,003h,0cch,0aah	; 70b9  ................
	defb 0bbh,0bbh,001h,0abh,0bbh,0bbh,002h,0abh,0bbh,0bbh,001h,0abh,0bbh,0bbh,002h,0abh	; 70c9  ................
	defb 0bbh,0bbh,004h,0bah,0aah,0aah,002h,011h,01dh,0ddh,0ddh,001h,0dch,044h,034h,043h	; 70d9  .............D4C
	defb 034h,044h,034h,044h,034h,043h,044h,044h,006h,054h,044h,054h,044h,045h,045h,001h	; 70e9  4D4D4CDD.TDTDEE.
	defb 054h,045h,045h,001h,054h,054h,002h,045h,044h,044h,00bh,043h,044h,034h,034h,001h	; 70f9  TEE.TT.EDD.CD44.
	defb 033h,033h,007h,022h,022h,002h,024h,044h,044h,004h,042h,022h,022h,003h,023h,022h	; 7109  33."".$DD.B"".#"
	defb 022h,003h,033h,03ch,0bah,098h,01eh,0eeh,0eeh,001h,0edh,0dbh,0bah,0a9h,091h,011h	; 7119  ".3<............
	defb 01eh,0eeh,0eeh,003h,0ech,0bbh,0a9h,0cdh,0ddh,0ddh,003h,0cch,0aah,0abh,0bbh,0bah	; 7129  ................
	defb 0bbh,0bbh,002h,0aah,0bbh,0bbh,001h,0abh,0bbh,0bbh,001h,0bah,0bbh,0bbh,003h,0bah	; 7139  ................
	defb 0aah,0abh,0bbh,0bbh,002h,0bah,0adh,0ddh,0ddh,001h,0dch,044h,034h,043h,034h,044h	; 7149  ...........D4C4D
	defb 034h,034h,002h,033h,044h,044h,008h,054h,044h,045h,045h,001h,054h,045h,045h,001h	; 7159  44.3DD.TDEE.TEE.
	defb 054h,054h,002h,045h,044h,044h,005h,034h,044h,044h,004h,043h,034h,034h,001h,033h	; 7169  TT.EDD.4DD.C44.3
	defb 033h,005h,034h,044h,044h,005h,043h,033h,033h,004h,044h,044h,005h,042h,022h,022h	; 7179  3.4DD.C33.DD.B""
	defb 001h,033h,03ch,0bah,098h,01eh,0eeh,0eeh,001h,0edh,0dbh,0bah,0a9h,091h,011h,01eh	; 7189  .3<.............
	defb 0eeh,0eeh,003h,0ebh,0bah,098h,0cdh,0ddh,0ddh,002h,0dch,0cch,0aah,0aah,017h,0a9h	; 7199  ................
	defb 09dh,0dch,0ddh,0dch,044h,033h,043h,034h,034h,004h,033h,044h,044h,008h,054h,044h	; 71a9  ....D3C44.3DD.TD
	defb 045h,045h,001h,054h,044h,045h,054h,054h,002h,044h,044h,006h,034h,044h,044h,004h	; 71b9  EE.TDETT.DD.4DD.
	defb 033h,033h,003h,044h,044h,007h,033h,033h,00fh,034h,044h,044h,002h,0cbh,0a9h,081h	; 71c9  33.DD.33.4DD....
	defb 0eeh,0eeh,002h,0ddh,0bbh,0aah,099h,011h,011h,001h,0eeh,0eeh,004h,0cbh,0bah,098h	; 71d9  ................
	defb 0cdh,0ddh,0ddh,002h,0dch,0cch,0aah,0aah,017h,0a9h,09dh,0dch,0ddh,0dch,034h,033h	; 71e9  ..............43
	defb 043h,034h,034h,001h,033h,034h,034h,001h,033h,034h,044h,044h,007h,054h,044h,045h	; 71f9  C44.344.34DD.TDE
	defb 044h,054h,044h,044h,001h,054h,044h,044h,005h,043h,044h,044h,001h,034h,043h,044h	; 7209  DTDD.TDD.CDD.4CD
	defb 033h,035h,055h,055h,001h,044h,044h,004h,033h,033h,00eh,044h,044h,002h,043h,033h	; 7219  35UU.DD.33.DD.C3
	defb 033h,005h,044h,0cbh,0a9h,081h,0eeh,0eeh,002h,0ddh,0bbh,0aah,099h,011h,011h,001h	; 7229  3.D.............
	defb 0eeh,0eeh,004h,0bbh,0a9h,088h,0cdh,0ddh,0ddh,002h,0dch,0cch,0bbh,0bbh,002h,0aah	; 7239  ................
	defb 0aah,00eh,0abh,0bbh,0bbh,004h,0bah,0adh,0dch,0ddh,0dch,034h,033h,043h,034h,034h	; 7249  ...........43C44
	defb 001h,033h,034h,034h,001h,033h,034h,044h,044h,007h,054h,044h,044h,002h,054h,044h	; 7259  .344.34DD.TDD.TD
	defb 044h,008h,043h,045h,054h,044h,044h,003h,045h,055h,055h,003h,044h,044h,001h,033h	; 7269  D.CETDD.EUU.DD.3
	defb 044h,044h,00dh,043h,033h,033h,003h,034h,044h,044h,001h,033h,033h,002h,03ch,0bah	; 7279  DD.C33.4DD.33.<.
	defb 098h,01eh,0eeh,0eeh,001h,0edh,0dbh,0bah,0a9h,091h,011h,01eh,0eeh,0eeh,003h,0ech	; 7289  ................
	defb 0bbh,0a9h,088h,0cdh,0ddh,0ddh,002h,0dch,0cch,0cah,0aah,0aah,001h,0bbh,0bbh,00eh	; 7299  ................
	defb 0bah,0aah,0aah,003h,099h,099h,001h,09dh,0cdh,0ddh,0c4h,034h,033h,043h,034h,034h	; 72a9  ...........43C44
	defb 001h,033h,034h,034h,001h,033h,034h,044h,044h,002h,043h,044h,044h,007h,054h,044h	; 72b9  .344.34DD.CDD.TD
	defb 044h,004h,055h,055h,00ah,054h,044h,044h,004h,055h,055h,006h,044h,044h,006h,024h	; 72c9  D.UU.TDD.UU.DD.$
	defb 033h,033h,008h,034h,044h,044h,001h,04ch,0bah,098h,01eh,0eeh,0eeh,001h,0edh,0dbh	; 72d9  33.4DD.L........
	defb 0bah,0a9h,091h,011h,01eh,0eeh,0eeh,003h,0ebh,0bah,098h,088h,0cdh,0ddh,0ddh,002h	; 72e9  ................
	defb 0dch,0cch,0cah,0aah,0aah,008h,0abh,0aah,0bah,0aah,0aah,00ah,0a9h,09ch,0ddh,0ddh	; 72f9  ................
	defb 001h,0c4h,034h,033h,043h,034h,033h,033h,002h,034h,033h,034h,034h,001h,044h,044h	; 7309  ..43C433.4344.DD
	defb 001h,043h,044h,044h,00ah,055h,055h,011h,044h,044h,00eh,033h,024h,043h,033h,044h	; 7319  .CDD.UU.DD.3$C3D
	defb 044h,002h,033h,033h,006h,0cbh,0a9h,081h,0eeh,0eeh,002h,0ddh,0bbh,0aah,099h,011h	; 7329  D.33............
	defb 011h,001h,0eeh,0eeh,004h,0cbh,0bah,098h,088h,0bdh,0ddh,0ddh,002h,0dch,0cch,0cah	; 7339  ................
	defb 0aah,0aah,008h,0abh,0aah,0bah,0aah,0aah,00bh,09dh,0ddh,0ddh,001h,0c4h,034h,033h	; 7349  ..............43
	defb 033h,005h,034h,033h,034h,034h,001h,044h,044h,001h,043h,044h,034h,044h,044h,002h	; 7359  3.4344.DD.CD4DD.
	defb 043h,044h,044h,003h,034h,055h,055h,007h,054h,044h,044h,008h,055h,055h,006h,044h	; 7369  CDD.4UU.TDD.UU.D
	defb 044h,009h,043h,033h,034h,044h,044h,005h,043h,033h,033h,001h,0cbh,0a9h,081h,0eeh	; 7379  D.C34DD.C33.....
	defb 0eeh,002h,0ddh,0bbh,0aah,099h,011h,011h,001h,0eeh,0eeh,004h,0bbh,0a9h,088h,08bh	; 7389  ................
	defb 0cdh,0ddh,0ddh,002h,0dch,0cch,0bah,0aah,0aah,009h,0bah,0bah,001h,0aah,0aah,00bh	; 7399  ................
	defb 09dh,0ddh,0cch,044h,034h,033h,033h,009h,044h,044h,001h,043h,044h,034h,043h,044h	; 73a9  ...D433.DD.CD4CD
	defb 044h,001h,043h,044h,034h,044h,044h,001h,034h,055h,055h,01dh,044h,024h,044h,044h	; 73b9  D.CD4DD.4UU.D$DD
	defb 004h,043h,033h,033h,005h,044h,044h,002h,0bbh,0bbh,013h,0bch,0cdh,0ddh,0ddh,002h	; 73c9  .C33.DD.........
	defb 0dch,0cch,0b9h,0aah,0aah,009h,0bah,0bah,001h,0aah,0aah,00bh,09dh,0cch,044h,043h	; 73d9  ..............DC
	defb 034h,033h,033h,009h,043h,044h,043h,044h,034h,043h,043h,001h,044h,043h,044h,034h	; 73e9  433.CDCD4CC.DCD4
	defb 044h,044h,001h,034h,055h,055h,016h,054h,044h,044h,00ah,043h,033h,033h,003h,034h	; 73f9  DD.4UU.TDD.C33.4
	defb 044h,044h,001h,043h,033h,033h,001h,03eh,0dch,0cch,0cch,009h,0cdh,0ddh,0ddh,003h	; 7409  DD.C33.>........
	defb 0cch,0cch,004h,0ddh,0ddh,003h,0dch,0cch,0b9h,0aah,0aah,009h,01bh,0aah,0aah,00ch	; 7419  ................
	defb 094h,044h,044h,001h,033h,033h,00bh,043h,044h,043h,034h,034h,001h,033h,043h,044h	; 7429  .DD.33.CDC44.3CD
	defb 043h,034h,034h,001h,044h,034h,034h,001h,055h,055h,01bh,053h,033h,033h,005h,034h	; 7439  C44.D44.UU.S33.4
	defb 044h,044h,009h,04dh,0ddh,0ddh,001h,0dch,0cch,0cch,001h,0cdh,0ddh,0ddh,001h,0cch	; 7449  DD.M............
	defb 0cdh,0ddh,0ddh,006h,0dch,0cch,0cch,001h,0ddh,0ddh,004h,0dch,0cch,0b9h,0aah,0aah	; 7459  ................
	defb 009h,019h,0aah,0aah,00ch,099h,055h,055h,004h,053h,033h,033h,008h,034h,033h,033h	; 7469  ......UU.S33.433
	defb 003h,043h,034h,033h,034h,034h,002h,033h,033h,001h,055h,055h,01ch,054h,044h,044h	; 7479  .C4344.33.UU.TDD
	defb 003h,033h,033h,002h,035h,055h,055h,007h,05dh,0ddh,0ddh,001h,0dch,0cch,0cch,001h	; 7489  .33.5UU.].......
	defb 0ddh,0ddh,002h,0cch,0ddh,0ddh,00fh,0dch,0cch,0b9h,0aah,0aah,008h,0a9h,019h,09ah	; 7499  ................
	defb 0aah,0aah,00ah,0a9h,099h,055h,055h,00ah,053h,033h,033h,00bh,034h,034h,001h,033h	; 74a9  .....UU.S33.44.3
	defb 033h,001h,055h,055h,02dh,05dh,0ddh,0ddh,001h,0dch,0cch,0cch,001h,0ddh,0ddh,002h	; 74b9  3.UU-]..........
	defb 0cch,0ddh,0ddh,00fh,0dch,0cch,0b9h,09ah,0aah,0aah,007h,099h,019h,099h,099h,001h	; 74c9  ................
	defb 0aah,0aah,008h,0a9h,099h,099h,001h,095h,055h,055h,010h,033h,033h,009h,055h,055h	; 74d9  ........UU.33.UU
	defb 02dh,0edh,0ddh,0ddh,001h,0dch,0cch,0cch,001h,0ddh,0ddh,002h,0cch,0ddh,0ddh,00fh	; 74e9  -...............
	defb 0dch,0cch,0b9h,09ah,0aah,0aah,006h,099h,099h,001h,011h,099h,091h,011h,011h,00ch	; 74f9  ................
	defb 015h,055h,055h,016h,033h,033h,002h,055h,055h,014h,052h,055h,055h,017h,0ddh,0ddh	; 7509  .UU.33.UU.RUU...
	defb 002h,0cch,0cch,001h,0cdh,0ddh,0ddh,001h,0dch,0cdh,0ddh,0ddh,00fh,0dch,0cch,0b1h	; 7519  ................
	defb 011h,011h,01ah,015h,055h,055h,020h,025h,055h,055h,00ch,025h,055h,055h,016h,0ddh	; 7529  ....UU %UU.%UU..
	defb 0ddh,002h,0cch,0cch,001h,0cdh,0ddh,0ddh,001h,0dch,0cdh,0ddh,0ddh,00fh,0cch,0cch	; 7539  ................
	defb 001h,0b1h,011h,011h,01bh,015h,055h,055h,045h,0ddh,0ddh,002h,0cch,0cch,001h,0cdh	; 7549  ......UUE.......
	defb 0ddh,0ddh,001h,0dch,0cdh,0ddh,0ddh,00fh,0cch,0cch,001h,0b1h,011h,011h,01ch,055h	; 7559  ...............U
	defb 055h,044h,05dh,0ddh,0ddh,002h,0cch,0cch,001h,0cdh,0ddh,0ddh,001h,0dch,0cdh,0ddh	; 7569  UD].............
	defb 0ddh,00fh,0cch,0cbh,0b1h,011h,011h,01ch,055h,055h,044h,05dh,0ddh,0ddh,001h,0dch	; 7579  ........UUD]....
	defb 0cch,0cch,001h,0ddh,0ddh,002h,0cch,0ddh,0ddh,00fh,0dch,0cch,0cbh,0b1h,011h,011h	; 7589  ................
	defb 01ch,015h,055h,055h,043h,05dh,0ddh,0ddh,001h,0dch,0cch,0cch,001h,0ddh,0ddh,002h	; 7599  ..UUC]..........
	defb 0cch,0ddh,0ddh,00eh,0dch,0cch,0cch,001h,0cbh,0b1h,011h,011h,01ch,013h,033h,033h	; 75a9  ..............33
	defb 001h,035h,055h,055h,040h,05ch,0ddh,0ddh,001h,0cch,0cch,002h,0ddh,0ddh,002h,0cch	; 75b9  .5UU@\..........
	defb 0ddh,0ddh,00ch,0dch,0cch,0cch,003h,0cbh,0b1h,011h,011h,01ch,013h,033h,033h,004h	; 75c9  .............33.
	defb 055h,055h,03eh,05ch,0cch,0cch,008h,0cdh,0ddh,0ddh,008h,0dch,0cch,0cch,005h,0bbh	; 75d9  UU>\............
	defb 0bbh,001h,0b1h,011h,011h,01ch,013h,033h,033h,005h,055h,055h,03dh,053h,0cch,0cch	; 75e9  .......33.UU=S..
	defb 00bh,0ddh,0ddh,006h,0bbh,0bbh,008h,031h,011h,011h,009h,033h,011h,011h,011h,033h	; 75f9  .......1...3...3
	defb 033h,006h,055h,055h,03eh,033h,033h,03dh,035h,055h,055h,038h,052h,055h,055h,007h	; 7609  3.UU>33=5UU8RUU.
	defb 053h,033h,033h,01ah,035h,055h,055h,011h,053h,033h,033h,00ah,035h,055h,055h,049h	; 7619  S33.5UU.S33.5UUI
	defb 053h,033h,033h,00bh,055h,055h,0e5h,025h,055h,055h,000h,000h,000h,0e5h,052h,055h	; 7629  S33.UU.%UU....RU
	defb 055h,07eh,052h,055h,055h,000h,06fh,055h,054h,044h,044h,003h,055h,055h,002h,051h	; 7639  U~RUU.oUTDD.UU.Q
	defb 0eeh,0eeh,01dh,022h,033h,033h,007h,032h,022h,01eh,0eeh,011h,011h,001h,022h,022h	; 7649  ..."33.2".....""
	defb 001h,033h,033h,001h,022h,033h,033h,003h,032h,022h,0eeh,0eeh,005h,077h,07eh,0eeh	; 7659  .33."33.2"...w~.
	defb 0ffh,0ffh,001h,000h,000h,006h,0ffh,0ffh,001h,01eh,0eeh,0eeh,003h,01fh,0f1h,0ffh	; 7669  ................
	defb 0f0h,000h,000h,002h,00fh,0ffh,0ffh,001h,01eh,0eeh,0eeh,002h,0e7h,077h,0eeh,0eeh	; 7679  .............w..
	defb 003h,055h,044h,044h,007h,055h,055h,002h,01eh,0eeh,0eeh,001h,0e1h,015h,055h,054h	; 7689  .UDD.UU.......UT
	defb 044h,044h,002h,055h,055h,003h,051h,0eeh,0eeh,01dh,022h,033h,033h,007h,032h,022h	; 7699  DD.UU.Q..."33.2"
	defb 01eh,0eeh,0e1h,012h,022h,022h,003h,033h,033h,004h,032h,022h,0eeh,0eeh,005h,0e7h	; 76a9  ...."".33.2"....
	defb 07eh,0eeh,0ffh,0ffh,001h,000h,000h,005h,00fh,0ffh,0ffh,001h,01eh,0eeh,0eeh,003h	; 76b9  ~...............
	defb 01fh,011h,0ffh,0f0h,000h,000h,002h,0ffh,0ffh,002h,01eh,0eeh,0eeh,002h,0e7h,07eh	; 76c9  ...............~
	defb 0eeh,0eeh,003h,054h,044h,044h,004h,055h,054h,044h,055h,055h,001h,051h,07eh,0eeh	; 76d9  ...TDD.UTDUU.Q~.
	defb 0eeh,001h,0e1h,055h,055h,001h,054h,044h,044h,001h,045h,055h,055h,003h,051h,0eeh	; 76e9  ...UU.TDD.EUU.Q.
	defb 0eeh,01dh,022h,033h,033h,007h,032h,022h,01eh,0eeh,0e1h,011h,022h,022h,002h,033h	; 76f9  .."33.2"...."".3
	defb 033h,005h,032h,022h,0eeh,0eeh,004h,0e7h,0e7h,001h,0eeh,0eeh,001h,0ffh,0f0h,000h	; 7709  3.2"............
	defb 000h,005h,00fh,0ffh,0ffh,001h,01eh,0eeh,0eeh,003h,011h,01fh,0ffh,0f0h,000h,000h	; 7719  ................
	defb 002h,0ffh,0ffh,002h,01eh,0eeh,0eeh,003h,0e7h,0eeh,0eeh,003h,054h,044h,044h,005h	; 7729  ............TDD.
	defb 055h,055h,003h,051h,0eeh,0eeh,002h,0e1h,055h,055h,001h,054h,044h,044h,002h,055h	; 7739  UU.Q....UU.TDD.U
	defb 055h,003h,051h,0eeh,0eeh,01dh,022h,033h,033h,007h,032h,022h,01eh,0eeh,0e1h,011h	; 7749  U.Q..."33.2"....
	defb 022h,022h,001h,023h,033h,033h,002h,032h,022h,022h,003h,02eh,0eeh,0eeh,003h,0e7h	; 7759  "".#33.2""......
	defb 077h,07eh,0eeh,0ffh,0f0h,000h,000h,004h,00fh,0ffh,0ffh,002h,01eh,0eeh,0eeh,003h	; 7769  w~..............
	defb 011h,0ffh,0ffh,001h,0f0h,000h,000h,002h,0ffh,0ffh,002h,01eh,0eeh,0eeh,002h,0e7h	; 7779  ................
	defb 077h,0e7h,0eeh,0eeh,001h,0e1h,054h,044h,044h,005h,045h,055h,055h,002h,017h,07eh	; 7789  w.....TDD.EUU..~
	defb 0eeh,0eeh,001h,0e1h,055h,055h,001h,054h,044h,044h,002h,045h,055h,055h,002h,051h	; 7799  ....UU.TDD.EUU.Q
	defb 01eh,0eeh,0eeh,01bh,0e2h,033h,033h,008h,022h,022h,001h,01eh,0eeh,0e1h,011h,022h	; 77a9  .....33.""....."
	defb 022h,001h,023h,033h,033h,004h,032h,022h,022h,001h,02eh,0eeh,0eeh,004h,077h,0eeh	; 77b9  ".#33.2"".....w.
	defb 0efh,0ffh,0f0h,000h,000h,004h,0ffh,0ffh,002h,0f1h,0eeh,0eeh,004h,011h,0ffh,0ffh	; 77c9  ................
	defb 001h,0f0h,000h,000h,002h,0ffh,0ffh,002h,01eh,0eeh,0eeh,003h,077h,077h,001h,0eeh	; 77d9  ............ww..
	defb 0eeh,001h,0e1h,054h,044h,044h,006h,055h,055h,001h,051h,077h,0eeh,0eeh,002h,0e1h	; 77e9  ...TDD.UU.Qw....
	defb 055h,055h,001h,054h,044h,044h,003h,055h,055h,001h,051h,011h,01eh,0eeh,0eeh,01bh	; 77f9  UU.TDD.UU.Q.....
	defb 0e2h,033h,033h,008h,022h,022h,001h,01eh,0eeh,0eeh,001h,011h,022h,022h,001h,023h	; 7809  .33.""......"".#
	defb 033h,033h,006h,022h,02eh,0eeh,0eeh,003h,07eh,07eh,001h,0eeh,0efh,0ffh,0f0h,000h	; 7819  33."....~~......
	defb 000h,003h,00fh,0ffh,0ffh,002h,0f1h,0eeh,0eeh,004h,011h,0ffh,0ffh,001h,000h,000h	; 7829  ................
	defb 003h,0ffh,0ffh,001h,0f1h,01eh,0eeh,0eeh,003h,0e7h,07eh,0eeh,0eeh,001h,0e1h,054h	; 7839  ..........~....T
	defb 044h,044h,005h,045h,055h,055h,001h,051h,07eh,0eeh,0eeh,002h,0e1h,055h,055h,003h	; 7849  DD.EUU.Q~....UU.
	defb 044h,044h,002h,055h,055h,002h,051h,01eh,0eeh,0eeh,01bh,023h,033h,033h,008h,022h	; 7859  DD.UU.Q....#33."
	defb 022h,001h,01eh,0eeh,0eeh,001h,011h,012h,022h,022h,001h,033h,033h,006h,022h,022h	; 7869  "......."".33.""
	defb 001h,0eeh,0eeh,003h,077h,0e7h,0eeh,0efh,0ffh,0f0h,000h,000h,004h,0ffh,0ffh,002h	; 7879  ....w...........
	defb 01eh,0eeh,0eeh,004h,011h,0ffh,0ffh,001h,000h,000h,003h,0ffh,0ffh,001h,0f1h,01eh	; 7889  ................
	defb 0eeh,0eeh,004h,07eh,07eh,001h,0eeh,0e1h,054h,044h,044h,005h,055h,055h,002h,017h	; 7899  ...~~...TDD.UU..
	defb 0e7h,0eeh,0eeh,002h,0e1h,055h,055h,002h,054h,044h,044h,002h,045h,055h,055h,001h	; 78a9  .....UU.TDD.EUU.
	defb 051h,01eh,0eeh,0eeh,01bh,023h,033h,033h,008h,022h,021h,01eh,0eeh,0eeh,001h,0e1h	; 78b9  Q....#33."!.....
	defb 012h,022h,022h,001h,033h,033h,006h,032h,022h,0eeh,0eeh,002h,07eh,077h,07eh,0eeh	; 78c9  ."".33.2"...~w~.
	defb 0eeh,001h,0ffh,0f0h,000h,000h,004h,0ffh,0ffh,002h,01eh,0eeh,0eeh,004h,011h,0ffh	; 78d9  ................
	defb 0ffh,001h,0f0h,000h,000h,002h,0ffh,0ffh,001h,0f1h,01eh,0eeh,0eeh,004h,0e7h,077h	; 78e9  ...............w
	defb 0eeh,0e1h,055h,044h,044h,004h,055h,055h,003h,017h,07eh,0eeh,0eeh,003h,015h,055h	; 78f9  ..UDD.UU..~....U
	defb 055h,001h,044h,044h,004h,055h,055h,002h,01eh,0eeh,0eeh,01bh,023h,033h,033h,008h	; 7909  U.DD.UU.....#33.
	defb 022h,021h,01eh,0eeh,0eeh,001h,0e1h,012h,022h,022h,001h,033h,033h,006h,032h,022h	; 7919  "!......"".33.2"
	defb 0eeh,0e7h,0eeh,077h,0eeh,0eeh,003h,01fh,0f0h,000h,000h,003h,00fh,0ffh,0ffh,001h	; 7929  ...w............
	defb 0f1h,01eh,0eeh,0eeh,004h,011h,01fh,0ffh,0ffh,001h,000h,000h,001h,00fh,0ffh,0ffh	; 7939  ................
	defb 001h,011h,01eh,0eeh,0eeh,004h,077h,07eh,07eh,001h,071h,055h,044h,044h,003h,045h	; 7949  ......w~~.qUDD.E
	defb 055h,055h,002h,051h,0eeh,0eeh,005h,015h,055h,055h,001h,044h,044h,004h,055h,055h	; 7959  UU.Q....UU.DD.UU
	defb 002h,01eh,0eeh,0eeh,01bh,023h,033h,033h,007h,032h,022h,011h,0eeh,0eeh,002h,0e1h	; 7969  .....#33.2".....
	defb 012h,022h,022h,001h,033h,033h,007h,022h,07eh,077h,0e7h,077h,07eh,0eeh,0eeh,002h	; 7979  ."".33."~w.w~...
	defb 01fh,000h,000h,004h,0ffh,0ffh,002h,011h,0eeh,0eeh,005h,0e1h,01fh,0ffh,0ffh,001h	; 7989  ................
	defb 0f0h,000h,0ffh,0ffh,002h,011h,0eeh,0eeh,006h,0e7h,07eh,0e1h,055h,054h,044h,044h	; 7999  ..........~.UTDD
	defb 002h,055h,055h,003h,051h,07eh,0eeh,0eeh,004h,015h,055h,055h,001h,044h,044h,003h	; 79a9  .UU.Q~....UU.DD.
	defb 045h,055h,055h,002h,01eh,0eeh,0eeh,01bh,023h,033h,033h,007h,032h,022h,011h,0eeh	; 79b9  EUU.....#33.2"..
	defb 0eeh,002h,0e1h,012h,022h,022h,001h,023h,033h,033h,006h,022h,07eh,077h,07eh,0eeh	; 79c9  ...."".#33."~w~.
	defb 0eeh,004h,01fh,0f0h,000h,000h,002h,00fh,0ffh,0ffh,001h,011h,011h,001h,0eeh,0eeh	; 79d9  ................
	defb 005h,0e1h,011h,0ffh,0ffh,005h,0f1h,011h,0eeh,0eeh,005h,0e7h,077h,077h,001h,071h	; 79e9  ............ww.q
	defb 055h,054h,044h,045h,055h,055h,003h	; 79f9

; ======================================================================
; CODIGO 0x7a00..0x7dd3  (979 bytes)
; ======================================================================


resultado_e6:		; La tabla de la carrera: puestos y puntos; y luego la del Mundial, con los once mejores de cada uno
	ld a,(0d029h)		;7a00   ; 0xD029 cuantos han llegado
	cp 008h		;7a03
	jr z,resultado_pinta_e6		;7a05   ; resultado_pinta_e6: Los ocho nombres
	call fila_sprites_e6_7C37		;7a07   ; fila_sprites_e6_7C37
	ld hl,0c848h		;7a0a   ; 0xC848 J1: 0, ha llegado
	call fila_sprites_e6_7C45		;7a0d   ; fila_sprites_e6_7C45
	call fila_sprites_e6_7C6B		;7a10   ; fila_sprites_e6_7C6B
	ld a,(0d029h)		;7a13   ; 0xD029 cuantos han llegado
	call fila_sprites_e6_7CB0		;7a16   ; fila_sprites_e6_7CB0
	ld a,(0c851h)		;7a19   ; 0xC851 J1: fuera de carrera
	dec a			;7a1c
	jr nz,resultado_j2_e6		;7a1d   ; resultado_j2_e6: Solo el segundo
	ld a,(0c800h)		;7a1f   ; 0xC800 J1: piloto, 0 a 23
	call al_final_e6		;7a22   ; al_final_e6: Pone al piloto A el ultimo
	ld a,(0c951h)		;7a25   ; 0xC951 J2: fuera de carrera
	dec a			;7a28
	jr z,resultado_dos_e6		;7a29   ; resultado_dos_e6: Los dos fuera de carrera
	ld a,(0c70bh)		;7a2b   ; 0xC70B modo: 0 TESTING, 1 GP, 2 GP(VS), 3 demostracion
	dec a			;7a2e
	jr nz,resultado_pinta_e6		;7a2f   ; resultado_pinta_e6: Los ocho nombres
	call sortea_e6		;7a31   ; sortea_e6: Con nadie en la meta, el orden sale al azar
	jr resultado_pinta_e6		;7a34   ; resultado_pinta_e6: Los ocho nombres
resultado_dos_e6:		; Los dos fuera de carrera: detras, el que menos habia corrido
	ld a,(0c900h)		;7a36   ; 0xC900 J2: piloto, 0 a 23
	call al_final_e6		;7a39   ; al_final_e6: Pone al piloto A el ultimo
	ld hl,(0c82ah)		;7a3c   ; 0xC82A J1: posicion (bajo)
	ld bc,(0c92ah)		;7a3f   ; 0xC92A J2: posicion (bajo)
	or a			;7a43   ; sin acarreo
	sbc hl,bc		;7a44
	jr nc,resultado_pinta_e6		;7a46   ; resultado_pinta_e6: Los ocho nombres
	ex de,hl			;7a48   ; cambia DE y HL
	dec hl			;7a49
	ld c,(hl)			;7a4a
	ld (hl),a			;7a4b
	inc hl			;7a4c
	ld (hl),c			;7a4d
	call sortea_e6		;7a4e   ; sortea_e6: Con nadie en la meta, el orden sale al azar
	jr resultado_pinta_e6		;7a51   ; resultado_pinta_e6: Los ocho nombres
resultado_j2_e6:		; Solo el segundo
	ld a,(0c951h)		;7a53   ; 0xC951 J2: fuera de carrera
	dec a			;7a56
	jr nz,resultado_pinta_e6		;7a57   ; resultado_pinta_e6: Los ocho nombres
	ld a,(0c900h)		;7a59   ; 0xC900 J2: piloto, 0 a 23
	call al_final_e6		;7a5c   ; al_final_e6: Pone al piloto A el ultimo
resultado_pinta_e6:		; Los ocho nombres
	ld de,02018h		;7a5f
	ld b,02fh		;7a62
	call tabla_e6		;7a64   ; tabla_e6: Prepara el sitio y escribe los ocho
	ld bc,00840h		;7a67
	ld hl,01890h		;7a6a
	ld b,010h		;7a6d
	ld de,0c878h		;7a6f
	ld hl,07dd3h		;7a72
resultado_puntos_e6:		; Los puntos: 9, 6, 4, 3, 2 y 1
	push bc			;7a75
	ld a,(hl)			;7a76
	inc hl			;7a77
	or 030h		;7a78   ; a cifra
	push hl			;7a7a
	call nombre6_e6_7CFD		;7a7b   ; nombre6_e6_7CFD
	pop hl			;7a7e
	ld a,070h		;7a7f
	add a,e			;7a81   ; DE + A
	ld e,a			;7a82
	jr nc,resultado_puntos2_e6		;7a83   ; resultado_puntos2_e6: El siguiente
	inc d			;7a85
resultado_puntos2_e6:		; El siguiente
	pop bc			;7a86
	djnz resultado_puntos_e6		;7a87   ; resultado_puntos_e6: Los puntos
	call espera_boton2_e6		;7a89   ; espera_boton2_e6: Espera un boton
	call fila_sprites_e6_7C37		;7a8c   ; fila_sprites_e6_7C37
	ld de,0d069h		;7a8f   ; 0xD069 lista para ordenar: piloto y valor
	ld b,008h		;7a92   ; ocho
	ld c,0ffh		;7a94
	ld hl,0c800h		;7a96   ; 0xC800 J1: piloto, 0 a 23
mundial_e6:		; Suma a cada uno sus puntos, y ordena
	ld a,(hl)			;7a99
	ld (de),a			;7a9a
	inc e			;7a9b
	exx			;7a9c   ; cambia de registros
	call puesto_e6		;7a9d   ; puesto_e6: En que puesto del Mundial va el piloto A
	exx			;7aa0   ; cambia de registros
	push de			;7aa1
	ld de,07dd3h		;7aa2
	add a,e			;7aa5
	ld e,a			;7aa6
	ld a,(de)			;7aa7
	ld l,06fh		;7aa8
	ld (hl),a			;7aaa
	push bc			;7aab
	ld b,00ch		;7aac   ; doce
	ld l,064h		;7aae
	call ordena_e6		;7ab0   ; ordena_e6: Ordena B bytes de mayor a menor
	xor a			;7ab3
	ld b,00bh		;7ab4
	ld l,064h		;7ab6
mundial_suma_e6:		; Solo cuentan los once mejores
	add a,(hl)			;7ab8
	inc hl			;7ab9
	djnz mundial_suma_e6		;7aba   ; mundial_suma_e6: Solo cuentan los once mejores
	pop bc			;7abc
	pop de			;7abd
	ld l,014h		;7abe
	ld (hl),a			;7ac0
	ldi		;7ac1
	inc e			;7ac3
	ld l,000h		;7ac4
	inc h			;7ac6
	djnz mundial_e6		;7ac7   ; mundial_e6: Suma a cada uno sus puntos, y ordena
	ld b,008h		;7ac9   ; ocho
	call fila_sprites_e6_7C6B		;7acb   ; fila_sprites_e6_7C6B
	ld de,02018h		;7ace
	ld b,02fh		;7ad1
	call hueco_e6		;7ad3   ; hueco_e6: La rejilla de sprites donde se escriben las letras
	call mundial_pinta_e6		;7ad6   ; mundial_pinta_e6: La tabla del Mundial
	ld a,(0d002h)		;7ad9   ; 0xD002 carrera, 0 a 15
	add a,a			;7adc   ; x2
	ld hl,07ddbh		;7add
	add a,l			;7ae0   ; HL + A
	ld l,a			;7ae1
	jr nc,empuje_e6		;7ae2   ; empuje_e6: Que rivales correran mas en la siguiente
	inc h			;7ae4
empuje_e6:		; Que rivales correran mas en la siguiente
	ld c,(hl)			;7ae5
	inc hl			;7ae6
	ld b,(hl)			;7ae7
	ld h,0c9h		;7ae8
	ld a,(0c70bh)		;7aea   ; 0xC70B modo: 0 TESTING, 1 GP, 2 GP(VS), 3 demostracion
	dec a			;7aed
	jr z,empuje2_e6		;7aee   ; empuje2_e6: Uno
	inc h			;7af0
empuje2_e6:		; Uno: 5 km/h mas de maxima, para siempre
	ld l,000h		;7af1
	ld a,(hl)			;7af3
	push bc			;7af4
	add a,c			;7af5
	ld c,a			;7af6
	jr nc,empuje3_e6		;7af7   ; empuje3_e6: Lo mira en la lista
	inc b			;7af9
empuje3_e6:		; Lo mira en la lista
	ld a,(bc)			;7afa
	pop bc			;7afb
	ld l,00ah		;7afc
	ld e,(hl)			;7afe
	inc l			;7aff
	ld d,(hl)			;7b00
	add a,e			;7b01
	daa			;7b02   ; en BCD
	jr nc,empuje4_e6		;7b03   ; empuje4_e6: Lo guarda
	inc d			;7b05
empuje4_e6:		; Lo guarda
	ld (hl),d			;7b06
	dec l			;7b07
	ld (hl),a			;7b08
	inc h			;7b09   ; la ficha siguiente
	ld a,0d0h		;7b0a   ; hasta la octava
	cp h			;7b0c
	jr nz,empuje2_e6		;7b0d   ; empuje2_e6: Uno
	call espera_larga_e6		;7b0f   ; espera_larga_e6: Una pausa
	call espera_boton2_e6		;7b12   ; espera_boton2_e6: Espera un boton
	ret			;7b15
al_final_e6:		; Pone al piloto A el ultimo
	ld b,007h		;7b16   ; siete
	ld hl,0d05ah		;7b18   ; 0xD05A la clasificacion: ocho pilotos
al_final2_e6:		; Lo busca
	cp (hl)			;7b1b
	inc hl			;7b1c
	jr z,al_final3_e6		;7b1d   ; al_final3_e6: Corre a los demas
	djnz al_final2_e6		;7b1f   ; al_final2_e6: Lo busca
	ld d,h			;7b21
	ld e,l			;7b22
	ret			;7b23
al_final3_e6:		; Corre a los demas
	ld d,h			;7b24
	ld e,l			;7b25
	dec de			;7b26
	ld c,b			;7b27
	ld b,000h		;7b28
	ldir		;7b2a   ; copia
	ld (de),a			;7b2c
	ret			;7b2d
mundial_pinta_e6:		; La tabla del Mundial
	ld hl,0c808h		;7b2e   ; 0xC808 J1: velocidad (BCD, alto)
	xor a			;7b31
	ld de,0d069h		;7b32   ; 0xD069 lista para ordenar: piloto y valor
mundial_pinta2_e6:		; Un nombre
	push af			;7b35
	ld a,(de)			;7b36
	inc e			;7b37
	push de			;7b38
	ld c,a			;7b39
	push hl			;7b3a
	ex de,hl			;7b3b   ; cambia DE y HL
	call nombre_e6		;7b3c   ; nombre_e6: El nombre del piloto C
	pop hl			;7b3f
	ld bc,00080h		;7b40
	add hl,bc			;7b43
	pop de			;7b44
	inc e			;7b45
	inc e			;7b46
	pop af			;7b47
	inc a			;7b48
	cp 010h		;7b49
	jr nz,mundial_pinta2_e6		;7b4b   ; mundial_pinta2_e6: Un nombre
	ld b,008h		;7b4d   ; ocho
	ld de,0c868h		;7b4f
	ld hl,0d06ah		;7b52   ; 0xD06A lista para ordenar: valor
mundial_pinta3_e6:		; Sus puntos
	push bc			;7b55
	ld a,(hl)			;7b56
	inc hl			;7b57
	inc hl			;7b58
	inc hl			;7b59
	exx			;7b5a   ; cambia de registros
	call dos_cifras_e6		;7b5b   ; dos_cifras_e6: En decimal
	push af			;7b5e
	ld a,l			;7b5f
	exx			;7b60   ; cambia de registros
	push hl			;7b61
	call nombre6_e6_7CFD		;7b62   ; nombre6_e6_7CFD
	pop hl			;7b65
	pop af			;7b66
	push hl			;7b67
	call nombre6_e6_7CFD		;7b68   ; nombre6_e6_7CFD
	ld a,060h		;7b6b
	add a,e			;7b6d   ; DE + A
	ld e,a			;7b6e
	jr nc,mundial_pinta4_e6		;7b6f   ; mundial_pinta4_e6: El siguiente
	inc d			;7b71
mundial_pinta4_e6:		; El siguiente
	pop hl			;7b72
	pop bc			;7b73
	djnz mundial_pinta3_e6		;7b74   ; mundial_pinta3_e6: Sus puntos
	call 0d466h		;7b76   ; b48 sprites_si_c: Enciende los sprites
	ret			;7b79
dos_cifras_e6:		; En decimal
	ld b,00ah		;7b7a
	call divide_e6		;7b7c   ; divide_e6: A entre B
	ld a,d			;7b7f
	or 030h		;7b80   ; a cifra
	cp 030h		;7b82   ; ¿un cero?
	jr nz,dos_cifras2_e6		;7b84   ; dos_cifras2_e6: Las dos letras
	ld a,020h		;7b86
dos_cifras2_e6:		; Las dos letras
	ld l,a			;7b88
	ld a,c			;7b89
	or 030h		;7b8a   ; a cifra
	ret			;7b8c
divide_e6:		; A entre B
	ld d,000h		;7b8d
divide2_e6:		; Resta
	ld c,a			;7b8f
	sub b			;7b90
	ret c			;7b91
	inc d			;7b92
	jr divide2_e6		;7b93   ; divide2_e6: Resta
ordena_e6:		; Ordena B bytes de mayor a menor
	push bc			;7b95
	ld d,(hl)			;7b96
	ld a,d			;7b97
	ld c,l			;7b98
	push hl			;7b99
	inc hl			;7b9a
	dec b			;7b9b
ordena2_e6:		; Busca el mayor
	cp (hl)			;7b9c
	jr nc,ordena3_e6		;7b9d   ; ordena3_e6: El siguiente
	ld c,l			;7b9f
	ld a,(hl)			;7ba0
ordena3_e6:		; El siguiente
	inc hl			;7ba1
	djnz ordena2_e6		;7ba2   ; ordena2_e6: Busca el mayor
	ld l,c			;7ba4
	ld (hl),d			;7ba5
	pop hl			;7ba6
	ld (hl),a			;7ba7
	inc hl			;7ba8
	pop bc			;7ba9
	djnz ordena_e6		;7baa   ; ordena_e6: Ordena B bytes de mayor a menor
	ret			;7bac
tabla_e6:		; Prepara el sitio y escribe los ocho
	call hueco_e6		;7bad   ; hueco_e6: La rejilla de sprites donde se escriben las letras
	xor a			;7bb0
	call 0a00fh		;7bb1   ; b03 s_motor_no: Calla un motor
	ld a,001h		;7bb4
	call 0a00fh		;7bb6   ; b03 s_motor_no: Calla un motor
	ld hl,0c808h		;7bb9   ; 0xC808 J1: velocidad (BCD, alto)
	xor a			;7bbc
tabla2_e6:		; Uno
	push af			;7bbd
	call piloto_en_e6		;7bbe   ; piloto_en_e6: Quien va en el puesto A
	push hl			;7bc1
	ex de,hl			;7bc2   ; cambia DE y HL
	call nombre_e6		;7bc3   ; nombre_e6: El nombre del piloto C
	pop hl			;7bc6
	ld bc,00080h		;7bc7
	add hl,bc			;7bca
	pop af			;7bcb
	inc a			;7bcc
	cp 010h		;7bcd
	jr nz,tabla2_e6		;7bcf   ; tabla2_e6: Uno
	call 0d466h		;7bd1   ; b48 sprites_si_c: Enciende los sprites
	ret			;7bd4
papel_borra_e6:		; Colores de los sprites, y sus dibujos en blanco
	ld hl,0a400h		;7bd5
	call 0d279h		;7bd8   ; b48 vram_oculta: Escritura en la pagina que no se ve
	ld a,b			;7bdb
	ld bc,00200h		;7bdc
	call 0d4dch		;7bdf   ; b48 llena_bc: BC veces A
	ld hl,0c800h		;7be2   ; 0xC800 J1: piloto, 0 a 23
	call 0d294h		;7be5   ; b48 vram_baja: Escritura en los 64 KB de abajo
	ld bc,00800h		;7be8
	xor a			;7beb
	call 0d4dch		;7bec   ; b48 llena_bc: BC veces A
	ret			;7bef
hueco_e6:		; La rejilla de sprites donde se escriben las letras: DE, el sitio
	call papel_borra_e6		;7bf0   ; papel_borra_e6: Colores de los sprites, y sus dibujos en blanco
	ld hl,0a600h		;7bf3
	ld c,000h		;7bf6
	call 0d279h		;7bf8   ; b48 vram_oculta: Escritura en la pagina que no se ve
	ex de,hl			;7bfb   ; cambia DE y HL
hueco_e6_7BFC:
	push hl			;7bfc
	ld b,003h		;7bfd
	call fila_sprites_e6		;7bff   ; fila_sprites_e6: B sprites seguidos, de 16 en 16 puntos
	ld a,010h		;7c02
	add a,l			;7c04
	ld l,a			;7c05
	ld b,001h		;7c06
	call fila_sprites_e6		;7c08   ; fila_sprites_e6: B sprites seguidos, de 16 en 16 puntos
	pop hl			;7c0b
	ld a,07fh		;7c0c
	cp c			;7c0e
	jr c,hueco_e6_7C17		;7c0f   ; hueco_e6_7C17
	ld de,01000h		;7c11
	add hl,de			;7c14
	jr hueco_e6_7BFC		;7c15   ; hueco_e6_7BFC
hueco_e6_7C17:
	ld a,0d8h		;7c17
	out (098h),a		;7c19   ; a la VRAM
	call 0d44bh		;7c1b   ; b48 sprites_estampa: Los dibujos de los sprites en C800, para las letras de encima de la es
	call 0d155h		;7c1e   ; b48 cambia_pagina: La que se veia pasa a pintarse, y al reves
	ei			;7c21
	ret			;7c22
fila_sprites_e6:		; B sprites seguidos, de 16 en 16 puntos
	ld a,h			;7c23
	out (098h),a		;7c24   ; a la VRAM
	ld a,010h		;7c26
	add a,l			;7c28
	out (098h),a		;7c29   ; a la VRAM
	ld l,a			;7c2b
	ld a,c			;7c2c
	out (098h),a		;7c2d   ; a la VRAM
	add a,004h		;7c2f
	ld c,a			;7c31
	out (098h),a		;7c32   ; a la VRAM
	djnz fila_sprites_e6		;7c34   ; fila_sprites_e6: B sprites seguidos, de 16 en 16 puntos
	ret			;7c36
fila_sprites_e6_7C37:
	ld hl,0d069h		;7c37   ; 0xD069 lista para ordenar: piloto y valor
	xor a			;7c3a
	ld (hl),a			;7c3b
	ld e,l			;7c3c
	ld d,h			;7c3d
	ld bc,0001bh		;7c3e
	inc de			;7c41
	ldir		;7c42   ; copia
	ret			;7c44
fila_sprites_e6_7C45:
	ld de,0d069h		;7c45   ; 0xD069 lista para ordenar: piloto y valor
	ld bc,000ffh		;7c48
fila_sprites_e6_7C4B:
	ld a,(hl)			;7c4b
	or a			;7c4c
	jr nz,fila_sprites_e6_7C62		;7c4d   ; fila_sprites_e6_7C62
	ld a,l			;7c4f
	ld l,048h		;7c50
	ld (hl),a			;7c52
	ld l,026h		;7c53
	ld (hl),a			;7c55
	ld l,000h		;7c56
	ldi		;7c58
	ld l,02ah		;7c5a
	ldi		;7c5c
	ldi		;7c5e
	ld l,a			;7c60
	inc b			;7c61
fila_sprites_e6_7C62:
	inc h			;7c62   ; la ficha siguiente
	ld a,0d0h		;7c63   ; hasta la octava
	cp h			;7c65
	jr nz,fila_sprites_e6_7C4B		;7c66   ; fila_sprites_e6_7C4B
	ld a,b			;7c68
	or a			;7c69
	ret			;7c6a
fila_sprites_e6_7C6B:
	ld a,001h		;7c6b
	ld ix,0d069h		;7c6d   ; 0xD069 lista para ordenar: piloto y valor
	push bc			;7c71
	dec b			;7c72
	jr z,fila_sprites_e6_7CAB		;7c73   ; fila_sprites_e6_7CAB
fila_sprites_e6_7C75:
	exx			;7c75   ; cambia de registros
	ld l,(ix+001h)		;7c76   ; +0x01 valor (bajo)
	ld h,(ix+002h)		;7c79   ; +0x02 valor (alto)
	ld e,(ix+004h)		;7c7c   ; +0x04 el siguiente: valor (bajo)
	ld d,(ix+005h)		;7c7f   ; +0x05 el siguiente: valor (alto)
	ld c,l			;7c82
	ld b,h			;7c83
	inc a			;7c84
	or a			;7c85   ; sin acarreo
	sbc hl,de		;7c86
	jr nc,fila_sprites_e6_7CA3		;7c88   ; fila_sprites_e6_7CA3
	ld (ix+001h),e		;7c8a   ; +0x01 valor (bajo)
	ld (ix+002h),d		;7c8d   ; +0x02 valor (alto)
	ld (ix+004h),c		;7c90   ; +0x04 el siguiente: valor (bajo)
	ld (ix+005h),b		;7c93   ; +0x05 el siguiente: valor (alto)
	ld e,(ix+000h)		;7c96   ; +0x00 piloto
	ld d,(ix+003h)		;7c99   ; +0x03 el siguiente: piloto
	ld (ix+000h),d		;7c9c   ; +0x00 piloto
	ld (ix+003h),e		;7c9f   ; +0x03 el siguiente: piloto
	dec a			;7ca2
fila_sprites_e6_7CA3:
	ld de,00003h		;7ca3
	add ix,de		;7ca6
	exx			;7ca8   ; cambia de registros
	djnz fila_sprites_e6_7C75		;7ca9   ; fila_sprites_e6_7C75
fila_sprites_e6_7CAB:
	pop bc			;7cab
	cp b			;7cac
	jr c,fila_sprites_e6_7C6B		;7cad   ; fila_sprites_e6_7C6B
	ret			;7caf
fila_sprites_e6_7CB0:
	ld de,0d05ah		;7cb0   ; 0xD05A la clasificacion: ocho pilotos
	add a,e			;7cb3
	ld e,a			;7cb4
	ld hl,0d069h		;7cb5   ; 0xD069 lista para ordenar: piloto y valor
fila_sprites_e6_7CB8:
	ld a,(hl)			;7cb8
	ld (de),a			;7cb9
	inc de			;7cba
	ld a,003h		;7cbb
	add a,l			;7cbd
	ld l,a			;7cbe
	djnz fila_sprites_e6_7CB8		;7cbf   ; fila_sprites_e6_7CB8
	ret			;7cc1
nombre_e6:		; El nombre del piloto C
	ld a,(0c70bh)		;7cc2   ; 0xC70B modo: 0 TESTING, 1 GP, 2 GP(VS), 3 demostracion
	cp 002h		;7cc5
	jr nz,nombre2_e6		;7cc7   ; nombre2_e6: ¿El jugador 1?
	ld a,(0c900h)		;7cc9   ; 0xC900 J2: piloto, 0 a 23
	cp c			;7ccc
	jr nz,nombre2_e6		;7ccd   ; nombre2_e6: ¿El jugador 1?
	exx			;7ccf   ; cambia de registros
	ld hl,0c718h		;7cd0   ; 0xC718 J2: nombre
	jr nombre3_e6		;7cd3   ; nombre3_e6: Doce letras
nombre2_e6:		; ¿El jugador 1?
	ld a,(0c800h)		;7cd5   ; 0xC800 J1: piloto, 0 a 23
	cp c			;7cd8
	jr nz,nombre4_e6		;7cd9   ; nombre4_e6: De la lista
	exx			;7cdb   ; cambia de registros
	ld hl,0c70ch		;7cdc   ; 0xC70C J1: nombre, 12 letras
nombre3_e6:		; Doce letras
	ld b,00ch		;7cdf   ; doce
	jr nombre6_e6		;7ce1   ; nombre6_e6: Una
nombre4_e6:		; De la lista
	ld a,c			;7ce3
	exx			;7ce4   ; cambia de registros
	ld hl,(0c079h)		;7ce5   ; 0xC079 los pilotos
	ld b,a			;7ce8
	add a,a			;7ce9   ; x2
	add a,b			;7cea
	add a,a			;7ceb   ; x2
	add a,l			;7cec   ; HL + A
	ld l,a			;7ced
	jr nc,nombre5_e6		;7cee   ; nombre5_e6: Seis letras
	inc h			;7cf0
nombre5_e6:		; Seis letras
	ld b,006h		;7cf1
nombre6_e6:		; Una
	ld a,(hl)			;7cf3
	exx			;7cf4   ; cambia de registros
	call nombre6_e6_7CFD		;7cf5   ; nombre6_e6_7CFD
	exx			;7cf8   ; cambia de registros
	inc hl			;7cf9
	djnz nombre6_e6		;7cfa   ; nombre6_e6: Una
	ret			;7cfc
nombre6_e6_7CFD:
	cp 020h		;7cfd   ; ¿un espacio?
	ret c			;7cff
	ld c,a			;7d00
	call lee_letra_e6		;7d01   ; lee_letra_e6: Lee el dibujo de la letra de la VRAM
	ld a,c			;7d04
	cp 0deh		;7d05   ; dakuten
	jr z,di_dakuten_e6		;7d07   ; di_dakuten_e6: El dakuten, 24 bytes antes
	cp 0dfh		;7d09   ; circulito
	jr nz,di_normal_e6		;7d0b   ; di_normal_e6: La pinta y avanza 16 bytes
di_dakuten_e6:		; El dakuten, 24 bytes antes
	push de			;7d0d
	ld a,e			;7d0e
	sub 018h		;7d0f
	ld e,a			;7d11
	jr nc,di_dakuten2_e6		;7d12   ; di_dakuten2_e6: Lo pinta
	dec d			;7d14
di_dakuten2_e6:		; Lo pinta
	call pon_letra_e6		;7d15   ; pon_letra_e6: La escribe en el dibujo del sprite
	pop de			;7d18
	ret			;7d19
di_normal_e6:		; La pinta y avanza 16 bytes
	call pon_letra_e6		;7d1a   ; pon_letra_e6: La escribe en el dibujo del sprite
	ld a,010h		;7d1d
	add a,e			;7d1f   ; DE + A
	ld e,a			;7d20
	jr nc,di_normal_e6_7D24		;7d21   ; di_normal_e6_7D24
	inc d			;7d23
di_normal_e6_7D24:
	ret			;7d24
pon_letra_e6:		; La escribe en el dibujo del sprite
	ld h,d			;7d25
	ld l,e			;7d26
	or a			;7d27
	call 0d294h		;7d28   ; b48 vram_baja: Escritura en los 64 KB de abajo
	ld hl,0d052h		;7d2b   ; 0xD052 una letra, 8 bytes
	ld b,008h		;7d2e   ; ocho
pon_letra_e6_7D30:
	ld a,(hl)			;7d30
	inc hl			;7d31
	out (098h),a		;7d32   ; a la VRAM
	djnz pon_letra_e6_7D30		;7d34   ; pon_letra_e6_7D30
	ret			;7d36
lee_letra_e6:		; Lee el dibujo de la letra de la VRAM
	ld l,a			;7d37   ; HL = A
	ld h,000h		;7d38
	add hl,hl			;7d3a   ; x2
	add hl,hl			;7d3b   ; x4
	add hl,hl			;7d3c   ; x8
	ld b,008h		;7d3d   ; ocho
	call 0d2ach		;7d3f   ; b48 vram_lee_alta: Lectura de los 64 KB de arriba
	ld hl,0d052h		;7d42   ; 0xD052 una letra, 8 bytes
lee_letra_e6_7D45:
	in a,(098h)		;7d45   ; de la VRAM
	ld (hl),a			;7d47
	inc hl			;7d48
	djnz lee_letra_e6_7D45		;7d49   ; lee_letra_e6_7D45
	ret			;7d4b
puesto_e6:		; En que puesto del Mundial va el piloto A
	ld c,000h		;7d4c
	ld hl,0d05ah		;7d4e   ; 0xD05A la clasificacion: ocho pilotos
puesto2_e6:		; Lo busca
	cp (hl)			;7d51
	jr z,puesto2_e6_7D58		;7d52   ; puesto2_e6_7D58
	inc hl			;7d54
	inc c			;7d55
	jr puesto2_e6		;7d56   ; puesto2_e6: Lo busca
puesto2_e6_7D58:
	ld a,c			;7d58
	ret			;7d59
piloto_en_e6:		; Quien va en el puesto A
	ld de,0d05ah		;7d5a   ; 0xD05A la clasificacion: ocho pilotos
	add a,e			;7d5d
	ld e,a			;7d5e
	ld a,(de)			;7d5f
	ld c,a			;7d60
	ret			;7d61
espera_boton2_e6:		; Espera un boton
	call mira_boton_e6		;7d62   ; mira_boton_e6: Mando o teclado
	jr z,espera_boton2_e6		;7d65   ; espera_boton2_e6: Espera un boton
	ret			;7d67
mira_boton_e6:		; Mando o teclado
	call 0c027h		;7d68   ; b02 r_mando1: Jugador 1 por el mando 1
	ld b,a			;7d6b
	push bc			;7d6c
	call 0c021h		;7d6d   ; b02 r_teclas1: Jugador 1 por el teclado
	pop bc			;7d70
	or b			;7d71
	ret			;7d72
espera_larga_e6:		; Una pausa
	ei			;7d73
	push bc			;7d74
	ld b,010h		;7d75
espera_larga2_e6:		; Una vuelta
	call espera_larga2_e6_7D7E		;7d77   ; espera_larga2_e6_7D7E
	djnz espera_larga2_e6		;7d7a   ; espera_larga2_e6: Una vuelta
	pop bc			;7d7c
	ret			;7d7d
espera_larga2_e6_7D7E:
	push bc			;7d7e
	ld c,01ch		;7d7f
espera_vuelta2_e6:		; 256 veces
	ld b,000h		;7d81
espera_vuelta3_e6:		; Tiempo
	push hl			;7d83
	pop hl			;7d84
	djnz espera_vuelta3_e6		;7d85   ; espera_vuelta3_e6: Tiempo
	dec c			;7d87
	jr nz,espera_vuelta2_e6		;7d88   ; espera_vuelta2_e6: 256 veces
	pop bc			;7d8a
	ret			;7d8b
azar_b_e6:		; Azar por debajo de B
	push bc			;7d8c
	ld b,a			;7d8d
	ld a,(0d023h)		;7d8e   ; 0xD023 semilla del azar
	rrca			;7d91
	ld c,a			;7d92
	ld a,r		;7d93   ; azar
	dec a			;7d95
	xor c			;7d96
azar_b2_e6:		; Parte por dos
	cp b			;7d97
	jr c,azar_b2_e6_7D9D		;7d98   ; azar_b2_e6_7D9D
	rra			;7d9a   ; de bit en bit
	jr azar_b2_e6		;7d9b   ; azar_b2_e6: Parte por dos
azar_b2_e6_7D9D:
	ld (0d023h),a		;7d9d   ; 0xD023 semilla del azar
	pop bc			;7da0
	ret			;7da1
sortea_e6:		; Con nadie en la meta, el orden sale al azar
	ld a,(0d029h)		;7da2   ; 0xD029 cuantos han llegado
	or a			;7da5
	ret nz			;7da6
	call fila_sprites_e6_7C37		;7da7   ; fila_sprites_e6_7C37
	ld hl,0d05ah		;7daa   ; 0xD05A la clasificacion: ocho pilotos
	ld de,0d069h		;7dad   ; 0xD069 lista para ordenar: piloto y valor
	ld b,007h		;7db0   ; siete
	ld c,018h		;7db2
sortea2_e6:		; Uno: cuanto mas arriba iba, mas le toca
	ld a,(hl)			;7db4
	inc hl			;7db5
	ld (de),a			;7db6
	inc de			;7db7
	ld a,c			;7db8
	dec a			;7db9
	dec a			;7dba
	ld c,a			;7dbb
	call azar_b_e6		;7dbc   ; azar_b_e6: Azar por debajo de B
	ld (de),a			;7dbf
	inc de			;7dc0
	call azar_b_e6		;7dc1   ; azar_b_e6: Azar por debajo de B
	ld (de),a			;7dc4
	inc de			;7dc5
	djnz sortea2_e6		;7dc6   ; sortea2_e6: Uno
	ld b,007h		;7dc8   ; siete
	call fila_sprites_e6_7C6B		;7dca   ; fila_sprites_e6_7C6B
	ld a,000h		;7dcd
	call fila_sprites_e6_7CB0		;7dcf   ; fila_sprites_e6_7CB0
	ret			;7dd2

; ----------------------------------------------------------------------
; DATOS puntos_e6: Los puntos de cada puesto
;   0x7dd3..0x7ddb  (8 bytes)
DATA_puntos_e6:
	defb 009h,006h,004h,003h,002h,001h,000h,000h	; 7dd3  ........

; ----------------------------------------------------------------------
; DATOS p_empuje_e6: La lista de cada carrera
;   0x7ddb..0x7dfb  (32 bytes)
DATA_p_empuje_e6:
	defb 0fbh,07dh,0fbh,07dh,0fbh,07dh,0fbh,07dh,013h,07eh,0fbh,07dh,02bh,07eh,0fbh,07dh	; 7ddb  .}.}.}.}.~.}+~.}
	defb 043h,07eh,05bh,07eh,0fbh,07dh,073h,07eh,043h,07eh,0fbh,07dh,073h,07eh,0fbh,07dh	; 7deb  C~[~.}s~C~.}s~.}

; ----------------------------------------------------------------------
; DATOS empujes_e6: Por piloto, 0 o 5 km/h mas
;   0x7dfb..0x7e8b  (144 bytes)
DATA_empujes_e6:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7dfb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,005h,000h,000h,000h,000h,000h,000h	; 7e0b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,005h,005h,000h,000h,000h,000h,000h,000h	; 7e1b  ................
	defb 000h,000h,000h,005h,000h,000h,005h,000h,000h,000h,000h,000h,005h,005h,000h,000h	; 7e2b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,005h,000h,000h,000h,000h,000h,005h,000h	; 7e3b  ................
	defb 000h,000h,000h,000h,000h,000h,005h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e4b  ................
	defb 000h,000h,000h,000h,005h,005h,000h,005h,000h,000h,000h,000h,005h,005h,000h,005h	; 7e5b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,005h,000h,000h,000h,000h,000h	; 7e6b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,005h,005h,005h,000h	; 7e7b  ................

; ----------------------------------------------------------------------
; DATOS resto_e6b2: Lo que hubiera en el sector. Nadie lo lee
;   0x7e8b..0x8000  (373 bytes)
DATA_resto_e6b2:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e8b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e9b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7eab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ebb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ecb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7edb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7eeb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,042h,038h,008h,07dh,0b4h,028h,008h,0ebh,0d1h,018h,0edh	; 7efb  .....B8.}.(.....
	defb 059h,050h,0c1h,0d5h,0d1h,0c9h,0c8h,0c8h,088h,0c9h,048h,0cah,008h,0cbh,0c8h,0cbh	; 7f0b  YP........H.....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f1b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f2b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f3b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f4b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f5b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f6b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f7b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,01ch,000h,000h,003h,0c0h,0f0h,038h,01ch,00ch,00eh,006h	; 7f8b  ...........8....
	defb 006h,006h,006h,00ch,00ch,018h,030h,060h,080h,021h,0b0h,07fh,0d5h,04eh,023h,046h	; 7f9b  ......0`.!...N#F
	defb 023h,0ebh,0b7h,0edh,042h,038h,008h,07dh,0b4h,028h,008h,0ebh,0d1h,018h,0edh,059h	; 7fab  #...B8.}.(.....Y
	defb 050h,0c1h,0d5h,0d1h,0c9h,0c8h,0c8h,088h,0c9h,048h,0cah,008h,0cbh,0c8h,0cbh,0ffh	; 7fbb  P........H......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fcb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fdb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7feb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh	; 7ffb
