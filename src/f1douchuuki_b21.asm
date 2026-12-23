; ==========================================================================
; F1 Douchuuki - Namcot (1990) - MSX2 - disquete - 21: estampa 7, segunda mitad
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x06000


; ----------------------------------------------------------------------
; DATOS resto_e7b1: Lo que hubiera en el sector. Nadie lo lee
;   0x6000..0x7a00  (6656 bytes)
DATA_resto_e7b1:
	defb 00bh,0c0h,075h,003h,0e9h,0b3h,0fah,0e9h,0c2h,0fbh,080h,0beh,047h,0ffh,00ah,074h	; 6000  ..u.........G..t
	defb 003h,0e9h,0b8h,0fbh,0e8h,09ch,001h,0e9h,0b2h,0fbh,08dh,046h,0c8h,050h,09ah,097h	; 6010  ...........F.P..
	defb 000h,0dfh,04eh,044h,044h,08bh,046h,0f6h,08bh,0e5h,05dh,05fh,05eh,0c3h,056h,055h	; 6020  ..NDD.F...]_^.VU
	defb 08bh,0ech,04ch,04ch,0b8h,007h,000h,050h,09ah,055h,000h,0dfh,04eh,044h,044h,0a1h	; 6030  ..LL...P.U..NDD.
	defb 00ah,001h,005h,008h,000h,050h,0b8h,005h,000h,050h,09ah,04fh,000h,0dfh,04eh,083h	; 6040  .....P...P.O..N.
	defb 0c4h,004h,0b8h,046h,000h,050h,0e8h,09fh,087h,044h,044h,0a1h,00ah,001h,005h,007h	; 6050  ...F.P...DD.....
	defb 000h,050h,0b8h,005h,000h,050h,09ah,04fh,000h,0dfh,04eh,083h,0c4h,004h,0b8h,046h	; 6060  .P...P.O..N....F
	defb 000h,050h,0e8h,083h,087h,044h,044h,083h,07eh,008h,002h,075h,027h,0b8h,059h,025h	; 6070  .P...DD.~..u'.Y%
	defb 050h,0e8h,093h,035h,044h,044h,0ffh,036h,01eh,024h,0e8h,08ah,035h,044h,044h,0a1h	; 6080  P..5DD.6.$..5DD.
	defb 00ah,001h,005h,008h,000h,050h,0b8h,036h,000h,050h,09ah,04fh,000h,0dfh,04eh,083h	; 6090  .....P.6.P.O..N.
	defb 0c4h,004h,0ebh,045h,083h,07eh,006h,001h,075h,056h,083h,07eh,00ah,000h,074h,00bh	; 60a0  ...E.~..uV.~..t.
	defb 0b8h,06bh,025h,050h,0e8h,060h,035h,044h,044h,0ebh,009h,0b8h,07bh,025h,050h,0e8h	; 60b0  .k%P.`5DD...{%P.
	defb 055h,035h,044h,044h,0ffh,036h,01eh,024h,0e8h,04ch,035h,044h,044h,0a1h,00ah,001h	; 60c0  U5DD.6.$.L5DD...
	defb 005h,008h,000h,050h,0b8h,005h,000h,050h,09ah,04fh,000h,0dfh,04eh,083h,0c4h,004h	; 60d0  ...P...P.O..N...
	defb 0ffh,036h,020h,024h,0e8h,030h,035h,044h,044h,0b8h,004h,000h,050h,09ah,055h,000h	; 60e0  .6 $.05DD...P.U.
	defb 0dfh,04eh,044h,044h,0ffh,036h,022h,024h,0e8h,01ch,035h,044h,044h,0e9h,0a3h,000h	; 60f0  .NDD.6"$..5DD...
	defb 033h,0f6h,0ebh,02dh,08ah,046h,0ffh,0b4h,000h,050h,0e8h,02ah,066h,044h,044h,00bh	; 6100  3..-.F...P.*fDD.
	defb 0c0h,074h,005h,0b8h,006h,000h,0ebh,003h,0b8h,007h,000h,050h,09ah,055h,000h,0dfh	; 6110  .t.........P.U..
	defb 04eh,044h,044h,08ah,046h,0ffh,0b4h,000h,050h,09ah,05eh,000h,0dfh,04eh,044h,044h	; 6120  NDD.F...P.^..NDD
	defb 046h,08bh,01eh,018h,024h,08ah,000h,088h,046h,0ffh,00ah,0c0h,075h,0c6h,0a1h,00ah	; 6130  F...$...F...u...
	defb 001h,005h,008h,000h,050h,0b8h,005h,000h,050h,09ah,04fh,000h,0dfh,04eh,083h,0c4h	; 6140  ....P...P.O..N..
	defb 004h,033h,0f6h,0ebh,02dh,08ah,046h,0ffh,0b4h,000h,050h,0e8h,0d9h,065h,044h,044h	; 6150  .3..-.F...P..eDD
	defb 00bh,0c0h,074h,005h,0b8h,006h,000h,0ebh,003h,0b8h,007h,000h,050h,09ah,055h,000h	; 6160  ..t.........P.U.
	defb 0dfh,04eh,044h,044h,08ah,046h,0ffh,0b4h,000h,050h,09ah,05eh,000h,0dfh,04eh,044h	; 6170  .NDD.F...P.^..ND
	defb 044h,046h,08bh,01eh,01ah,024h,08ah,000h,088h,046h,0ffh,00ah,0c0h,075h,0c6h,0b8h	; 6180  DF...$...F...u..
	defb 004h,000h,050h,09ah,055h,000h,0dfh,04eh,044h,044h,0ffh,036h,01ch,024h,0e8h,076h	; 6190  ..P.U..NDD.6.$.v
	defb 034h,044h,044h,0b8h,007h,000h,050h,09ah,055h,000h,0dfh,04eh,044h,044h,08bh,0e5h	; 61a0  4DD...P.U..NDD..
	defb 05dh,05eh,0c3h,0b8h,005h,000h,050h,0b8h,016h,000h,050h,0b8h,024h,024h,050h,0e8h	; 61b0  ]^....P...P.$$P.
	defb 065h,0a8h,083h,0c4h,006h,0c3h,056h,055h,08bh,0ech,083h,0ech,024h,08bh,076h,006h	; 61c0  e.....VU....$.v.
	defb 08dh,046h,0feh,050h,08dh,046h,0fch,050h,09ah,052h,000h,0dfh,04eh,083h,0c4h,004h	; 61d0  .F.P.F.P.R..N...
	defb 08bh,0deh,0d1h,0e3h,083h,0bfh,040h,05dh,000h,074h,022h,08bh,046h,008h,00dh,008h	; 61e0  ......@].t".F...
	defb 000h,050h,09ah,055h,000h,0dfh,04eh,044h,044h,08bh,0deh,0d1h,0e3h,0ffh,0b7h,040h	; 61f0  .P.U..NDD......@
	defb 05dh,0b8h,0feh,026h,050h,0e8h,00fh,034h,083h,0c4h,004h,0ebh,01ah,0ffh,076h,008h	; 6200  ]..&P..4......v.
	defb 09ah,055h,000h,0dfh,04eh,044h,044h,0b8h,005h,000h,050h,0b8h,020h,000h,050h,09ah	; 6210  .U..NDD...P. .P.
	defb 05bh,000h,0dfh,04eh,083h,0c4h,004h,056h,08dh,046h,0dch,050h,0e8h,083h,0f4h,083h	; 6220  [..N...V.F.P....
	defb 0c4h,004h,050h,0e8h,06eh,095h,044h,044h,08bh,0e5h,05dh,05eh,0c3h,056h,055h,08bh	; 6230  ..P.n.DD..]^.VU.
	defb 0ech,083h,0ech,070h,0b8h,042h,024h,050h,09ah,094h,000h,0dfh,04eh,044h,044h,00bh	; 6240  ...p.B$P....NDD.
	defb 0c0h,075h,006h,0b8h,001h,000h,0e9h,09fh,000h,0b8h,00ah,000h,050h,0b8h,00ch,000h	; 6250  .u..........P...
	defb 050h,09ah,04fh,000h,0dfh,04eh,083h,0c4h,004h,0b8h,002h,003h,050h,0e8h,0a7h,033h	; 6260  P.O..N......P..3
	defb 044h,044h,0b8h,00fh,027h,050h,0b8h,009h,027h,050h,033h,0c0h,050h,0e8h,02fh,086h	; 6270  DD..'P..'P3.P./.
	defb 083h,0c4h,006h,03dh,059h,000h,075h,065h,0b8h,00ah,000h,050h,0b8h,00ch,000h,050h	; 6280  ...=Y.ue...P...P
	defb 09ah,04fh,000h,0dfh,04eh,083h,0c4h,004h,0b8h,028h,000h,050h,0e8h,059h,085h,044h	; 6290  .O..N....(.P.Y.D
	defb 044h,0b8h,01bh,003h,050h,0e8h,06fh,033h,044h,044h,033h,0f6h,0ebh,02bh,08dh,046h	; 62a0  D...P.o3DD3..+.F
	defb 0b0h,050h,056h,08dh,046h,090h,050h,0e8h,0f8h,0f3h,083h,0c4h,004h,050h,0e8h,0ceh	; 62b0  .PV.F.P......P..
	defb 093h,083h,0c4h,004h,050h,0b8h,015h,027h,050h,0b8h,004h,000h,050h,0e8h,0d0h,063h	; 62c0  ....P..'P...P..c
	defb 083h,0c4h,006h,03dh,0ffh,0ffh,074h,015h,046h,03bh,036h,03ah,05dh,072h,0cfh,0b8h	; 62d0  ...=..t.F.6:]r..
	defb 019h,027h,050h,0b8h,004h,000h,050h,0e8h,0b6h,063h,083h,0c4h,004h,0b8h,042h,024h	; 62e0  .'P...P..c....B$
	defb 050h,09ah,097h,000h,0dfh,04eh,044h,044h,08bh,0e5h,05dh,05eh,0c3h,055h,08bh,0ech	; 62f0  P....NDD..]^.U..
	defb 083h,0ech,00ch,083h,07eh,004h,000h,074h,003h,0e9h,03dh,001h,0a1h,00ah,001h,005h	; 6300  ....~..t..=.....
	defb 006h,000h,050h,0b8h,04eh,000h,050h,0b8h,002h,000h,050h,0b8h,001h,000h,050h,09ah	; 6310  ..P.N.P...P...P.
	defb 09dh,000h,0dfh,04eh,083h,0c4h,008h,0b8h,04eh,000h,050h,0b8h,004h,000h,050h,0b8h	; 6320  ...N....N.P...P.
	defb 001h,000h,050h,0b8h,002h,000h,050h,09ah,09ah,000h,0dfh,04eh,083h,0c4h,008h,0b8h	; 6330  ..P...P....N....
	defb 04eh,000h,050h,0a1h,00ah,001h,005h,006h,000h,050h,0b8h,001h,000h,050h,0b8h,002h	; 6340  N.P......P...P..
	defb 000h,050h,09ah,09ah,000h,0dfh,04eh,083h,0c4h,008h,0a1h,00ah,001h,005h,006h,000h	; 6350  .P....N.........
	defb 050h,0b8h,004h,000h,050h,0b8h,03ah,000h,050h,0b8h,005h,000h,050h,09ah,09ah,000h	; 6360  P...P.:.P...P...
	defb 0dfh,04eh,083h,0c4h,008h,0b8h,04eh,000h,050h,0b8h,006h,000h,050h,0b8h,03ah,000h	; 6370  .N....N.P...P.:.
	defb 050h,0b8h,004h,000h,050h,09ah,09ah,000h,0dfh,04eh,083h,0c4h,008h,0b8h,04eh,000h	; 6380  P...P....N....N.
	defb 050h,0b8h,00bh,000h,050h,0b8h,03ah,000h,050h,0b8h,004h,000h,050h,09ah,09ah,000h	; 6390  P...P.:.P...P...
	defb 0dfh,04eh,083h,0c4h,008h,0b8h,007h,000h,050h,0b8h,03bh,000h,050h,09ah,04fh,000h	; 63a0  .N......P...P.O.
	defb 0dfh,04eh,083h,0c4h,004h,0b8h,01bh,027h,050h,0e8h,05bh,032h,044h,044h,0b8h,009h	; 63b0  .N.....'P.[2DD..
	defb 000h,050h,0b8h,03bh,000h,050h,09ah,04fh,000h,0dfh,04eh,083h,0c4h,004h,0b8h,02ah	; 63c0  .P...P.O..N....*
	defb 027h,050h,0e8h,042h,032h,044h,044h,0b8h,00ch,000h,050h,0b8h,03bh,000h,050h,09ah	; 63d0  'P.B2DD...P...P.
	defb 04fh,000h,0dfh,04eh,083h,0c4h,004h,0b8h,03bh,027h,050h,0e8h,029h,032h,044h,044h	; 63e0  O..N.....'P.)2DD
	defb 0b8h,00eh,000h,050h,0b8h,03bh,000h,050h,09ah,04fh,000h,0dfh,04eh,083h,0c4h,004h	; 63f0  ...P...P.O..N...
	defb 0b8h,042h,027h,050h,0e8h,010h,032h,044h,044h,0b8h,010h,000h,050h,0b8h,03bh,000h	; 6400  .B'P..2DD...P...
	defb 050h,09ah,04fh,000h,0dfh,04eh,083h,0c4h,004h,0b8h,04bh,027h,050h,0e8h,0f7h,031h	; 6410  P.O..N....K'P..1
	defb 044h,044h,0b8h,005h,000h,050h,0b8h,002h,000h,050h,09ah,04fh,000h,0dfh,04eh,083h	; 6420  DD...P...P.O..N.
	defb 0c4h,004h,0b8h,004h,000h,050h,09ah,055h,000h,0dfh,04eh,044h,044h,0b8h,058h,027h	; 6430  .....P.U..NDD.X'
	defb 050h,0e8h,0d3h,031h,044h,044h,0e9h,004h,001h,0b8h,007h,000h,050h,09ah,055h,000h	; 6440  P..1DD......P.U.
	defb 0dfh,04eh,044h,044h,0a0h,0b3h,07dh,0b4h,000h,08bh,0c8h,0a1h,0b0h,07dh,0d3h,0e0h	; 6450  .NDD..}......}..
	defb 033h,0d2h,089h,056h,0f6h,089h,046h,0f4h,089h,056h,0fah,089h,046h,0f8h,0a1h,0bbh	; 6460  3..V..F..V..F...
	defb 07dh,048h,033h,0d2h,08bh,04eh,0f6h,08bh,05eh,0f4h,09ah,028h,0e3h,0cfh,03fh,089h	; 6470  }H3..N..^..(..?.
	defb 056h,0f6h,089h,046h,0f4h,0a1h,0a2h,07dh,033h,0d2h,08bh,04eh,0fah,08bh,05eh,0f8h	; 6480  V..F...}3..N..^.
	defb 09ah,028h,0e3h,0cfh,03fh,089h,056h,0fah,089h,046h,0f8h,08bh,056h,0f6h,08bh,046h	; 6490  .(..?.V..F..V..F
	defb 0f4h,02bh,046h,0f8h,01bh,056h,0fah,089h,056h,0feh,089h,046h,0fch,0b8h,008h,000h	; 64a0  .+F..V..V..F....
	defb 050h,0b8h,044h,000h,050h,09ah,04fh,000h,0dfh,04eh,083h,0c4h,004h,0ffh,036h,03ah	; 64b0  P.D.P.O..N....6:
	defb 05dh,0b8h,091h,027h,050h,0e8h,04fh,031h,083h,0c4h,004h,0b8h,00ah,000h,050h,0b8h	; 64c0  ]..'P.O1......P.
	defb 03ch,000h,050h,09ah,04fh,000h,0dfh,04eh,083h,0c4h,004h,0ffh,036h,044h,07dh,0ffh	; 64d0  <.P.O..N....6D}.
	defb 036h,042h,07dh,0b8h,052h,024h,050h,0e8h,02dh,031h,083h,0c4h,006h,0b8h,00dh,000h	; 64e0  6B}.R$P.-1......
	defb 050h,0b8h,03ch,000h,050h,09ah,04fh,000h,0dfh,04eh,083h,0c4h,004h,0ffh,076h,0f6h	; 64f0  P.<.P.O..N....v.
	defb 0ffh,076h,0f4h,0b8h,052h,024h,050h,0e8h,00dh,031h,083h,0c4h,006h,0b8h,00fh,000h	; 6500  .v..R$P..1......
	defb 050h,0b8h,03ch,000h,050h,09ah,04fh,000h,0dfh,04eh,083h,0c4h,004h,0ffh,076h,0fah	; 6510  P.<.P.O..N....v.
	defb 0ffh,076h,0f8h,0b8h,052h,024h,050h,0e8h,0edh,030h,083h,0c4h,006h,0b8h,011h,000h	; 6520  .v..R$P..0......
	defb 050h,0b8h,03ch,000h,050h,09ah,04fh,000h,0dfh,04eh,083h,0c4h,004h,0ffh,076h,0feh	; 6530  P.<.P.O..N....v.
	defb 0ffh,076h,0fch,0b8h,052h,024h,050h,0e8h,0cdh,030h,083h,0c4h,006h,033h,0c0h,08bh	; 6540  .v..R$P..0...3..
	defb 0e5h,05dh,0c3h,056h,057h,055h,08bh,0ech,08bh,07eh,00ah,08bh,076h,008h,057h,0ffh	; 6550  .].VWU...~..v.W.
	defb 076h,00eh,0e8h,02dh,054h,08bh,0e5h,080h,03dh,005h,075h,003h,0c6h,005h,0e5h,0ffh	; 6560  v..-T...=.u.....
	defb 076h,00ch,056h,0e8h,07ah,06ch,08bh,0e5h,050h,0e8h,04bh,05eh,08bh,0e5h,00bh,0c0h	; 6570  v.V.zl..P.K^....
	defb 075h,00ah,0b8h,098h,027h,050h,056h,0e8h,098h,06ch,08bh,0e5h,057h,056h,0e8h,091h	; 6580  u...'PV..l..WV..
	defb 06ch,08bh,0e5h,08bh,0c6h,05dh,05fh,05eh,0c3h,056h,057h,055h,08bh,0ech,04ch,04ch	; 6590  l....]_^.VWU..LL
	defb 08bh,07eh,008h,08bh,045h,00dh,048h,08ah,055h,004h,0b6h,000h,042h,0f7h,0e2h,003h	; 65a0  .~..E.H.U...B...
	defb 045h,00bh,089h,046h,0feh,033h,0f6h,0ebh,049h,08bh,0c6h,0bah,01eh,000h,0f7h,0e2h	; 65b0  E..F.3..I.......
	defb 08bh,0d8h,08bh,087h,0adh,027h,03bh,046h,0feh,075h,036h,08bh,0c6h,0bah,01eh,000h	; 65c0  .....'.F.u6.....
	defb 0f7h,0e2h,08bh,0d8h,08bh,087h,0a5h,027h,03bh,045h,002h,075h,024h,08bh,0c6h,0bah	; 65d0  .......'.E.u$...
	defb 01eh,000h,0f7h,0e2h,08bh,0d8h,08bh,087h,0a8h,027h,03bh,045h,006h,075h,012h,08bh	; 65e0  .........'.E.u..
	defb 0c6h,0bah,01eh,000h,0f7h,0e2h,08bh,0d8h,08bh,087h,0abh,027h,03bh,045h,009h,074h	; 65f0  ...........'.E.t
	defb 006h,046h,083h,0feh,00dh,072h,0b2h,083h,0feh,00dh,075h,005h,0b8h,001h,000h,0ebh	; 6600  .F...r....u.....
	defb 00dh,08bh,0c6h,0bah,01eh,000h,0f7h,0e2h,08bh,0d8h,08bh,087h,0b2h,027h,08bh,0e5h	; 6610  .............'..
	defb 05dh,05fh,05eh,0c3h,056h,057h,055h,08bh,0ech,083h,0ech,018h,0e8h,00ch,064h,0c7h	; 6620  ]_^.VWU.......d.
	defb 046h,0e8h,000h,000h,033h,0c0h,050h,0e8h,08ch,07dh,044h,044h,089h,046h,0ech,0c7h	; 6630  F...3.P..}DD.F..
	defb 046h,0eah,000h,000h,08bh,05eh,00ah,08bh,047h,00dh,048h,08ah,057h,004h,0b6h,000h	; 6640  F....^..G.H.W...
	defb 042h,0f7h,0e2h,003h,047h,00bh,089h,046h,0fah,08bh,047h,002h,089h,046h,0fch,08bh	; 6650  B...G..F..G..F..
	defb 047h,006h,089h,046h,0feh,0c7h,046h,0f6h,000h,000h,0ebh,03ch,08bh,046h,0f6h,0bah	; 6660  G..F..F....<.F..
	defb 01eh,000h,0f7h,0e2h,08bh,0d8h,08bh,087h,0adh,027h,03bh,046h,0fah,075h,026h,08bh	; 6670  .........'.F.u&.
	defb 046h,0f6h,0bah,01eh,000h,0f7h,0e2h,08bh,0d8h,08bh,087h,0a5h,027h,03bh,046h,0fch	; 6680  F...........'.F.
	defb 075h,013h,08bh,046h,0f6h,0bah,01eh,000h,0f7h,0e2h,08bh,0d8h,08bh,087h,0a8h,027h	; 6690  u..F...........'
	defb 03bh,046h,0feh,074h,009h,0ffh,046h,0f6h,083h,07eh,0f6h,00dh,072h,0beh,083h,07eh	; 66a0  .F.t..F..~..r..~
	defb 0f6h,00dh,075h,003h,0e9h,0ceh,002h,08bh,05eh,008h,08bh,07fh,002h,04fh,057h,033h	; 66b0  ..u.....^....OW3
	defb 0c0h,050h,09ah,07ch,000h,0dfh,04eh,083h,0c4h,004h,089h,046h,0f8h,080h,07eh,0f9h	; 66c0  .P.|..N....F..~.
	defb 0ffh,075h,01ah,033h,0c0h,050h,08ah,046h,0f8h,0b4h,000h,050h,057h,0e8h,024h,0a5h	; 66d0  .u.3.P.F...PW.$.
	defb 083h,0c4h,006h,03dh,001h,000h,074h,003h,0e9h,09ah,002h,0ebh,0cah,0b8h,006h,000h	; 66e0  ...=..t.........
	defb 050h,09ah,0a3h,000h,0dfh,04eh,044h,044h,0b8h,005h,000h,050h,09ah,0a3h,000h,0dfh	; 66f0  P....NDD...P....
	defb 04eh,044h,044h,08bh,046h,0f8h,050h,08bh,046h,0f6h,0bah,01eh,000h,0f7h,0e2h,08bh	; 6700  NDD.F.P.F.......
	defb 0d8h,08ah,087h,09ah,027h,0b4h,000h,05ah,085h,0c2h,075h,014h,0b8h,0bbh,029h,050h	; 6710  ....'..Z..u...)P
	defb 0e8h,0f4h,02eh,044h,044h,033h,0c0h,050h,0e8h,004h,081h,044h,044h,0e9h,055h,002h	; 6720  ...DD3.P...DD.U.
	defb 08bh,046h,0f6h,0bah,01eh,000h,0f7h,0e2h,08bh,0d8h,0ffh,0b7h,0b2h,027h,08bh,046h	; 6730  .F...........'.F
	defb 0f6h,0bah,01eh,000h,0f7h,0e2h,08bh,0d8h,0ffh,0b7h,09eh,027h,0b8h,0d2h,029h,050h	; 6740  ...........'..)P
	defb 0e8h,0c4h,02eh,083h,0c4h,006h,0b8h,006h,000h,050h,0b8h,001h,000h,050h,09ah,0a6h	; 6750  .........P...P..
	defb 000h,0dfh,04eh,083h,0c4h,004h,0b8h,001h,02ah,050h,0e8h,0aah,02eh,044h,044h,0b8h	; 6760  ..N.....*P...DD.
	defb 01eh,02ah,050h,0b8h,018h,02ah,050h,033h,0c0h,050h,0e8h,032h,081h,083h,0c4h,006h	; 6770  .*P..*P3.P.2....
	defb 088h,046h,0efh,080h,07eh,0efh,01bh,075h,003h,0e9h,0f9h,001h,08bh,046h,0f6h,0bah	; 6780  .F..~..u.....F..
	defb 01eh,000h,0f7h,0e2h,005h,09ah,027h,089h,046h,0e8h,080h,07eh,0efh,04eh,075h,003h	; 6790  ......'.F..~.Nu.
	defb 0e9h,0dch,001h,0b8h,006h,000h,050h,09ah,0a3h,000h,0dfh,04eh,044h,044h,0b8h,005h	; 67a0  ......P....NDD..
	defb 000h,050h,09ah,0a3h,000h,0dfh,04eh,044h,044h,08bh,046h,0f6h,0bah,01eh,000h,0f7h	; 67b0  .P....NDD.F.....
	defb 0e2h,08bh,0d8h,08bh,087h,0b4h,027h,089h,046h,0f0h,08bh,046h,0f6h,0bah,01eh,000h	; 67c0  ......'.F..F....
	defb 0f7h,0e2h,08bh,0d8h,08bh,087h,0adh,027h,050h,08bh,046h,0f6h,0bah,01eh,000h,0f7h	; 67d0  .......'P.F.....
	defb 0e2h,08bh,0d8h,08bh,087h,0b2h,027h,0f7h,066h,0f0h,08bh,0d8h,058h,033h,0d2h,0f7h	; 67e0  ......'.f...X3..
	defb 0f3h,089h,046h,0f2h,0c7h,046h,0f4h,000h,000h,0e9h,094h,000h,033h,0f6h,0e9h,084h	; 67f0  ..F..F......3...
	defb 000h,0e8h,071h,080h,00bh,0c0h,074h,010h,0b8h,026h,02ah,050h,0e8h,056h,0c2h,044h	; 6800  ..q...t..&*P.V.D
	defb 044h,00bh,0c0h,075h,003h,0e9h,062h,001h,0b8h,006h,000h,050h,0b8h,001h,000h,050h	; 6810  D..u..b....P...P
	defb 09ah,0a6h,000h,0dfh,04eh,083h,0c4h,004h,08bh,046h,0f4h,0d1h,0e0h,003h,0c6h,050h	; 6820  ....N....F.....P
	defb 0b8h,042h,02ah,050h,0e8h,0e0h,02dh,083h,0c4h,004h,056h,0ffh,076h,0f4h,08bh,046h	; 6830  .B*P..-...V.v..F
	defb 0f6h,0bah,01eh,000h,0f7h,0e2h,005h,09ah,027h,050h,057h,0b8h,001h,000h,050h,09ah	; 6840  ........'PW...P.
	defb 07ch,000h,0dfh,04eh,083h,0c4h,00ah,089h,046h,0f8h,00bh,0c0h,074h,026h,057h,0b8h	; 6850  |..N....F...t&W.
	defb 004h,000h,050h,09ah,07ch,000h,0dfh,04eh,083h,0c4h,004h,0b8h,001h,000h,050h,08ah	; 6860  ..P.|..N......P.
	defb 046h,0f8h,0b4h,000h,050h,057h,0e8h,08bh,0a3h,083h,0c4h,006h,03dh,001h,000h,074h	; 6870  F...PW......=..t
	defb 0b9h,0e9h,0f6h,000h,046h,03bh,076h,0f0h,073h,003h,0e9h,074h,0ffh,0ffh,046h,0f4h	; 6880  ....F.v.s..t..F.
	defb 08bh,046h,0f4h,03bh,046h,0f2h,073h,003h,0e9h,061h,0ffh,083h,07eh,0f0h,001h,075h	; 6890  .F..F.s..a..~..u
	defb 009h,0c7h,046h,0f4h,001h,000h,033h,0f6h,0ebh,008h,0c7h,046h,0f4h,000h,000h,0beh	; 68a0  ..F...3....F....
	defb 001h,000h,0ffh,076h,0ech,0ffh,076h,0eah,08bh,046h,0f6h,0bah,01eh,000h,0f7h,0e2h	; 68b0  ...v..v..F......
	defb 005h,09ah,027h,050h,0e8h,095h,053h,083h,0c4h,006h,0ffh,076h,0ech,0ffh,076h,0eah	; 68c0  ..'P..S....v..v.
	defb 033h,0c0h,050h,050h,08bh,046h,0f6h,0bah,01eh,000h,0f7h,0e2h,005h,09ah,027h,050h	; 68d0  3.PP.F........'P
	defb 057h,0b8h,002h,000h,050h,09ah,07ch,000h,0dfh,04eh,083h,0c4h,00eh,089h,046h,0f8h	; 68e0  W...P.|..N....F.
	defb 00bh,0c0h,074h,024h,057h,0b8h,004h,000h,050h,09ah,07ch,000h,0dfh,04eh,083h,0c4h	; 68f0  ..t$W...P.|..N..
	defb 004h,033h,0c0h,050h,08ah,046h,0f8h,0b4h,000h,050h,057h,0e8h,0f6h,0a2h,083h,0c4h	; 6900  .3.P.F...PW.....
	defb 006h,03dh,001h,000h,074h,09ch,0ebh,062h,0b8h,000h,024h,050h,033h,0c0h,050h,0ffh	; 6910  .=..t..b..$P3.P.
	defb 076h,0ech,0ffh,076h,0eah,0e8h,07fh,05ah,083h,0c4h,008h,0ffh,076h,0ech,0ffh,076h	; 6920  v..v...Z....v..v
	defb 0eah,056h,0ffh,076h,0f4h,08bh,046h,0f6h,0bah,01eh,000h,0f7h,0e2h,005h,09ah,027h	; 6930  .V.v..F........'
	defb 050h,057h,0b8h,002h,000h,050h,09ah,07ch,000h,0dfh,04eh,083h,0c4h,00eh,089h,046h	; 6940  PW...P.|..N....F
	defb 0f8h,00bh,0c0h,074h,02ah,057h,0b8h,004h,000h,050h,09ah,07ch,000h,0dfh,04eh,083h	; 6950  ...t*W...P.|..N.
	defb 0c4h,004h,033h,0c0h,050h,08ah,046h,0f8h,0b4h,000h,050h,057h,0e8h,095h,0a2h,083h	; 6960  ..3.P.F...PW....
	defb 0c4h,006h,03dh,001h,000h,075h,003h,0e9h,038h,0ffh,0c7h,046h,0e8h,000h,000h,057h	; 6970  ..=..u..8..F...W
	defb 0e8h,005h,054h,044h,044h,0b8h,006h,000h,050h,09ah,0a3h,000h,0dfh,04eh,044h,044h	; 6980  ..TDD...P....NDD
	defb 0b8h,005h,000h,050h,09ah,0a3h,000h,0dfh,04eh,044h,044h,08bh,046h,0e8h,08bh,0e5h	; 6990  ...P....NDD.F...
	defb 05dh,05fh,05eh,0c3h,056h,057h,055h,08bh,0ech,083h,0ech,01eh,033h,0c0h,050h,0e8h	; 69a0  ]_^.VWU.....3.P.
	defb 014h,07ah,044h,044h,089h,046h,0f6h,0c7h,046h,0f4h,000h,000h,083h,03eh,089h,03bh	; 69b0  .zDD.F..F....>..
	defb 01eh,076h,00ah,0c6h,006h,021h,029h,00bh,0c6h,006h,023h,029h,018h,0b8h,020h,029h	; 69c0  .v...!)...#).. )
	defb 050h,09ah,094h,000h,0dfh,04eh,044h,044h,00bh,0c0h,075h,003h,0e9h,0beh,004h,0e8h	; 69d0  P....NDD..u.....
	defb 059h,060h,0a1h,05ch,07dh,048h,089h,046h,0e6h,0ffh,076h,0e6h,033h,0c0h,050h,09ah	; 69e0  Y`.\}H.F..v.3.P.
	defb 07ch,000h,0dfh,04eh,083h,0c4h,004h,089h,046h,0e4h,080h,07eh,0e5h,0ffh,075h,01ch	; 69f0  |..N....F..~..u.
	defb 033h,0c0h,050h,08ah,046h,0e4h,0b4h,000h,050h,0ffh,076h,0e6h,0e8h,0f5h,0a1h,083h	; 6a00  3.P.F...P.v.....
	defb 0c4h,006h,03dh,001h,000h,074h,003h,0e9h,078h,004h,0ebh,0cdh,033h,0c0h,050h,0b8h	; 6a10  ..=..t..x...3.P.
	defb 002h,000h,050h,09ah,0a6h,000h,0dfh,04eh,083h,0c4h,004h,08bh,046h,0e6h,005h,041h	; 6a20  ..P....N....F..A
	defb 000h,050h,0b8h,068h,02ah,050h,0e8h,0deh,02bh,083h,0c4h,004h,0bfh,0ffh,0ffh,033h	; 6a30  .P.h*P..+......3
	defb 0f6h,0e9h,07ah,000h,08bh,0c6h,005h,002h,000h,050h,0b8h,005h,000h,050h,09ah,0a6h	; 6a40  ..z......P...P..
	defb 000h,0dfh,04eh,083h,0c4h,004h,08bh,046h,0e4h,050h,08bh,0c6h,0bah,01eh,000h,0f7h	; 6a50  ..N....F.P......
	defb 0e2h,08bh,0d8h,08ah,087h,09ah,027h,0b4h,000h,05ah,085h,0c2h,074h,018h,083h,0ffh	; 6a60  ......'..Z..t...
	defb 0ffh,075h,002h,08bh,0feh,0c6h,042h,0eah,001h,0b8h,007h,000h,050h,09ah,055h,000h	; 6a70  .u....B.....P.U.
	defb 0dfh,04eh,044h,044h,0ebh,00fh,0c6h,042h,0eah,000h,0b8h,003h,000h,050h,09ah,055h	; 6a80  .NDD...B.....P.U
	defb 000h,0dfh,04eh,044h,044h,08bh,0c6h,0bah,01eh,000h,0f7h,0e2h,08bh,0d8h,0ffh,0b7h	; 6a90  ..NDD...........
	defb 0b2h,027h,08bh,0c6h,0bah,01eh,000h,0f7h,0e2h,08bh,0d8h,0ffh,0b7h,09eh,027h,08bh	; 6aa0  .'............'.
	defb 0c6h,040h,050h,0b8h,08ah,02ah,050h,0e8h,05dh,02bh,083h,0c4h,008h,046h,083h,0feh	; 6ab0  .@P..*P.]+...F..
	defb 007h,07dh,003h,0e9h,07eh,0ffh,0b8h,00ah,000h,050h,09ah,0a3h,000h,0dfh,04eh,044h	; 6ac0  .}..~....P....ND
	defb 044h,083h,0ffh,0ffh,075h,035h,0b8h,0a5h,02ah,050h,0e8h,03ah,02bh,044h,044h,0b8h	; 6ad0  D...u5..*P.:+DD.
	defb 00bh,000h,050h,050h,09ah,0a6h,000h,0dfh,04eh,083h,0c4h,004h,0b8h,010h,002h,050h	; 6ae0  ..PP....N......P
	defb 0e8h,024h,02bh,044h,044h,033h,0c0h,050h,0e8h,034h,07dh,044h,044h,0b8h,00bh,000h	; 6af0  .$+DD3.P.4}DD...
	defb 050h,09ah,0a3h,000h,0dfh,04eh,044h,044h,0e9h,087h,003h,0b8h,00ah,000h,050h,0b8h	; 6b00  P....NDD......P.
	defb 005h,000h,050h,09ah,0a6h,000h,0dfh,04eh,083h,0c4h,004h,0b8h,0beh,02ah,050h,0e8h	; 6b10  ..P....N.....*P.
	defb 0f5h,02ah,044h,044h,08bh,0c7h,005h,002h,000h,050h,0b8h,005h,000h,050h,09ah,0a6h	; 6b20  .*DD.....P...P..
	defb 000h,0dfh,04eh,083h,0c4h,004h,0b8h,01ah,000h,050h,0b8h,00eh,000h,050h,09ah,058h	; 6b30  ..N......P...P.X
	defb 000h,0dfh,04eh,083h,0c4h,004h,033h,0c0h,050h,0e8h,0e3h,07ch,044h,044h,050h,0e8h	; 6b40  ..N...3.P..|DDP.
	defb 044h,05ch,044h,044h,088h,046h,0e9h,080h,0f8h,01bh,075h,003h,0e9h,033h,003h,080h	; 6b50  D\DD.F....u..3..
	defb 07eh,0e9h,00dh,075h,009h,080h,07bh,0eah,000h,074h,003h,0e9h,0c2h,000h,08bh,0c7h	; 6b60  ~..u..{..t......
	defb 005h,002h,000h,050h,0b8h,005h,000h,050h,09ah,0a6h,000h,0dfh,04eh,083h,0c4h,004h	; 6b70  ...P...P....N...
	defb 0b8h,01ah,000h,050h,0b8h,007h,000h,050h,09ah,058h,000h,0dfh,04eh,083h,0c4h,004h	; 6b80  ...P...P.X..N...
	defb 080h,07eh,0e9h,031h,072h,04ch,080h,07eh,0e9h,039h,077h,046h,08ah,046h,0e9h,0b4h	; 6b90  .~.1rL.~.9wF.F..
	defb 000h,005h,0cfh,0ffh,089h,046h,0e2h,03dh,007h,000h,072h,003h,0e9h,075h,0ffh,08dh	; 6ba0  .....F.=..r..u..
	defb 05eh,0eah,003h,0d8h,080h,03fh,000h,075h,003h,0e9h,068h,0ffh,08bh,0f8h,08bh,0c7h	; 6bb0  ^....?.u..h.....
	defb 005h,002h,000h,050h,0b8h,005h,000h,050h,09ah,0a6h,000h,0dfh,04eh,083h,0c4h,004h	; 6bc0  ...P...P....N...
	defb 0b8h,01ah,000h,050h,0b8h,00eh,000h,050h,09ah,058h,000h,0dfh,04eh,083h,0c4h,004h	; 6bd0  ...P...P.X..N...
	defb 0ebh,04eh,080h,07eh,0e9h,018h,075h,01eh,08bh,0f7h,08bh,0c6h,046h,03dh,006h,000h	; 6be0  .N.~..u.....F=..
	defb 075h,006h,033h,0f6h,08bh,0deh,0ebh,002h,08bh,0deh,08dh,046h,0eah,003h,0d8h,080h	; 6bf0  u.3........F....
	defb 03fh,000h,074h,0e6h,0ebh,025h,080h,07eh,0e9h,005h,074h,003h,0e9h,015h,0ffh,08bh	; 6c00  ?.t..%.~..t.....
	defb 0f7h,08bh,0c6h,04eh,00bh,0c0h,075h,007h,0beh,006h,000h,08bh,0deh,0ebh,002h,08bh	; 6c10  ...N..u.........
	defb 0deh,08dh,046h,0eah,003h,0d8h,080h,03fh,000h,074h,0e6h,08bh,0feh,0e9h,0f4h,0feh	; 6c20  ..F....?.t......
	defb 0b8h,00ah,000h,050h,09ah,0a3h,000h,0dfh,04eh,044h,044h,0b8h,0dch,02ah,050h,0e8h	; 6c30  ...P....NDD..*P.
	defb 0d5h,029h,044h,044h,0b8h,0fah,02ah,050h,0b8h,0f4h,02ah,050h,033h,0c0h,050h,0e8h	; 6c40  .)DD..*P..*P3.P.
	defb 05dh,07ch,083h,0c4h,006h,03dh,059h,000h,074h,003h,0e9h,035h,002h,0b8h,00ah,000h	; 6c50  ]|...=Y.t..5....
	defb 050h,09ah,0a3h,000h,0dfh,04eh,044h,044h,08bh,0c7h,0bah,01eh,000h,0f7h,0e2h,08bh	; 6c60  P....NDD........
	defb 0d8h,08bh,087h,0b4h,027h,089h,046h,0fch,08bh,0c7h,0bah,01eh,000h,0f7h,0e2h,08bh	; 6c70  ....'.F.........
	defb 0d8h,08bh,087h,0adh,027h,050h,08bh,0c7h,0bah,01eh,000h,0f7h,0e2h,08bh,0d8h,08bh	; 6c80  ....'P..........
	defb 087h,0b2h,027h,0f7h,066h,0fch,08bh,0d8h,058h,033h,0d2h,0f7h,0f3h,089h,046h,0feh	; 6c90  ..'.f...X3....F.
	defb 0c7h,046h,0fah,000h,000h,0e9h,0a5h,000h,0c7h,046h,0f8h,000h,000h,0e9h,08fh,000h	; 6ca0  .F.......F......
	defb 0e8h,0c2h,07bh,00bh,0c0h,074h,010h,0b8h,000h,02bh,050h,0e8h,0a7h,0bdh,044h,044h	; 6cb0  ..{..t...+P...DD
	defb 00bh,0c0h,075h,003h,0e9h,0c3h,001h,0b8h,00ah,000h,050h,0b8h,003h,000h,050h,09ah	; 6cc0  ..u.......P...P.
	defb 0a6h,000h,0dfh,04eh,083h,0c4h,004h,08bh,046h,0fah,0d1h,0e0h,003h,046h,0f8h,050h	; 6cd0  ...N....F....F.P
	defb 0b8h,01ch,02bh,050h,0e8h,030h,029h,083h,0c4h,004h,0ffh,076h,0f8h,0ffh,076h,0fah	; 6ce0  ..+P.0)....v..v.
	defb 08bh,0c7h,0bah,01eh,000h,0f7h,0e2h,005h,09ah,027h,050h,0ffh,076h,0e6h,0b8h,001h	; 6cf0  .........'P.v...
	defb 000h,050h,09ah,07ch,000h,0dfh,04eh,083h,0c4h,00ah,089h,046h,0e4h,00bh,0c0h,074h	; 6d00  .P.|..N....F...t
	defb 02bh,0ffh,076h,0e6h,0b8h,004h,000h,050h,09ah,07ch,000h,0dfh,04eh,083h,0c4h,004h	; 6d10  +.v....P.|..N...
	defb 033h,0c0h,050h,08ah,046h,0e4h,0b4h,000h,050h,0ffh,076h,0e6h,0e8h,0d5h,09eh,083h	; 6d20  3.P.F...P.v.....
	defb 0c4h,006h,03dh,001h,000h,074h,003h,0e9h,050h,001h,0ebh,0aeh,0ffh,046h,0f8h,08bh	; 6d30  ..=..t..P....F..
	defb 046h,0f8h,03bh,046h,0fch,07dh,003h,0e9h,066h,0ffh,0ffh,046h,0fah,08bh,046h,0fah	; 6d40  F..F.}..f..F..F.
	defb 03bh,046h,0feh,07dh,003h,0e9h,050h,0ffh,083h,07eh,0fch,001h,075h,00ch,0c7h,046h	; 6d50  .F.}..P..~..u..F
	defb 0fah,001h,000h,0c7h,046h,0f8h,000h,000h,0ebh,00ah,0c7h,046h,0fah,000h,000h,0c7h	; 6d60  ....F......F....
	defb 046h,0f8h,001h,000h,0ffh,076h,0f6h,0ffh,076h,0f4h,08bh,0c7h,0bah,01eh,000h,0f7h	; 6d70  F....v..v.......
	defb 0e2h,005h,09ah,027h,050h,0e8h,0d4h,04eh,083h,0c4h,006h,0ffh,076h,0f6h,0ffh,076h	; 6d80  ...'P..N....v..v
	defb 0f4h,033h,0c0h,050h,050h,08bh,0c7h,0bah,01eh,000h,0f7h,0e2h,005h,09ah,027h,050h	; 6d90  .3.PP.........'P
	defb 0ffh,076h,0e6h,0b8h,002h,000h,050h,09ah,07ch,000h,0dfh,04eh,083h,0c4h,00eh,089h	; 6da0  .v....P.|..N....
	defb 046h,0e4h,00bh,0c0h,074h,029h,0ffh,076h,0e6h,0b8h,004h,000h,050h,09ah,07ch,000h	; 6db0  F...t).v....P.|.
	defb 0dfh,04eh,083h,0c4h,004h,033h,0c0h,050h,08ah,046h,0e4h,0b4h,000h,050h,0ffh,076h	; 6dc0  .N...3.P.F...P.v
	defb 0e6h,0e8h,030h,09eh,083h,0c4h,006h,03dh,001h,000h,074h,098h,0e9h,0abh,000h,0b8h	; 6dd0  ..0....=..t.....
	defb 000h,024h,050h,033h,0c0h,050h,0ffh,076h,0f6h,0ffh,076h,0f4h,0e8h,0b8h,055h,083h	; 6de0  .$P3.P.v..v...U.
	defb 0c4h,008h,0ffh,076h,0f6h,0ffh,076h,0f4h,0ffh,076h,0f8h,0ffh,076h,0fah,08bh,0c7h	; 6df0  ...v..v..v..v...
	defb 0bah,01eh,000h,0f7h,0e2h,005h,09ah,027h,050h,0ffh,076h,0e6h,0b8h,002h,000h,050h	; 6e00  .......'P.v....P
	defb 09ah,07ch,000h,0dfh,04eh,083h,0c4h,00eh,089h,046h,0e4h,00bh,0c0h,074h,02bh,0ffh	; 6e10  .|..N....F...t+.
	defb 076h,0e6h,0b8h,004h,000h,050h,09ah,07ch,000h,0dfh,04eh,083h,0c4h,004h,033h,0c0h	; 6e20  v....P.|..N...3.
	defb 050h,08ah,046h,0e4h,0b4h,000h,050h,0ffh,076h,0e6h,0e8h,0c7h,09dh,083h,0c4h,006h	; 6e30  P.F...P.v.......
	defb 03dh,001h,000h,075h,003h,0e9h,02ch,0ffh,0ebh,040h,0ffh,076h,0e6h,0e8h,038h,04fh	; 6e40  =..u..,..@.v..8O
	defb 044h,044h,00bh,0c0h,075h,034h,0b8h,00ah,000h,050h,09ah,0a3h,000h,0dfh,04eh,044h	; 6e50  DD..u4...P....ND
	defb 044h,0b8h,03bh,02bh,050h,0e8h,0afh,027h,044h,044h,0b8h,00bh,000h,050h,050h,09ah	; 6e60  D..+P..'DD...PP.
	defb 0a6h,000h,0dfh,04eh,083h,0c4h,004h,0b8h,010h,002h,050h,0e8h,099h,027h,044h,044h	; 6e70  ...N......P..'DD
	defb 033h,0c0h,050h,0e8h,0a9h,079h,044h,044h,0ebh,008h,0ffh,076h,0e6h,0e8h,0f8h,04eh	; 6e80  3.P..yDD...v...N
	defb 044h,044h,0b8h,020h,029h,050h,09ah,097h,000h,0dfh,04eh,044h,044h,08bh,0e5h,05dh	; 6e90  DD. )P....NDD..]
	defb 05fh,05eh,0c3h,056h,057h,055h,08bh,0ech,081h,0ech,0eeh,000h,0a0h,00ch,001h,080h	; 6ea0  _^.VWU..........
	defb 0c0h,007h,0a2h,05bh,02bh,0b8h,058h,02bh,050h,09ah,094h,000h,0dfh,04eh,044h,044h	; 6eb0  ...[+.X+P....NDD
	defb 00bh,0c0h,075h,003h,0e9h,0f1h,002h,0ffh,076h,008h,0e8h,095h,063h,044h,044h,089h	; 6ec0  ..u.....v...cDD.
	defb 046h,0fch,0c6h,046h,0d0h,000h,0b8h,082h,02bh,050h,08dh,046h,0d0h,050h,0e8h,0ddh	; 6ed0  F..F....+P.F.P..
	defb 002h,083h,0c4h,004h,00bh,0c0h,074h,003h,0e9h,0c2h,002h,0b8h,001h,000h,050h,08dh	; 6ee0  ......t.......P.
	defb 046h,0d0h,050h,0e8h,070h,07fh,083h,0c4h,004h,00bh,0c0h,075h,0d9h,033h,0c0h,050h	; 6ef0  F.P.p......u.3.P
	defb 0b8h,001h,000h,050h,09ah,0a6h,000h,0dfh,04eh,083h,0c4h,004h,08dh,046h,0d0h,050h	; 6f00  ...P....N....F.P
	defb 0e8h,0eah,058h,044h,044h,050h,0b8h,0a2h,02bh,050h,0e8h,0fah,026h,083h,0c4h,004h	; 6f10  ..XDDP..+P..&...
	defb 0b8h,0b4h,02bh,050h,08dh,046h,0e0h,050h,0e8h,0c5h,062h,083h,0c4h,004h,0b8h,0b8h	; 6f20  ..+P.F.P..b.....
	defb 02bh,050h,08dh,046h,0e0h,050h,0e8h,085h,002h,083h,0c4h,004h,00bh,0c0h,075h,096h	; 6f30  +P.F.P........u.
	defb 033h,0c0h,050h,0b8h,01fh,000h,050h,09ah,0a6h,000h,0dfh,04eh,083h,0c4h,004h,08dh	; 6f40  3.P...P....N....
	defb 046h,0e0h,050h,0e8h,0a7h,058h,044h,044h,050h,0b8h,0cfh,02bh,050h,0e8h,0b7h,026h	; 6f50  F.P..XDDP..+P..&
	defb 083h,0c4h,004h,0b8h,0d9h,02bh,050h,08dh,046h,0e0h,050h,0e8h,010h,063h,083h,0c4h	; 6f60  .....+P.F.P..c..
	defb 004h,00bh,0c0h,074h,012h,0b8h,0ddh,02bh,050h,08dh,046h,0e0h,050h,0e8h,0feh,062h	; 6f70  ...t...+P.F.P..b
	defb 083h,0c4h,004h,00bh,0c0h,075h,004h,033h,0f6h,0ebh,022h,033h,0c0h,050h,08dh,046h	; 6f80  .....u.3.."3.P.F
	defb 0e0h,050h,0e8h,083h,05fh,083h,0c4h,004h,08bh,0f0h,08bh,0c6h,03dh,0ffh,0ffh,075h	; 6f90  .P.._.......=..u
	defb 00ch,0b8h,0e1h,02bh,050h,0e8h,0c5h,09bh,044h,044h,0e9h,073h,0ffh,033h,0c0h,050h	; 6fa0  ...+P...DD.s.3.P
	defb 0b8h,041h,000h,050h,09ah,0a6h,000h,0dfh,04eh,083h,0c4h,004h,0b8h,004h,000h,050h	; 6fb0  .A.P....N......P
	defb 09ah,055h,000h,0dfh,04eh,044h,044h,0b8h,006h,02ch,050h,0e8h,049h,026h,044h,044h	; 6fc0  .U..NDD..,P.I&DD
	defb 0ffh,076h,00ah,0e8h,065h,030h,044h,044h,089h,046h,0f8h,033h,0c0h,089h,046h,0fah	; 6fd0  .v..e0DD.F.3..F.
	defb 089h,046h,0f4h,089h,046h,0f6h,0b8h,001h,000h,089h,046h,0f2h,050h,050h,09ah,0a6h	; 6fe0  .F..F.....F.PP..
	defb 000h,0dfh,04eh,083h,0c4h,004h,0b8h,007h,000h,050h,09ah,055h,000h,0dfh,04eh,044h	; 6ff0  ..N......P.U..ND
	defb 044h,0c7h,046h,0f0h,000h,000h,0e9h,045h,001h,0e8h,069h,078h,089h,046h,0feh,00bh	; 7000  D.F....E..ix.F..
	defb 0c0h,074h,003h,0e9h,043h,001h,08dh,086h,03eh,0ffh,050h,0ffh,076h,0f0h,0ffh,076h	; 7010  .t..C...>.P.v..v
	defb 00ah,0e8h,099h,031h,083h,0c4h,006h,08dh,086h,03eh,0ffh,050h,08bh,05eh,008h,08ah	; 7020  ...1.....>.P.^..
	defb 007h,0b4h,000h,050h,0b8h,00eh,02ch,050h,08dh,046h,080h,050h,0e8h,0f3h,04eh,083h	; 7030  ...P..,P.F.P..N.
	defb 0c4h,008h,0ffh,076h,0fch,08dh,046h,080h,050h,0ffh,076h,008h,0e8h,05bh,062h,083h	; 7040  ...v..F.P.v..[b.
	defb 0c4h,006h,00bh,0c0h,074h,003h,0e9h,0f2h,000h,083h,07eh,0fch,003h,07eh,019h,08dh	; 7050  ....t.....~..~..
	defb 05eh,080h,003h,05eh,0fch,080h,03fh,05ch,074h,00eh,08dh,05eh,080h,003h,05eh,0fch	; 7060  ^..^..?\t..^..^.
	defb 080h,03fh,000h,074h,003h,0e9h,0d3h,000h,08dh,046h,080h,050h,0b8h,014h,02ch,050h	; 7070  .?.t.....F.P..,P
	defb 08dh,046h,0f4h,050h,08dh,046h,0f2h,050h,0e8h,0afh,001h,083h,0c4h,008h,00bh,0c0h	; 7080  .F.P.F.P........
	defb 074h,003h,0e9h,0c4h,000h,00bh,0f6h,074h,00fh,08dh,046h,080h,050h,0b8h,01ch,02ch	; 7090  t......t..F.P..,
	defb 050h,056h,0e8h,0fbh,055h,083h,0c4h,006h,08dh,046h,080h,050h,0e8h,018h,053h,044h	; 70a0  PV..U....F.P..SD
	defb 044h,00bh,0c0h,075h,00eh,0b8h,00eh,002h,050h,08dh,046h,080h,050h,0e8h,062h,061h	; 70b0  D..u....P.F.P.ba
	defb 083h,0c4h,004h,08dh,046h,0d0h,050h,08dh,046h,080h,050h,0e8h,054h,061h,083h,0c4h	; 70c0  ....F.P.F.P.Ta..
	defb 004h,0b8h,027h,000h,050h,08dh,046h,080h,050h,08dh,086h,012h,0ffh,050h,0e8h,06fh	; 70d0  ..'.P.F.P....P.o
	defb 05fh,083h,0c4h,006h,08bh,0f8h,0ebh,03eh,0ffh,046h,0f6h,08dh,086h,030h,0ffh,050h	; 70e0  _......>.F...0.P
	defb 0b8h,025h,02ch,050h,08dh,046h,0f4h,050h,08dh,046h,0f2h,050h,0e8h,03bh,001h,083h	; 70f0  .%,P.F.P.F.P....
	defb 0c4h,008h,00bh,0c0h,075h,053h,00bh,0f6h,074h,010h,08dh,086h,030h,0ffh,050h,0b8h	; 7100  ....uS..t...0.P.
	defb 02ch,02ch,050h,056h,0e8h,089h,055h,083h,0c4h,006h,08dh,086h,012h,0ffh,050h,0e8h	; 7110  ,,PV..U.......P.
	defb 046h,05fh,044h,044h,08bh,0f8h,00bh,0ffh,074h,0beh,08bh,046h,0fah,03bh,046h,0f6h	; 7120  F_DD....t..F..F.
	defb 075h,005h,0ffh,04eh,0f2h,0ebh,006h,08bh,046h,0f6h,089h,046h,0fah,083h,03eh,044h	; 7130  u..N....F..F..>D
	defb 000h,002h,074h,007h,083h,03eh,044h,000h,012h,075h,00eh,0ffh,046h,0f0h,08bh,046h	; 7140  ..t..>D..u..F..F
	defb 0f0h,03bh,046h,0f8h,07dh,003h,0e9h,0b0h,0feh,00bh,0f6h,074h,006h,056h,0e8h,0d5h	; 7150  ..F.}......t.V..
	defb 05dh,044h,044h,0ffh,076h,0f2h,09ah,0a3h,000h,0dfh,04eh,044h,044h,083h,07eh,0feh	; 7160  ]DD.v.....NDD.~.
	defb 000h,074h,00bh,0b8h,034h,02ch,050h,0e8h,09dh,024h,044h,044h,0ebh,01eh,083h,07eh	; 7170  .t..4,P..$DD...~
	defb 0f6h,000h,07eh,00fh,0ffh,076h,0f6h,0b8h,047h,02ch,050h,0e8h,089h,024h,083h,0c4h	; 7180  ..~..v..G,P..$..
	defb 004h,0ebh,009h,0b8h,06ch,02ch,050h,0e8h,07dh,024h,044h,044h,0b8h,010h,002h,050h	; 7190  ....l,P.}$DD...P
	defb 0e8h,074h,024h,044h,044h,033h,0c0h,050h,0e8h,084h,076h,044h,044h,0b8h,058h,02bh	; 71a0  .t$DD3.P..vDD.X+
	defb 050h,09ah,097h,000h,0dfh,04eh,044h,044h,08bh,0e5h,05dh,05fh,05eh,0c3h,056h,055h	; 71b0  P....NDD..]_^.VU
	defb 08bh,0ech,0b8h,068h,02bh,050h,09ah,094h,000h,0dfh,04eh,08bh,0e5h,00bh,0c0h,075h	; 71c0  ...h+P....N....u
	defb 005h,0b8h,001h,000h,0ebh,061h,033h,0c0h,050h,0b8h,001h,000h,050h,09ah,0a6h,000h	; 71d0  .....a3.P...P...
	defb 0dfh,04eh,08bh,0e5h,0ffh,076h,008h,0e8h,02dh,024h,08bh,0e5h,0b8h,002h,000h,050h	; 71e0  .N...v..-$.....P
	defb 0b8h,004h,000h,050h,09ah,0a6h,000h,0dfh,04eh,08bh,0e5h,0b8h,005h,000h,050h,09ah	; 71f0  ...P....N.....P.
	defb 055h,000h,0dfh,04eh,08bh,0e5h,0b8h,03eh,000h,050h,09ah,05eh,000h,0dfh,04eh,08bh	; 7200  U..N...>.P.^..N.
	defb 0e5h,0b8h,007h,000h,050h,09ah,055h,000h,0dfh,04eh,08bh,0e5h,0b8h,00fh,000h,050h	; 7210  ....P.U..N.....P
	defb 0ffh,076h,006h,0e8h,0c5h,078h,08bh,0e5h,08bh,0f0h,0b8h,068h,02bh,050h,09ah,097h	; 7220  .v...x.....h+P..
	defb 000h,0dfh,04eh,08bh,0e5h,08bh,0c6h,05dh,05eh,0c3h,056h,057h,055h,08bh,0ech,08bh	; 7230  ..N....]^.VWU...
	defb 076h,008h,08bh,05eh,00ah,0ffh,007h,033h,0ffh,08bh,004h,08bh,016h,00ch,001h,04ah	; 7240  v..^...3.......J
	defb 03bh,0c2h,075h,035h,08bh,007h,08bh,016h,00ch,001h,083h,0c2h,0feh,03bh,0c2h,072h	; 7250  ..u5...........r
	defb 028h,089h,03fh,0ffh,034h,09ah,0a3h,000h,0dfh,04eh,08bh,0e5h,0b8h,010h,002h,050h	; 7260  (.?.4....N.....P
	defb 0b8h,092h,02ch,050h,0e8h,0a0h,023h,08bh,0e5h,033h,0c0h,050h,0e8h,0b0h,075h,08bh	; 7270  ..,P..#..3.P..u.
	defb 0e5h,080h,0f8h,01bh,075h,003h,0bfh,001h,000h,0ffh,034h,09ah,0a3h,000h,0dfh,04eh	; 7280  ....u.....4....N
	defb 08bh,0e5h,0ffh,076h,00eh,0ffh,076h,00ch,0e8h,07ch,023h,08bh,0e5h,08bh,004h,08bh	; 7290  ...v..v..|#.....
	defb 016h,00ch,001h,04ah,03bh,0c2h,073h,004h,0ffh,004h,0ebh,01ah,0a1h,00ch,001h,005h	; 72a0  ...J..s.........
	defb 006h,000h,050h,0b8h,04ch,000h,050h,0b8h,008h,000h,050h,0b8h,004h,000h,050h,09ah	; 72b0  ..P.L.P...P...P.
	defb 064h,000h,0dfh,04eh,08bh,0e5h,08bh,0c7h,05dh,05fh,05eh,0c3h,056h,057h,055h,08bh	; 72c0  d..N....]_^.VWU.
	defb 0ech,081h,0ech,08eh,000h,0c7h,046h,0f2h,0ffh,0ffh,083h,03eh,089h,03bh,01eh,076h	; 72d0  ......F....>...v
	defb 00ah,0c6h,006h,0a1h,02ch,009h,0c6h,006h,0a3h,02ch,01ah,0b8h,0a0h,02ch,050h,09ah	; 72e0  ....,....,...,P.
	defb 094h,000h,0dfh,04eh,044h,044h,00bh,0c0h,075h,006h,0b8h,001h,000h,0e9h,06bh,003h	; 72f0  ...NDD..u.....k.
	defb 0b8h,00fh,000h,050h,0b8h,012h,000h,050h,09ah,0a6h,000h,0dfh,04eh,083h,0c4h,004h	; 7300  ...P...P....N...
	defb 0b8h,004h,000h,050h,09ah,055h,000h,0dfh,04eh,044h,044h,0b8h,0c8h,02ch,050h,0e8h	; 7310  ...P.U..NDD..,P.
	defb 0f5h,022h,044h,044h,0b8h,002h,000h,050h,0e8h,09bh,070h,044h,044h,0a3h,050h,07dh	; 7320  ."DD...P..pDD.P}
	defb 0c7h,006h,04eh,07dh,000h,000h,0ffh,076h,00ah,08dh,046h,0d2h,050h,0e8h,072h,0e3h	; 7330  ..N}...v..F.P.r.
	defb 083h,0c4h,004h,050h,0ffh,076h,008h,08dh,086h,074h,0ffh,050h,08dh,046h,082h,050h	; 7340  ...P.v...t.P.F.P
	defb 0e8h,000h,0f2h,083h,0c4h,008h,033h,0c0h,050h,08dh,046h,082h,050h,0e8h,00ah,025h	; 7350  ......3.P.F.P..%
	defb 083h,0c4h,004h,03dh,0ffh,0ffh,075h,003h,0e9h,0f2h,002h,0f7h,006h,08ch,07dh,002h	; 7360  ...=..u.......}.
	defb 000h,074h,007h,0c7h,046h,0fch,0f7h,0ffh,0ebh,005h,0c7h,046h,0fch,0f7h,00fh,0a1h	; 7370  .t..F......F....
	defb 0bbh,07dh,089h,046h,0f6h,005h,03fh,000h,025h,0c0h,0ffh,089h,046h,0f8h,0b8h,00ch	; 7380  .}.F..?.%...F...
	defb 000h,050h,0ffh,076h,0f8h,0a0h,0a1h,02ch,0b4h,000h,005h,002h,000h,050h,0a0h,0a0h	; 7390  .P.v...,.....P..
	defb 02ch,0b4h,000h,005h,003h,000h,050h,0e8h,0c7h,002h,083h,0c4h,008h,0b0h,053h,0c4h	; 73a0  ,.....P.......S.
	defb 01eh,04eh,07dh,026h,088h,047h,001h,026h,088h,007h,0beh,002h,000h,0ebh,049h,056h	; 73b0  .N}&.G.&......IV
	defb 0e8h,0f9h,03fh,044h,044h,089h,046h,0f4h,00bh,0c0h,075h,00ah,0c4h,01eh,04eh,07dh	; 73c0  ..?DD.F...u...N}
	defb 026h,0c6h,000h,0a5h,0ebh,031h,08bh,046h,0f4h,03bh,046h,0f6h,076h,005h,03bh,046h	; 73d0  &....1.F..F.v..F
	defb 0fch,076h,00ah,0c4h,01eh,04eh,07dh,026h,0c6h,000h,075h,0ebh,01ah,08bh,046h,0f4h	; 73e0  .v...N}&..u...F.
	defb 03bh,046h,0fch,075h,00ah,0c4h,01eh,04eh,07dh,026h,0c6h,000h,058h,0ebh,008h,0c4h	; 73f0  .F.u...N}&..X...
	defb 01eh,04eh,07dh,026h,0c6h,000h,041h,046h,03bh,076h,0f6h,076h,0b2h,0ebh,009h,0c4h	; 7400  .N}&..AF.v.v....
	defb 01eh,04eh,07dh,026h,0c6h,000h,020h,046h,03bh,076h,0f8h,072h,0f2h,0b8h,007h,000h	; 7410  .N}&.. F.v.r....
	defb 050h,09ah,055h,000h,0dfh,04eh,044h,044h,033h,0c0h,050h,0b8h,030h,000h,050h,09ah	; 7420  P.U..NDD3.P.0.P.
	defb 0a6h,000h,0dfh,04eh,083h,0c4h,004h,0ffh,076h,0f6h,0ffh,076h,0f6h,0b8h,0ffh,02ch	; 7430  ...N....v..v...,
	defb 050h,0e8h,0d3h,021h,083h,0c4h,006h,0ffh,076h,0f8h,0ffh,036h,050h,07dh,0ffh,036h	; 7440  P..!....v..6P}.6
	defb 04eh,07dh,08bh,016h,050h,07dh,0a1h,04eh,07dh,005h,000h,080h,052h,050h,0e8h,0ebh	; 7450  N}..P}.N}...RP..
	defb 04eh,083h,0c4h,00ah,08bh,046h,0ech,025h,000h,0feh,089h,046h,0fah,033h,0c0h,050h	; 7460  N....F.%...F.3.P
	defb 0b8h,002h,000h,050h,09ah,0a6h,000h,0dfh,04eh,083h,0c4h,004h,0b8h,007h,000h,050h	; 7470  ...P....N......P
	defb 09ah,055h,000h,0dfh,04eh,044h,044h,0b8h,05bh,000h,050h,09ah,05eh,000h,0dfh,04eh	; 7480  .U..NDD.[.P.^..N
	defb 044h,044h,0b8h,006h,000h,050h,09ah,055h,000h,0dfh,04eh,044h,044h,08dh,086h,074h	; 7490  DD...P.U..NDD..t
	defb 0ffh,050h,0b8h,017h,02dh,050h,0e8h,06eh,021h,083h,0c4h,004h,0b8h,007h,000h,050h	; 74a0  .P..-P.n!......P
	defb 09ah,055h,000h,0dfh,04eh,044h,044h,0b8h,05dh,000h,050h,09ah,05eh,000h,0dfh,04eh	; 74b0  .U..NDD.].P.^..N
	defb 044h,044h,0c7h,046h,0feh,001h,000h,083h,07eh,0ech,002h,073h,007h,0c7h,046h,0f4h	; 74c0  DD.F....~..s..F.
	defb 000h,000h,0ebh,007h,08bh,046h,0ech,048h,089h,046h,0f4h,08bh,076h,0ech,0ebh,02ch	; 74d0  .....F.H.F..v..,
	defb 03bh,076h,0f6h,077h,02bh,03bh,076h,0fch,074h,01ah,08bh,0c6h,02bh,046h,0f4h,03dh	; 74e0  .v.w+.v.t...+F.=
	defb 001h,000h,074h,005h,0c7h,046h,0feh,000h,000h,089h,076h,0f4h,0c4h,01eh,04eh,07dh	; 74f0  ..t..F....v...N}
	defb 026h,0c6h,000h,055h,056h,0e8h,0b4h,03eh,044h,044h,08bh,0f0h,00bh,0f6h,075h,0d0h	; 7500  &..UV..>DD....u.
	defb 033h,0c0h,050h,0b8h,012h,000h,050h,09ah,0a6h,000h,0dfh,04eh,083h,0c4h,004h,0ffh	; 7510  3.P...P....N....
	defb 076h,0f4h,0ffh,076h,0ech,0b8h,01dh,02dh,050h,0e8h,0ebh,020h,083h,0c4h,006h,083h	; 7520  v..v...-P.. ....
	defb 07eh,0feh,000h,074h,005h,0b8h,034h,02dh,0ebh,003h,0b8h,03ch,02dh,050h,0e8h,0d6h	; 7530  ~..t..4-...<-P..
	defb 020h,044h,044h,08bh,046h,0ech,03bh,046h,0fah,072h,00bh,08bh,046h,0fah,005h,040h	; 7540   DD.F..F.r..F..@
	defb 003h,03bh,046h,0ech,073h,009h,08bh,046h,0ech,025h,000h,0feh,089h,046h,0fah,0ffh	; 7550  ..F.s..F.%...F..
	defb 076h,0fah,0e8h,051h,001h,044h,044h,033h,0c0h,050h,0e8h,0c2h,072h,044h,044h,088h	; 7560  v..Q.DD3.P..rDD.
	defb 086h,073h,0ffh,080h,0f8h,01bh,075h,003h,0e9h,0dfh,000h,080h,0beh,073h,0ffh,003h	; 7570  .s....u......s..
	defb 075h,00fh,033h,0ffh,0ebh,004h,0e8h,09bh,001h,047h,083h,0ffh,008h,072h,0f7h,0ebh	; 7580  u.3......G...r..
	defb 0d6h,080h,0beh,073h,0ffh,012h,075h,00fh,033h,0ffh,0ebh,004h,0e8h,0e2h,001h,047h	; 7590  ...s..u.3......G
	defb 083h,0ffh,008h,072h,0f7h,0ebh,0c0h,080h,0beh,073h,0ffh,018h,075h,00dh,0e8h,073h	; 75a0  ...r.....s..u..s
	defb 001h,0e8h,0dch,072h,0a9h,001h,000h,075h,0f5h,0ebh,0ach,080h,0beh,073h,0ffh,005h	; 75b0  ...r...u.....s..
	defb 075h,00eh,0e8h,0bch,001h,0e8h,0c8h,072h,0a9h,001h,000h,075h,0f5h,0e9h,097h,0ffh	; 75c0  u......r...u....
	defb 080h,0beh,073h,0ffh,00ah,075h,006h,0e8h,002h,003h,0e9h,08ah,0ffh,08dh,046h,082h	; 75d0  ..s..u........F.
	defb 050h,0e8h,0e3h,04dh,044h,044h,00bh,0c0h,074h,003h,0e9h,07ah,0ffh,080h,0beh,073h	; 75e0  P..MDD..t..z...s
	defb 0ffh,013h,074h,00ah,080h,0beh,073h,0ffh,004h,074h,003h,0e9h,069h,0ffh,080h,0beh	; 75f0  ..t...s..t..i...
	defb 073h,0ffh,013h,075h,00bh,083h,07eh,00ah,000h,076h,012h,0ffh,04eh,00ah,0ebh,00dh	; 7600  s..u..~..v..N...
	defb 08bh,046h,00ah,040h,03bh,006h,03ah,05dh,073h,003h,0ffh,046h,00ah,0ffh,076h,00ah	; 7610  .F.@..:]s..F..v.
	defb 08dh,046h,0d2h,050h,0e8h,08bh,0e0h,083h,0c4h,004h,050h,0ffh,076h,008h,08dh,086h	; 7620  .F.P......P.v...
	defb 074h,0ffh,050h,08dh,046h,082h,050h,0e8h,019h,0efh,083h,0c4h,008h,0ffh,076h,0f8h	; 7630  t.P.F.P.......v.
	defb 08bh,016h,050h,07dh,0a1h,04eh,07dh,005h,000h,080h,052h,050h,052h,0ffh,036h,04eh	; 7640  ..P}.N}...RPR.6N
	defb 07dh,0e8h,0f8h,04ch,083h,0c4h,00ah,0e9h,013h,0feh,0e8h,08ch,024h,0b8h,0a0h,02ch	; 7650  }..L........$..,
	defb 050h,09ah,097h,000h,0dfh,04eh,044h,044h,08bh,046h,0f2h,08bh,0e5h,05dh,05fh,05eh	; 7660  P....NDD.F...]_^
	defb 0c3h,055h,08bh,0ech,0ffh,076h,006h,0ffh,076h,004h,09ah,04fh,000h,0dfh,04eh,08bh	; 7670  .U...v..v..O..N.
	defb 0e5h,0b8h,005h,000h,050h,09ah,055h,000h,0dfh,04eh,08bh,0e5h,0b8h,044h,02dh,050h	; 7680  ....P.U..N...D-P
	defb 0e8h,084h,01fh,08bh,0e5h,08bh,046h,004h,0a3h,054h,07dh,08bh,046h,006h,040h,0a3h	; 7690  ......F..T}.F.@.
	defb 056h,07dh,08bh,046h,008h,0a3h,058h,07dh,08bh,046h,00ah,0a3h,04ch,07dh,0c7h,006h	; 76a0  V}.F..X}.F..L}..
	defb 052h,07dh,000h,000h,05dh,0c3h,056h,057h,055h,08bh,0ech,08bh,07eh,008h,08bh,0c7h	; 76b0  R}..].VWU...~...
	defb 005h,040h,000h,03bh,006h,058h,07dh,073h,004h,089h,03eh,052h,07dh,033h,0f6h,0ebh	; 76c0  .@...X}s..>R}3..
	defb 026h,08bh,0c7h,005h,040h,000h,03bh,006h,058h,07dh,077h,03eh,0a1h,056h,07dh,003h	; 76d0  &...@...X}w>.V}.
	defb 0c6h,050h,0ffh,036h,054h,07dh,09ah,04fh,000h,0dfh,04eh,08bh,0e5h,057h,0e8h,0d5h	; 76e0  .P.6T}.O..N..W..
	defb 000h,08bh,0e5h,083h,0c7h,040h,046h,03bh,036h,04ch,07dh,076h,0d4h,0ebh,01bh,0a1h	; 76f0  .....@F.6L}v....
	defb 056h,07dh,003h,0c6h,050h,0ffh,036h,054h,07dh,09ah,04fh,000h,0dfh,04eh,08bh,0e5h	; 7700  V}..P.6T}.O..N..
	defb 0b8h,047h,000h,050h,0e8h,0e1h,070h,08bh,0e5h,046h,03bh,036h,04ch,07dh,076h,0dfh	; 7710  .G.P..p..F.6L}v.
	defb 05dh,05fh,05eh,0c3h,056h,08bh,036h,04ch,07dh,0b9h,006h,000h,0d3h,0e6h,0a1h,052h	; 7720  ]_^.V.6L}......R
	defb 07dh,003h,0c6h,005h,040h,000h,03bh,006h,058h,07dh,073h,043h,083h,006h,052h,07dh	; 7730  }...@...X}sC..R}
	defb 040h,0a1h,056h,07dh,003h,006h,04ch,07dh,050h,0a1h,054h,07dh,005h,048h,000h,050h	; 7740  @.V}..L}P.T}.H.P
	defb 0ffh,036h,056h,07dh,0ffh,036h,054h,07dh,09ah,064h,000h,0dfh,04eh,083h,0c4h,008h	; 7750  .6V}.6T}.d..N...
	defb 0a1h,056h,07dh,003h,006h,04ch,07dh,050h,0ffh,036h,054h,07dh,09ah,04fh,000h,0dfh	; 7760  .V}..L}P.6T}.O..
	defb 04eh,083h,0c4h,004h,0a1h,052h,07dh,003h,0c6h,050h,0e8h,049h,000h,044h,044h,05eh	; 7770  N....R}..P.I.DD^
	defb 0c3h,083h,03eh,052h,07dh,000h,074h,03dh,083h,02eh,052h,07dh,040h,0a1h,056h,07dh	; 7780  ..>R}.t=..R}@.V}
	defb 003h,006h,04ch,07dh,050h,0a1h,054h,07dh,005h,048h,000h,050h,0ffh,036h,056h,07dh	; 7790  ..L}P.T}.H.P.6V}
	defb 0ffh,036h,054h,07dh,09ah,067h,000h,0dfh,04eh,083h,0c4h,008h,0ffh,036h,056h,07dh	; 77a0  .6T}.g..N....6V}
	defb 0ffh,036h,054h,07dh,09ah,04fh,000h,0dfh,04eh,083h,0c4h,004h,0ffh,036h,052h,07dh	; 77b0  .6T}.O..N....6R}
	defb 0e8h,003h,000h,044h,044h,0c3h,056h,057h,055h,08bh,0ech,083h,0ech,004h,0beh,007h	; 77c0  ...DD.VWU.......
	defb 000h,08bh,0feh,08bh,0c7h,050h,09ah,055h,000h,0dfh,04eh,044h,044h,0ffh,076h,008h	; 77d0  .....P.U..NDD.v.
	defb 0b8h,088h,02dh,050h,0e8h,030h,01eh,083h,0c4h,004h,0c7h,046h,0feh,000h,000h,0e9h	; 77e0  ..-P.0.....F....
	defb 07eh,000h,08bh,046h,008h,003h,046h,0feh,0c4h,01eh,04eh,07dh,003h,0d8h,026h,08ah	; 77f0  ~..F..F...N}..&.
	defb 007h,088h,046h,0fdh,0b4h,000h,03dh,058h,000h,074h,033h,07fh,011h,03dh,041h,000h	; 7800  ..F...=X.t3..=A.
	defb 074h,02ch,03dh,053h,000h,074h,02ch,03dh,055h,000h,074h,01dh,0ebh,02fh,03dh,064h	; 7810  t,=S.t,=U.t../=d
	defb 000h,074h,025h,03dh,075h,000h,074h,007h,03dh,0a5h,000h,074h,007h,0ebh,01eh,0beh	; 7820  .t%=u.t.=..t....
	defb 006h,000h,0ebh,01ch,0beh,005h,000h,0ebh,017h,0beh,00eh,000h,0ebh,012h,0beh,01ah	; 7830  ................
	defb 000h,0ebh,00dh,0beh,002h,000h,0ebh,008h,0beh,004h,000h,0ebh,003h,0beh,007h,000h	; 7840  ................
	defb 03bh,0feh,074h,00ch,08bh,0feh,08bh,0c7h,050h,09ah,055h,000h,0dfh,04eh,044h,044h	; 7850  ..t.....P.U..NDD
	defb 08ah,046h,0fdh,0b4h,000h,050h,09ah,05eh,000h,0dfh,04eh,044h,044h,0ffh,046h,0feh	; 7860  .F...P.^..NDD.F.
	defb 083h,07eh,0feh,040h,073h,003h,0e9h,079h,0ffh,08bh,0e5h,05dh,05fh,05eh,0c3h,055h	; 7870  .~.@s..y...]_^.U
	defb 08bh,0ech,0ffh,076h,006h,0ffh,076h,004h,09ah,0a6h,000h,0dfh,04eh,08bh,0e5h,0b8h	; 7880  ...v..v.....N...
	defb 007h,000h,050h,09ah,055h,000h,0dfh,04eh,08bh,0e5h,0b8h,05bh,000h,050h,09ah,05eh	; 7890  ..P.U..N...[.P.^
	defb 000h,0dfh,04eh,08bh,0e5h,0ffh,076h,00ah,09ah,055h,000h,0dfh,04eh,08bh,0e5h,08ah	; 78a0  ..N...v..U..N...
	defb 046h,008h,0b4h,000h,050h,09ah,05eh,000h,0dfh,04eh,08bh,0e5h,0b8h,007h,000h,050h	; 78b0  F...P.^..N.....P
	defb 09ah,055h,000h,0dfh,04eh,08bh,0e5h,0b8h,05dh,000h,050h,09ah,05eh,000h,0dfh,04eh	; 78c0  .U..N...].P.^..N
	defb 08bh,0e5h,0ffh,076h,00ch,0e8h,03fh,01dh,08bh,0e5h,05dh,0c3h,083h,03eh,089h,03bh	; 78d0  ...v..?...]..>..
	defb 01eh,076h,00ah,0c6h,006h,0b1h,02ch,00ch,0c6h,006h,0b3h,02ch,016h,0b8h,0b0h,02ch	; 78e0  .v....,....,...,
	defb 050h,09ah,094h,000h,0dfh,04eh,044h,044h,00bh,0c0h,075h,006h,0b8h,001h,000h,0e9h	; 78f0  P....NDD..u.....
	defb 0ddh,000h,0b8h,09bh,02dh,050h,0b8h,006h,000h,050h,0b8h,075h,000h,050h,0b8h,001h	; 7900  ....-P...P.u.P..
	defb 000h,050h,0b8h,005h,000h,050h,0e8h,066h,0ffh,083h,0c4h,00ah,0b8h,0a9h,02dh,050h	; 7910  .P...P.f......-P
	defb 0b8h,005h,000h,050h,0b8h,0a5h,000h,050h,0b8h,002h,000h,050h,0b8h,005h,000h,050h	; 7920  ...P...P...P...P
	defb 0e8h,04ch,0ffh,083h,0c4h,00ah,0b8h,0bbh,02dh,050h,0b8h,01ah,000h,050h,0b8h,058h	; 7930  .L......-P...P.X
	defb 000h,050h,0b8h,003h,000h,050h,0b8h,005h,000h,050h,0e8h,032h,0ffh,083h,0c4h,00ah	; 7940  .P...P...P.2....
	defb 0b8h,0c9h,02dh,050h,0b8h,01ah,000h,050h,0b8h,041h,000h,050h,0b8h,004h,000h,050h	; 7950  ..-P...P.A.P...P
	defb 0b8h,005h,000h,050h,0e8h,018h,0ffh,083h,0c4h,00ah,0b8h,0dfh,02dh,050h,0b8h,002h	; 7960  ...P........-P..
	defb 000h,050h,0b8h,053h,000h,050h,0b8h,005h,000h,050h,050h,0e8h,001h,0ffh,083h,0c4h	; 7970  .P.S.P...PP.....
	defb 00ah,0b8h,0edh,02dh,050h,0b8h,00eh,000h,050h,0b8h,055h,000h,050h,0b8h,006h,000h	; 7980  ...-P...P.U.P...
	defb 050h,0b8h,005h,000h,050h,0e8h,0e7h,0feh,083h,0c4h,00ah,0b8h,008h,000h,050h,0b8h	; 7990  P...P.........P.
	defb 003h,000h,050h,09ah,0a6h,000h,0dfh,04eh,083h,0c4h,004h,0b8h,006h,000h,050h,09ah	; 79a0  ..P....N......P.
	defb 055h,000h,0dfh,04eh,044h,044h,0b8h,010h,002h,050h,0e8h,05ah,01ch,044h,044h,0b8h	; 79b0  U..NDD...P.Z.DD.
	defb 007h,000h,050h,09ah,055h,000h,0dfh,04eh,044h,044h,033h,0c0h,050h,0e8h,05fh,06eh	; 79c0  ..P.U..NDD3.P._n
	defb 044h,044h,0b8h,0b0h,02ch,050h,09ah,097h,000h,0dfh,04eh,044h,044h,033h,0c0h,0c3h	; 79d0  DD..,P....NDD3..
	defb 055h,08bh,0ech,0ffh,076h,004h,0b8h,003h,000h,050h,09ah,0a6h,000h,0dfh,04eh,08bh	; 79e0  U...v....P....N.
	defb 0e5h,0a1h,060h,07dh,040h,050h,083h,07eh,006h,000h,074h,005h,0b8h,00eh,000h,0ebh	; 79f0  ..`}@P.~..t.....

; ======================================================================
; CODIGO 0x7a00..0x7a5d  (93 bytes)
; ======================================================================


final_e7:		; El final del Mundial: el puesto, a cada jugador
	ld a,005h		;7a00
	call pon_sonido_e7		;7a02   ; pon_sonido_e7: Lee el modulo de sonido A
	ld a,080h		;7a05
	call 0a000h		;7a07   ; b03 s_toca: Musica A en el proximo cuadro
	call hueco_e7_7B99		;7a0a   ; hueco_e7_7B99
	call 0d466h		;7a0d   ; b48 sprites_si_c: Enciende los sprites
	ld hl,0c70ch		;7a10   ; 0xC70C J1: nombre, 12 letras
	call di_nombre_e7		;7a13   ; di_nombre_e7: Las doce letras del nombre
	ld a,008h		;7a16
	call di_e7		;7a18   ; di_e7: Un mensaje, letra a letra
	ld a,(0c800h)		;7a1b   ; 0xC800 J1: piloto, 0 a 23
	call puesto_final_e7		;7a1e   ; puesto_final_e7: En que puesto ha acabado el piloto A
	call di_e7		;7a21   ; di_e7: Un mensaje, letra a letra
	call parpadea_e7		;7a24   ; parpadea_e7: Las letras parpadean hasta que aprieten
	ld a,(0c70bh)		;7a27   ; 0xC70B modo: 0 TESTING, 1 GP, 2 GP(VS), 3 demostracion
	dec a			;7a2a
	ret z			;7a2b
	call hueco_e7_7B99		;7a2c   ; hueco_e7_7B99
	ld hl,0c718h		;7a2f   ; 0xC718 J2: nombre
	call di_nombre_e7		;7a32   ; di_nombre_e7: Las doce letras del nombre
	ld a,008h		;7a35
	call di_e7		;7a37   ; di_e7: Un mensaje, letra a letra
	ld a,(0c900h)		;7a3a   ; 0xC900 J2: piloto, 0 a 23
	call puesto_final_e7		;7a3d   ; puesto_final_e7: En que puesto ha acabado el piloto A
	call di_e7		;7a40   ; di_e7: Un mensaje, letra a letra
	call parpadea_e7		;7a43   ; parpadea_e7: Las letras parpadean hasta que aprieten
	call 0d4a4h		;7a46   ; b48 limpia: Una pausa y calla
	ret			;7a49
puesto_final_e7:		; En que puesto ha acabado el piloto A
	ld bc,00800h		;7a4a
	ld hl,0d069h		;7a4d   ; 0xD069 lista para ordenar: piloto y valor
puesto_final2_e7:		; Lo busca
	cp (hl)			;7a50
	jr z,puesto_final3_e7		;7a51   ; puesto_final3_e7: En A
	inc c			;7a53
	inc hl			;7a54
	inc hl			;7a55
	inc hl			;7a56
	djnz puesto_final2_e7		;7a57   ; puesto_final2_e7: Lo busca
	ld c,007h		;7a59
puesto_final3_e7:		; En A
	ld a,c			;7a5b
	ret			;7a5c

; ----------------------------------------------------------------------
; DATOS textos_e7: Ocho puestos y «en la general»
;   0x7a5d..0x7b35  (216 bytes)
DATA_textos_e7:
	defb 0d5h,0b3h,0bch,0aeh,0b3h,0b5h,0d2h,0c3h,0deh,0c4h,0b3h,0a1h,00dh,0bah,0c9h,0c1h	; 7a5d  ................
	defb 0aeh,0b3h,0bch,0c3h,0deh,0b6h,0deh,0ddh,0cah,0deh,0afh,0c3h,021h,000h,032h,0b2h	; 7a6d  ............!.2.
	defb 0b5h,0d2h,0c3h,0deh,0c4h,0b3h,0a1h,00dh,0bah,0ddh,0c4h,0deh,0cah,0a4h,0d5h,0b3h	; 7a7d  ................
	defb 0bch,0aeh,0b3h,0d6h,021h,000h,033h,0b2h,0b5h,0d2h,0c3h,0deh,0c4h,0b3h,0a1h,00dh	; 7a8d  ....!.3.........
	defb 0d3h,0b3h,0bdh,0bah,0bch,0c3h,0deh,0d5h,0b3h,0bch,0aeh,0b3h,0d6h,021h,000h,034h	; 7a9d  .............!.4
	defb 0b2h,0b5h,0d2h,0c3h,0deh,0c4h,0b3h,0a1h,00dh,0bah,0bah,0cfh,0c3h,0deh,0bah,0dah	; 7aad  ................
	defb 0c0h,0c9h,0cah,0bdh,0a5h,0c3h,0a5h,0b7h,0a5h,021h,000h,035h,0b2h,0b5h,0d2h,0c3h	; 7abd  .........!.5....
	defb 0deh,0c4h,0b3h,0a1h,00dh,0b6h,0deh,0ddh,0cah,0deh,0afh,0c0h,0dch,0c8h,021h,000h	; 7acd  ..............!.
	defb 036h,0b2h,0b5h,0d2h,0c3h,0deh,0c4h,0b3h,0a1h,00dh,0cfh,0b1h,0cfh,0b1h,0bch,0deh	; 7add  6...............
	defb 0ach,0c5h,0b2h,03fh,000h,037h,0b2h,0a1h,00dh,0bch,0deh,0b6h,0b2h,0cah,0d3h,0b3h	; 7aed  ...?.7..........
	defb 0bdh,0bah,0bch,0b6h,0deh,0ddh,0cah,0deh,0afh,0c3h,021h,000h,038h,0b2h,0a1h,00dh	; 7afd  ..........!.8...
	defb 0c2h,0cfh,0d8h,0a4h,0bbh,0b2h,0b6h,0b2h,0c8h,0a1h,00dh,0bch,0deh,0b6h,0b2h,0cah	; 7b0d  ................
	defb 0d3h,0b3h,0bdh,0bah,0bch,0b6h,0deh,0ddh,0cah,0deh,0afh,0c3h,021h,000h,0bbh,0ddh	; 7b1d  ............!...
	defb 0a4h,00dh,0bfh,0b3h,0bah,0deh,0b3h,000h	; 7b2d  ........

; ----------------------------------------------------------------------
; DATOS resto_textos_e7: Codigo que nadie alcanza: otra manera de hacer
;   parpadear el texto
;   0x7b35..0x7b4c  (23 bytes)
DATA_resto_textos_e7:
	defb 006h,008h,011h,070h,000h,0cdh,04ch,07bh,0cdh,078h,07ch,011h,077h,007h,0cdh,04ch	; 7b35  ...p..L{.x|.w..L
	defb 07bh,0cdh,078h,07ch,010h,0ech,0c9h	; 7b45

; ======================================================================
; CODIGO 0x7b4c..0x7bd9  (141 bytes)
; ======================================================================


color2_e7:		; El color 2, el de las letras, a DE
	push af			;7b4c
	ld a,002h		;7b4d
	di			;7b4f
	out (099h),a		;7b50
	ld a,090h		;7b52   ; R#16: el color
	out (099h),a		;7b54
	nop			;7b56   ; tiempo
	ld a,e			;7b57
	out (09ah),a		;7b58   ; a la paleta
	nop			;7b5a   ; tiempo
	ld a,d			;7b5b
	out (09ah),a		;7b5c   ; a la paleta
	ei			;7b5e
	pop af			;7b5f
	ret			;7b60
di_e7:		; Un mensaje, letra a letra
	ld de,07a5dh		;7b61
	call mensaje_e7		;7b64   ; mensaje_e7: DE, el mensaje A
	ex de,hl			;7b67   ; cambia DE y HL
	call di_nombre2_e7_7BE3		;7b68   ; di_nombre2_e7_7BE3
	call 0d466h		;7b6b   ; b48 sprites_si_c: Enciende los sprites
	ret			;7b6e
hueco_e7:		; La rejilla de sprites donde se escriben las letras: DE, el sitio
	call papel_borra_e7		;7b6f   ; papel_borra_e7: Colores de los sprites, y sus dibujos en blanco
	ld hl,0a600h		;7b72
	ld c,000h		;7b75
	call 0d279h		;7b77   ; b48 vram_oculta: Escritura en la pagina que no se ve
	ex de,hl			;7b7a   ; cambia DE y HL
hueco_e7_7B7B:
	push hl			;7b7b
	ld b,008h		;7b7c   ; ocho
	call fila_sprites_e7		;7b7e   ; fila_sprites_e7: B sprites seguidos, de 16 en 16 puntos
	pop hl			;7b81
	ld a,07fh		;7b82
	cp c			;7b84
	jr c,hueco_e7_7B8D		;7b85   ; hueco_e7_7B8D
	ld de,01000h		;7b87
	add hl,de			;7b8a
	jr hueco_e7_7B7B		;7b8b   ; hueco_e7_7B7B
hueco_e7_7B8D:
	ld a,0d8h		;7b8d
	out (098h),a		;7b8f   ; a la VRAM
	call 0d44bh		;7b91   ; b48 sprites_estampa: Los dibujos de los sprites en C800, para las letras de encima de la es
	call 0d155h		;7b94   ; b48 cambia_pagina: La que se veia pasa a pintarse, y al reves
	ei			;7b97
	ret			;7b98
hueco_e7_7B99:
	ld de,00800h		;7b99
	ld b,021h		;7b9c
	call hueco_e7		;7b9e   ; hueco_e7: La rejilla de sprites donde se escriben las letras
	exx			;7ba1   ; cambia de registros
	ld de,0c808h		;7ba2   ; 0xC808 J1: velocidad (BCD, alto)
	exx			;7ba5   ; cambia de registros
	ret			;7ba6
papel_borra_e7:		; Colores de los sprites, y sus dibujos en blanco
	ld hl,0a400h		;7ba7
	call 0d279h		;7baa   ; b48 vram_oculta: Escritura en la pagina que no se ve
	ld a,b			;7bad
	ld bc,00200h		;7bae
	call 0d4dch		;7bb1   ; b48 llena_bc: BC veces A
	ld hl,0c800h		;7bb4   ; 0xC800 J1: piloto, 0 a 23
	call 0d294h		;7bb7   ; b48 vram_baja: Escritura en los 64 KB de abajo
	ld bc,00800h		;7bba
	xor a			;7bbd
	call 0d4dch		;7bbe   ; b48 llena_bc: BC veces A
	ret			;7bc1
mensaje_e7:		; DE, el mensaje A
	or a			;7bc2
	ret z			;7bc3   ; nada que hacer
	ld b,a			;7bc4
mensaje2_e7:		; Se salta uno
	ld a,(de)			;7bc5
	inc de			;7bc6
	or a			;7bc7
	jr nz,mensaje2_e7		;7bc8   ; mensaje2_e7: Se salta uno
	djnz mensaje2_e7		;7bca   ; mensaje2_e7: Se salta uno
	ret			;7bcc
di_nombre_e7:		; Las doce letras del nombre
	ld b,00ch		;7bcd   ; doce
di_nombre2_e7:		; Una
	ld a,(hl)			;7bcf
	exx			;7bd0   ; cambia de registros
	call di_letra_e7		;7bd1   ; di_letra_e7: Letra, fin de linea
	exx			;7bd4   ; cambia de registros
	inc hl			;7bd5
	djnz di_nombre2_e7		;7bd6   ; di_nombre2_e7: Una
	ret			;7bd8

; ----------------------------------------------------------------------
; DATOS resto_di_e7: Codigo que nadie alcanza
;   0x7bd9..0x7be3  (10 bytes)
DATA_resto_di_e7:
	defb 07eh,0d9h,0cdh,0f0h,07bh,0d9h,023h,018h,0f7h,0c9h	; 7bd9  ~...{.#...

; ======================================================================
; CODIGO 0x7be3..0x7bef  (12 bytes)
; ======================================================================


di_nombre2_e7_7BE3:
	ld a,(hl)			;7be3
	call parpadea3_e7_7CCB		;7be4   ; parpadea3_e7_7CCB
	exx			;7be7   ; cambia de registros
	call di_letra_e7		;7be8   ; di_letra_e7: Letra, fin de linea
	exx			;7beb   ; cambia de registros
	inc hl			;7bec
	jr di_nombre2_e7_7BE3		;7bed   ; di_nombre2_e7_7BE3

; ----------------------------------------------------------------------
; DATOS resto_e7b2: Lo que hubiera en el sector. Nadie lo lee
;   0x7bef..0x7bf0  (1 bytes)
DATA_resto_e7b2:
	defb 0c9h	; 7bef

; ======================================================================
; CODIGO 0x7bf0..0x7c5f  (111 bytes)
; ======================================================================


di_letra_e7:		; Letra, fin de linea (0D) o final
	cp 00dh		;7bf0   ; ¿fin de linea?
	jp z,linea_nueva_e7		;7bf2   ; linea_nueva_e7: A la linea siguiente
	cp 020h		;7bf5   ; ¿un espacio?
	jr nc,di_letra2_e7		;7bf7   ; di_letra2_e7: Una letra
	pop hl			;7bf9
	exx			;7bfa   ; cambia de registros
	ret			;7bfb
di_letra2_e7:		; Una letra
	ld c,a			;7bfc
	call lee_letra_e7		;7bfd   ; lee_letra_e7: Lee el dibujo de la letra de la VRAM
	ld a,c			;7c00
	cp 0deh		;7c01   ; dakuten
	jr z,di_dakuten_e7		;7c03   ; di_dakuten_e7: El dakuten, 24 bytes antes
	cp 0dfh		;7c05   ; circulito
	jr nz,di_dakuten_e7_7C16		;7c07   ; di_dakuten_e7_7C16
di_dakuten_e7:		; El dakuten, 24 bytes antes
	push de			;7c09
	ld a,e			;7c0a
	sub 018h		;7c0b
	ld e,a			;7c0d
	jr nc,di_dakuten_e7_7C11		;7c0e   ; di_dakuten_e7_7C11
	dec d			;7c10
di_dakuten_e7_7C11:
	call pon_letra_e7		;7c11   ; pon_letra_e7: La escribe en el dibujo del sprite
	pop de			;7c14
	ret			;7c15
di_dakuten_e7_7C16:
	call espera_poco_e7		;7c16   ; espera_poco_e7: Lo que tarda cada letra
	call pon_letra_e7		;7c19   ; pon_letra_e7: La escribe en el dibujo del sprite
	ld a,010h		;7c1c
	add a,e			;7c1e   ; DE + A
	ld e,a			;7c1f
	jr nc,di_normal2_e7		;7c20   ; di_normal2_e7: Vuelve
	inc d			;7c22
di_normal2_e7:		; Vuelve
	ret			;7c23
lee_letra_e7:		; Lee el dibujo de la letra de la VRAM
	ld l,a			;7c24   ; HL = A
	ld h,000h		;7c25
	add hl,hl			;7c27   ; x2
	add hl,hl			;7c28   ; x4
	add hl,hl			;7c29   ; x8
	ld b,008h		;7c2a   ; ocho
	call 0d2ach		;7c2c   ; b48 vram_lee_alta: Lectura de los 64 KB de arriba
	ld hl,0d052h		;7c2f   ; 0xD052 una letra, 8 bytes
lee_letra2_e7:		; Una linea
	in a,(098h)		;7c32   ; de la VRAM
	ld (hl),a			;7c34
	inc hl			;7c35
	djnz lee_letra2_e7		;7c36   ; lee_letra2_e7: Una linea
	ret			;7c38
pon_letra_e7:		; La escribe en el dibujo del sprite
	ld h,d			;7c39
	ld l,e			;7c3a
	or a			;7c3b
	call 0d294h		;7c3c   ; b48 vram_baja: Escritura en los 64 KB de abajo
	ld hl,0d052h		;7c3f   ; 0xD052 una letra, 8 bytes
	ld b,008h		;7c42   ; ocho
pon_letra2_e7:		; Una linea
	ld a,(hl)			;7c44
	inc hl			;7c45
	out (098h),a		;7c46   ; a la VRAM
	djnz pon_letra2_e7		;7c48   ; pon_letra2_e7: Una linea
	ret			;7c4a
fila_sprites_e7:		; B sprites seguidos, de 16 en 16 puntos
	ld a,h			;7c4b
	out (098h),a		;7c4c   ; a la VRAM
	ld a,010h		;7c4e
	add a,l			;7c50
	out (098h),a		;7c51   ; a la VRAM
	ld l,a			;7c53
	ld a,c			;7c54
	out (098h),a		;7c55   ; a la VRAM
	add a,004h		;7c57
	ld c,a			;7c59
	out (098h),a		;7c5a   ; a la VRAM
	djnz fila_sprites_e7		;7c5c   ; fila_sprites_e7: B sprites seguidos, de 16 en 16 puntos
	ret			;7c5e

; ----------------------------------------------------------------------
; DATOS resto_pausa_e7: Una pausa que nadie llama
;   0x7c5f..0x7c6d  (14 bytes)
DATA_resto_pausa_e7:
	defb 00eh,000h,021h,05ah,0d0h,0beh,028h,004h,023h,00ch,018h,0f9h,079h,0c9h	; 7c5f  ..!Z..(.#...y.

; ======================================================================
; CODIGO 0x7c6d..0x7d21  (180 bytes)
; ======================================================================


fila_sprites_e7_7C6D:
	ei			;7c6d
	push bc			;7c6e
	ld b,010h		;7c6f
fila_sprites_e7_7C71:
	call espera_poco2_e7_7C83		;7c71   ; espera_poco2_e7_7C83
	djnz fila_sprites_e7_7C71		;7c74   ; fila_sprites_e7_7C71
	pop bc			;7c76
	ret			;7c77
espera_poco_e7:		; Lo que tarda cada letra
	ei			;7c78
	push bc			;7c79
	ld b,002h		;7c7a
espera_poco2_e7:		; Una vuelta
	call espera_poco2_e7_7C83		;7c7c   ; espera_poco2_e7_7C83
	djnz espera_poco2_e7		;7c7f   ; espera_poco2_e7: Una vuelta
	pop bc			;7c81
	ret			;7c82
espera_poco2_e7_7C83:
	push bc			;7c83
	ld c,01ch		;7c84
espera_vuelta2_e7:		; 256 veces
	ld b,000h		;7c86
espera_vuelta3_e7:		; Tiempo
	push hl			;7c88
	pop hl			;7c89
	djnz espera_vuelta3_e7		;7c8a   ; espera_vuelta3_e7: Tiempo
	dec c			;7c8c
	jr nz,espera_vuelta2_e7		;7c8d   ; espera_vuelta2_e7: 256 veces
	pop bc			;7c8f
	ret			;7c90
espera_uno_e7:		; Un poco
	push bc			;7c91
	ld b,000h		;7c92
espera_uno2_e7:		; Tiempo
	push hl			;7c94
	pop hl			;7c95
	djnz espera_uno2_e7		;7c96   ; espera_uno2_e7: Tiempo
	pop bc			;7c98
	ret			;7c99
parpadea_e7:		; Las letras parpadean hasta que aprieten
	xor a			;7c9a
	ld (0d023h),a		;7c9b   ; 0xD023 semilla del azar
	call fila_sprites_e7_7C6D		;7c9e   ; fila_sprites_e7_7C6D
parpadea2_e7:		; Una vuelta
	call 0c027h		;7ca1   ; b02 r_mando1: Jugador 1 por el mando 1
	ld b,a			;7ca4
	push bc			;7ca5
	ld a,(0d023h)		;7ca6   ; 0xD023 semilla del azar
	inc a			;7ca9
	ld (0d023h),a		;7caa   ; 0xD023 semilla del azar
	ld de,00777h		;7cad
	and 080h		;7cb0   ; el bit 7
	jr z,parpadea3_e7		;7cb2   ; parpadea3_e7: El color que toca
	ld de,00070h		;7cb4
parpadea3_e7:		; El color que toca
	call color2_e7		;7cb7   ; color2_e7: El color 2, el de las letras, a DE
	call espera_uno_e7		;7cba   ; espera_uno_e7: Un poco
	call 0c021h		;7cbd   ; b02 r_teclas1: Jugador 1 por el teclado
	pop bc			;7cc0
	or b			;7cc1
	jr z,parpadea2_e7		;7cc2   ; parpadea2_e7: Una vuelta
	ld de,00777h		;7cc4
	call color2_e7		;7cc7   ; color2_e7: El color 2, el de las letras, a DE
	ret			;7cca
parpadea3_e7_7CCB:
	cp 07bh		;7ccb
	ret c			;7ccd
	cp 0b0h		;7cce
	ret z			;7cd0
	cp 02dh		;7cd1
	ret z			;7cd3
	cp 0deh		;7cd4   ; dakuten
	ret z			;7cd6
	cp 0dfh		;7cd7   ; circulito
	ret z			;7cd9
	cp 0a4h		;7cda
	ret z			;7cdc
	cp 0a1h		;7cdd
	ret z			;7cdf
	cp 0a5h		;7ce0
	ret z			;7ce2
	xor 020h		;7ce3   ; de katakana a hiragana, o al reves
	ret			;7ce5
pon_sonido_e7:		; Lee el modulo de sonido A
	push af			;7ce6
	call calla_e7		;7ce7   ; calla_e7: Calla todo
	pop af			;7cea
	call 0c009h		;7ceb   ; b02 r_lee_a000: Lee el modulo A en 0xA000
	call 0a003h		;7cee   ; b03 s_empieza: Borra las variables y se pone en H.TIMI
	ret			;7cf1
calla_e7:		; Calla todo
	xor a			;7cf2
	call 0a00fh		;7cf3   ; b03 s_motor_no: Calla un motor
	ld a,001h		;7cf6
	call 0a00fh		;7cf8   ; b03 s_motor_no: Calla un motor
	ld a,0ffh		;7cfb
	call 0a000h		;7cfd   ; b03 s_toca: Musica A en el proximo cuadro
	halt			;7d00   ; espera un cuadro
	call 0a006h		;7d01   ; b03 s_fuera: Quita el `jp` de H.TIMI
	ret			;7d04
linea_nueva_e7:		; A la linea siguiente
	ld hl,07d21h		;7d05
linea_nueva2_e7:		; Mira en que linea esta
	push de			;7d08
	ld c,(hl)			;7d09
	inc hl			;7d0a
	ld b,(hl)			;7d0b
	inc hl			;7d0c
	ex de,hl			;7d0d   ; cambia DE y HL
	or a			;7d0e   ; sin acarreo
	sbc hl,bc		;7d0f
	jr c,linea_nueva3_e7		;7d11   ; linea_nueva3_e7: Su principio
	ld a,l			;7d13   ; ¿HL = 0?
	or h			;7d14
	jr z,linea_nueva4_e7		;7d15   ; linea_nueva4_e7: Vuelve
	ex de,hl			;7d17   ; cambia DE y HL
	pop de			;7d18
	jr linea_nueva2_e7		;7d19   ; linea_nueva2_e7: Mira en que linea esta
linea_nueva3_e7:		; Su principio
	ld e,c			;7d1b
	ld d,b			;7d1c
	pop bc			;7d1d
	push de			;7d1e
linea_nueva4_e7:		; Vuelve
	pop de			;7d1f
	ret			;7d20

; ----------------------------------------------------------------------
; DATOS lineas_e7: Donde empieza cada linea
;   0x7d21..0x7d35  (20 bytes)
DATA_lineas_e7:
	defb 008h,0c9h,008h,0cah,008h,0cbh,008h,0cch,008h,0cdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d21  ................
	defb 0ffh,0ffh,0ffh,0ffh	; 7d31

; ----------------------------------------------------------------------
; DATOS resto_e7b3: Lo que hubiera en el sector. Nadie lo lee
;   0x7d35..0x8000  (715 bytes)
DATA_resto_e7b3:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d35  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d45  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d55  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d65  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,01ch,006h,000h,0e5h,0e1h	; 7d75  ................
	defb 010h,0fch,00dh,020h,0f7h,0c1h,0c9h,0c5h,047h,03ah,023h,0d0h,00fh,04fh,0edh,05fh	; 7d85  ... ....G:#..O._
	defb 03dh,0a9h,0b8h,038h,003h,01fh,018h,0fah,032h,023h,0d0h,0c1h,0c9h,03ah,029h,0d0h	; 7d95  =..8....2#...:).
	defb 0b7h,0c0h,0cdh,037h,07ch,021h,05ah,0d0h,011h,069h,0d0h,006h,007h,00eh,018h,07eh	; 7da5  ...7|!Z..i.....~
	defb 023h,012h,013h,079h,03dh,03dh,04fh,0cdh,08ch,07dh,012h,013h,0cdh,08ch,07dh,012h	; 7db5  #..y==O..}....}.
	defb 013h,010h,0ech,006h,007h,0cdh,06bh,07ch,03eh,000h,0cdh,0b0h,07ch,0c9h,009h,006h	; 7dc5  ......k|>...|...
	defb 004h,003h,002h,001h,000h,000h,0fbh,07dh,0fbh,07dh,0fbh,07dh,0fbh,07dh,013h,07eh	; 7dd5  .......}.}.}.}.~
	defb 0fbh,07dh,02bh,07eh,0fbh,07dh,043h,07eh,05bh,07eh,0fbh,07dh,073h,07eh,043h,07eh	; 7de5  .}+~.}C~[~.}s~C~
	defb 0fbh,07dh,073h,07eh,0fbh,07dh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7df5  .}s~.}..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,005h	; 7e05  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,005h,005h	; 7e15  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,005h,000h,000h,005h,000h,000h,000h	; 7e25  ................
	defb 000h,000h,005h,005h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,005h,000h	; 7e35  ................
	defb 000h,000h,000h,000h,005h,000h,000h,000h,000h,000h,000h,000h,005h,000h,000h,000h	; 7e45  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,005h,005h,000h,005h,000h,000h	; 7e55  ................
	defb 000h,000h,005h,005h,000h,005h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e65  ................
	defb 005h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e75  ................
	defb 000h,000h,005h,005h,005h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e85  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e95  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ea5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7eb5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ec5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ed5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ee5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,042h,038h,008h,07dh,0b4h	; 7ef5  ...........B8.}.
	defb 028h,008h,0ebh,0d1h,018h,0edh,059h,050h,0c1h,0d5h,0d1h,0c9h,0c8h,0c8h,088h,0c9h	; 7f05  (.....YP........
	defb 048h,0cah,008h,0cbh,0c8h,0cbh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f15  H...............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f25  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f35  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f45  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f55  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f65  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f75  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,01ch,000h,000h,003h,0c0h	; 7f85  ................
	defb 0f0h,038h,01ch,00ch,00eh,006h,006h,006h,006h,00ch,00ch,018h,030h,060h,080h,021h	; 7f95  .8..........0`.!
	defb 0b0h,07fh,0d5h,04eh,023h,046h,023h,0ebh,0b7h,0edh,042h,038h,008h,07dh,0b4h,028h	; 7fa5  ...N#F#...B8.}.(
	defb 008h,0ebh,0d1h,018h,0edh,059h,050h,0c1h,0d5h,0d1h,0c9h,0c8h,0c8h,088h,0c9h,048h	; 7fb5  .....YP........H
	defb 0cah,008h,0cbh,0c8h,0cbh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fc5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fd5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fe5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ff5  ...........
