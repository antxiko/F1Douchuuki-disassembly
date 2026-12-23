; ==========================================================================
; F1 Douchuuki - Namcot (1990) - MSX2 - disquete - 19: estampa 3, segunda mitad
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x06000


; ----------------------------------------------------------------------
; DATOS resto_e3b1: Lo que hubiera en el sector. Nadie lo lee
;   0x6000..0x7a00  (6656 bytes)
DATA_resto_e3b1:
	defb 002h,0ebh,00ch,081h,0c4h,092h,002h,05dh,0c3h,081h,0c4h,092h,002h,05dh,0c3h,08bh	; 6000  .......].....]..
	defb 0b6h,098h,002h,003h,076h,002h,08ah,004h,030h,0e4h,089h,046h,002h,083h,03eh,00eh	; 6010  ....v...0..F..>.
	defb 01fh,000h,074h,00bh,050h,0e8h,042h,003h,08bh,0e5h,0a3h,074h,019h,0ebh,008h,0ffh	; 6020  ..t.P.B....t....
	defb 076h,002h,0e8h,014h,059h,08bh,0e5h,08bh,046h,002h,0a3h,0e2h,01ah,081h,0c4h,092h	; 6030  v...Y...F.......
	defb 002h,05dh,0c3h,0ffh,046h,004h,0e9h,012h,0ffh,055h,08bh,0ech,0c7h,006h,00eh,01fh	; 6040  .]..F....U......
	defb 002h,000h,0c7h,006h,072h,019h,001h,000h,0e8h,01ch,000h,05dh,0c3h,055h,083h,0ech	; 6050  ....r......].U..
	defb 00ah,08bh,0ech,0c7h,006h,00eh,01fh,001h,000h,0c7h,006h,072h,019h,002h,000h,0e8h	; 6060  ...........r....
	defb 005h,000h,083h,0c4h,00ah,05dh,0c3h,055h,083h,0ech,008h,08bh,0ech,0e8h,026h,070h	; 6070  .....].U......&p
	defb 0e8h,0f5h,001h,033h,0c0h,089h,046h,006h,0a3h,0ech,017h,0e8h,012h,041h,0a3h,04ch	; 6080  ...3..F......A.L
	defb 01fh,083h,03eh,040h,01fh,000h,075h,016h,08bh,046h,006h,03dh,02ch,001h,07dh,003h	; 6090  ..>@..u..F.=,.}.
	defb 0ffh,046h,006h,083h,07eh,006h,003h,075h,0e2h,0e8h,0bch,058h,0ebh,0ddh,0c7h,046h	; 60a0  .F..~..u...X...F
	defb 006h,000h,000h,0e8h,079h,059h,085h,0c0h,075h,0d1h,083h,03eh,00eh,01fh,004h,075h	; 60b0  ....yY..u..>...u
	defb 003h,0e8h,039h,03dh,083h,03eh,040h,01fh,003h,075h,015h,0ffh,036h,040h,01fh,0e8h	; 60c0  ..9=.>@..u..6@..
	defb 032h,002h,08bh,0e5h,085h,0c0h,075h,003h,0e9h,075h,001h,083h,0c4h,008h,05dh,0c3h	; 60d0  2.....u..u....].
	defb 083h,03eh,040h,01fh,001h,074h,003h,0e9h,045h,001h,083h,03eh,04ch,01fh,00dh,075h	; 60e0  .>@..t..E..>L..u
	defb 05ah,083h,03eh,00eh,01fh,001h,075h,026h,0a1h,0f0h,01eh,005h,018h,000h,0bbh,074h	; 60f0  Z.>...u&.......t
	defb 03dh,053h,0bbh,0c1h,000h,053h,050h,0e8h,0e2h,03eh,08bh,0e5h,0c7h,006h,00eh,01fh	; 6100  =S...SP..>......
	defb 004h,000h,0a1h,0c6h,01eh,0a3h,0c4h,01eh,0e8h,0d3h,047h,0e9h,032h,001h,083h,03eh	; 6110  ..........G.2..>
	defb 00eh,01fh,004h,075h,02dh,0a1h,0f0h,01eh,005h,018h,000h,0bbh,077h,03dh,053h,0bbh	; 6120  ...u-.......w=S.
	defb 0c1h,000h,053h,050h,0e8h,0b5h,03eh,08bh,0e5h,0c7h,006h,00eh,01fh,001h,000h,0a1h	; 6130  ..SP..>.........
	defb 0c6h,01eh,0a3h,0c4h,01eh,0e8h,0a6h,047h,0e9h,005h,001h,083h,03eh,04ch,01fh,020h	; 6140  .......G....>L.
	defb 073h,015h,0ffh,036h,040h,01fh,0e8h,0abh,001h,08bh,0e5h,085h,0c0h,075h,003h,0e9h	; 6150  s..6@........u..
	defb 0eeh,000h,083h,0c4h,008h,05dh,0c3h,083h,03eh,04ch,01fh,020h,075h,03bh,083h,03eh	; 6160  .....]..>L. u..>
	defb 00eh,01fh,001h,075h,006h,0e8h,0afh,09fh,0e9h,0d5h,000h,083h,03eh,00eh,01fh,004h	; 6170  ...u........>...
	defb 075h,00fh,0e8h,0a2h,09fh,0a1h,03eh,019h,0a3h,0c4h,01eh,0e8h,060h,047h,0e9h,0bfh	; 6180  u.....>.....`G..
	defb 000h,0a1h,0bch,01eh,03bh,006h,010h,01fh,077h,003h,0e9h,0b3h,000h,0b8h,020h,000h	; 6190  ........w..... .
	defb 050h,0e8h,085h,0cch,08bh,0e5h,0e9h,0a7h,000h,083h,03eh,00eh,01fh,001h,075h,077h	; 61a0  P.........>...uw
	defb 083h,03eh,010h,01fh,000h,076h,070h,0a1h,010h,01fh,03bh,006h,0bch,01eh,073h,067h	; 61b0  .>...vp.......sg
	defb 0e8h,051h,038h,085h,0c0h,074h,060h,0a1h,04ch,01fh,02dh,061h,000h,0bbh,060h,000h	; 61c0  .Q8..t`.L.-a..`.
	defb 0f7h,0ebh,08bh,0f0h,082h,0bch,033h,007h,000h,074h,03bh,0a1h,04ch,01fh,0bbh,02dh	; 61d0  ......3..t..L..-
	defb 000h,053h,089h,046h,002h,0e8h,094h,066h,08bh,0e5h,0e8h,08dh,0c5h,085h,0c0h,074h	; 61e0  .S.F...f.......t
	defb 00ah,0ffh,076h,002h,0e8h,02dh,049h,08bh,0e5h,0ebh,024h,0b8h,07ah,03dh,050h,0e8h	; 61f0  ..v..-I...$.z=P.
	defb 05ch,0dah,08bh,0e5h,085h,0c0h,089h,046h,002h,078h,014h,005h,061h,000h,050h,0e8h	; 6200  \......F.x..a.P.
	defb 012h,049h,08bh,0e5h,0ebh,009h,0ffh,036h,04ch,01fh,0e8h,007h,049h,08bh,0e5h,0e8h	; 6210  .I.....6L...I...
	defb 0c4h,001h,083h,0c4h,008h,05dh,0c3h,0e8h,0a8h,001h,083h,0c4h,008h,05dh,0c3h,083h	; 6220  .....].......]..
	defb 03eh,040h,01fh,002h,075h,008h,0e8h,099h,001h,083h,0c4h,008h,05dh,0c3h,0ffh,036h	; 6230  >@..u.......]..6
	defb 040h,01fh,0e8h,0bfh,000h,08bh,0e5h,085h,0c0h,074h,005h,083h,0c4h,008h,05dh,0c3h	; 6240  @........t....].
	defb 083h,03eh,00eh,01fh,000h,075h,005h,083h,0c4h,008h,05dh,0c3h,0e8h,06eh,065h,083h	; 6250  .>...u....]..ne.
	defb 03eh,048h,01fh,001h,074h,003h,0e9h,022h,0feh,0a1h,04ah,01fh,0c7h,006h,048h,01fh	; 6260  >H..t.."..J...H.
	defb 000h,000h,0a3h,040h,01fh,0e9h,019h,0feh,055h,083h,0ech,004h,08bh,0ech,0a1h,00eh	; 6270  ...@....U.......
	defb 01fh,03dh,001h,000h,074h,005h,03dh,004h,000h,075h,018h,0a1h,0bch,01eh,08bh,01eh	; 6280  .=..t.=..u......
	defb 0c4h,01eh,08bh,00eh,0c6h,01eh,0a3h,010h,01fh,089h,00eh,024h,01fh,089h,01eh,022h	; 6290  ...........$..."
	defb 01fh,0ebh,010h,0a1h,0bah,01eh,033h,0dbh,0a3h,010h,01fh,089h,01eh,022h,01fh,089h	; 62a0  ......3......"..
	defb 01eh,024h,01fh,0a1h,0c2h,01eh,08bh,01eh,0d6h,01eh,08bh,00eh,0d8h,01eh,08bh,016h	; 62b0  .$..............
	defb 010h,01fh,02bh,016h,0b6h,01eh,0a3h,016h,01fh,0a1h,010h,01fh,02bh,006h,0bah,01eh	; 62c0  ..+.........+...
	defb 0a3h,01ah,01fh,0a1h,0beh,01eh,0a3h,01ch,01fh,0a1h,0d2h,01eh,0a3h,01eh,01fh,0a1h	; 62d0  ................
	defb 0d4h,01eh,0a3h,020h,01fh,0a1h,0b8h,01eh,02bh,006h,010h,01fh,0a3h,02ch,01fh,089h	; 62e0  ... ....+....,..
	defb 00eh,028h,01fh,089h,016h,02ah,01fh,089h,016h,018h,01fh,089h,01eh,026h,01fh,083h	; 62f0  .(...*.......&..
	defb 0c4h,004h,05dh,0c3h,055h,083h,0ech,006h,08bh,0ech,083h,07eh,00ah,001h,075h,00eh	; 6300  ..].U......~..u.
	defb 0a1h,04ch,01fh,08bh,0f0h,08ah,084h,04fh,014h,088h,046h,004h,0ebh,03ch,083h,07eh	; 6310  .L.....O..F..<.~
	defb 00ah,003h,075h,00eh,0a1h,04ch,01fh,08bh,0f0h,08ah,084h,06fh,014h,088h,046h,004h	; 6320  ..u..L.....o..F.
	defb 0ebh,028h,083h,07eh,00ah,004h,075h,008h,0a1h,04ch,01fh,088h,046h,004h,0ebh,01ah	; 6330  .(.~..u..L..F...
	defb 083h,07eh,00ah,005h,075h,00ah,0e8h,0abh,0deh,033h,0c0h,083h,0c4h,006h,05dh,0c3h	; 6340  .~..u....3....].
	defb 0e8h,04eh,0ebh,033h,0c0h,083h,0c4h,006h,05dh,0c3h,08ah,046h,004h,030h,0e4h,050h	; 6350  .N.3....]..F.0.P
	defb 0e8h,007h,000h,08bh,0e5h,083h,0c4h,006h,05dh,0c3h,055h,083h,0ech,004h,08bh,0ech	; 6360  ........].U.....
	defb 08bh,076h,008h,08ah,084h,064h,030h,030h,0e4h,089h,046h,002h,025h,004h,000h,074h	; 6370  .v...d00..F.%..t
	defb 00bh,0e8h,062h,000h,0b8h,001h,000h,083h,0c4h,004h,05dh,0c3h,08bh,046h,002h,025h	; 6380  ..b.......]..F.%
	defb 008h,000h,074h,002h,0ebh,022h,08bh,046h,002h,023h,006h,072h,019h,074h,016h,0c7h	; 6390  ..t..".F.#.r.t..
	defb 006h,074h,019h,000h,000h,0ffh,076h,008h,0e8h,09eh,055h,08bh,0e5h,0a1h,074h,019h	; 63a0  .t....v...U...t.
	defb 083h,0c4h,004h,05dh,0c3h,0e8h,02eh,000h,0c7h,006h,04ah,01fh,004h,000h,08bh,046h	; 63b0  ...]......J....F
	defb 008h,0bbh,001h,000h,0a3h,04ch,01fh,089h,01eh,048h,01fh,08bh,0c3h,083h,0c4h,004h	; 63c0  .....L...H......
	defb 05dh,0c3h,055h,08bh,0ech,0a1h,040h,01fh,0c7h,006h,048h,01fh,001h,000h,0a3h,04ah	; 63d0  ].U...@...H....J
	defb 01fh,0e8h,002h,000h,05dh,0c3h,055h,08bh,0ech,083h,03eh,00eh,01fh,000h,074h,00eh	; 63e0  ....].U...>...t.
	defb 033h,0c0h,0a3h,062h,019h,0a3h,00eh,01fh,0e8h,030h,065h,0e8h,0f0h,044h,05dh,0c3h	; 63f0  3..b.....0e..D].
	defb 055h,083h,0ech,006h,08bh,0ech,083h,03eh,0ech,017h,000h,075h,005h,083h,0c4h,006h	; 6400  U......>...u....
	defb 05dh,0c3h,033h,0c0h,050h,0ffh,036h,0eeh,017h,0ffh,036h,0ach,01eh,0e8h,0d0h,0edh	; 6410  ].3.P.6...6.....
	defb 08bh,0e5h,0e8h,0a8h,063h,0a1h,0b6h,01eh,089h,046h,004h,0a1h,0bah,01eh,02bh,006h	; 6420  ....c....F....+.
	defb 0b6h,01eh,03bh,006h,0f6h,017h,07dh,019h,0e8h,002h,098h,0e8h,08fh,063h,0a1h,0b6h	; 6430  ......}......c..
	defb 01eh,03bh,046h,004h,074h,0e5h,0c7h,006h,0ech,017h,000h,000h,083h,0c4h,006h,05dh	; 6440  ..F.t..........]
	defb 0c3h,0a1h,0f2h,017h,08bh,01eh,0f4h,017h,08bh,00eh,0f8h,017h,08bh,016h,0bah,01eh	; 6450  ................
	defb 003h,0d1h,0a3h,0c4h,01eh,089h,016h,0bch,01eh,089h,01eh,0c6h,01eh,0e8h,00fh,09dh	; 6460  ................
	defb 083h,03eh,0ech,017h,001h,075h,018h,083h,03eh,062h,019h,000h,074h,011h,0a1h,062h	; 6470  .>...u..>b..t..b
	defb 019h,0a3h,00eh,01fh,0e8h,0b2h,000h,0c7h,006h,062h,019h,000h,000h,0ebh,05ch,083h	; 6480  .........b....\.
	defb 03eh,0ech,017h,003h,075h,005h,0e8h,0ech,0d2h,0ebh,050h,083h,03eh,0ech,017h,004h	; 6490  >...u.....P.>...
	defb 075h,005h,0e8h,054h,0d3h,0ebh,044h,083h,03eh,0ech,017h,002h,075h,01ah,083h,03eh	; 64a0  u..T..D.>...u..>
	defb 086h,019h,001h,075h,00eh,0a0h,03ah,01fh,030h,0e4h,085h,0c0h,075h,02dh,0e8h,0c8h	; 64b0  ...u..:.0...u-..
	defb 00ch,0ebh,028h,0e8h,0f5h,008h,0ebh,023h,083h,03eh,0ech,017h,014h,075h,01ch,0c7h	; 64c0  ..(....#.>...u..
	defb 046h,002h,000h,000h,08bh,046h,002h,03bh,006h,0eah,01ah,07dh,008h,0e8h,0a5h,0d2h	; 64d0  F....F.....}....
	defb 0ffh,046h,002h,0ebh,0efh,0c7h,006h,0eah,01ah,000h,000h,0c7h,006h,0ech,017h,000h	; 64e0  .F..............
	defb 000h,083h,0c4h,006h,05dh,0c3h,055h,083h,0ech,002h,08bh,0ech,08bh,046h,006h,08bh	; 64f0  ....].U......F..
	defb 01eh,0d6h,01eh,08bh,00eh,0d8h,01eh,08bh,016h,0c4h,01eh,0a3h,0ech,017h,0a1h,0c6h	; 6500  ................
	defb 01eh,0a3h,0f4h,017h,0a1h,0bah,01eh,02bh,006h,0b6h,01eh,0a3h,0f6h,017h,0a1h,0bch	; 6510  .......+........
	defb 01eh,02bh,006h,0bah,01eh,0a3h,0f8h,017h,089h,00eh,0f0h,017h,089h,016h,0f2h,017h	; 6520  .+..............
	defb 089h,01eh,0eeh,017h,083h,0c4h,002h,05dh,0c3h,055h,083h,0ech,002h,08bh,0ech,083h	; 6530  .......].U......
	defb 03eh,00eh,01fh,004h,075h,00bh,0b8h,001h,000h,050h,0e8h,04eh,000h,08bh,0e5h,0ebh	; 6540  >...u....P.N....
	defb 01fh,0c6h,006h,091h,03dh,000h,08bh,006h,042h,03eh,050h,0e8h,09eh,001h,08bh,0e5h	; 6550  ....=...B>P.....
	defb 082h,03eh,091h,03dh,000h,074h,009h,0b8h,002h,000h,050h,0e8h,088h,0ffh,08bh,0e5h	; 6560  .>.=.t....P.....
	defb 083h,0c4h,002h,05dh,0c3h,055h,083h,0ech,002h,08bh,0ech,083h,03eh,00eh,01fh,004h	; 6570  ...].U......>...
	defb 075h,00ah,033h,0c0h,050h,0e8h,013h,000h,08bh,0e5h,0ebh,00ah,08bh,006h,044h,03eh	; 6580  u.3.P.........D>
	defb 050h,0e8h,068h,001h,08bh,0e5h,083h,0c4h,002h,05dh,0c3h,055h,081h,0ech,014h,002h	; 6590  P.h......].U....
	defb 08bh,0ech,0a1h,0c4h,01eh,089h,086h,012h,002h,0e8h,03ah,0feh,0a1h,024h,01fh,08bh	; 65a0  ..........:..$..
	defb 09eh,012h,002h,03bh,0d8h,076h,009h,0a1h,0bch,01eh,03bh,006h,010h,01fh,077h,006h	; 65b0  .....v........w.
	defb 081h,0c4h,014h,002h,05dh,0c3h,0e8h,0e2h,000h,08ah,01eh,066h,016h,030h,0ffh,053h	; 65c0  ....]......f.0.S
	defb 089h,046h,00ah,0e8h,085h,046h,08bh,0e5h,08bh,05eh,00ah,043h,08bh,00eh,024h,01fh	; 65d0  .F...F...^.C..$.
	defb 08bh,096h,012h,002h,02bh,0d1h,089h,046h,002h,08bh,0c3h,089h,046h,00ah,0f7h,0e2h	; 65e0  ....+..F....F...
	defb 0b1h,00ah,0d3h,0e8h,08bh,05eh,002h,03bh,0d8h,073h,00ch,0e8h,00ah,004h,0b8h,0ffh	; 65f0  .....^...s......
	defb 0ffh,081h,0c4h,014h,002h,05dh,0c3h,033h,0c0h,050h,033h,0c0h,050h,033h,0dbh,053h	; 6600  .....].3.P3.P3.S
	defb 0ffh,036h,084h,01eh,0e8h,051h,047h,08bh,0e5h,033h,0c0h,050h,08dh,046h,012h,050h	; 6610  .6...QG..3.P.F.P
	defb 0ffh,036h,084h,01eh,0e8h,07eh,047h,08bh,0e5h,0c7h,046h,00ch,000h,000h,08bh,046h	; 6620  .6...~G...F....F
	defb 00ch,03bh,046h,00ah,07dh,064h,0a1h,0bah,01eh,089h,046h,010h,0a1h,0b8h,01eh,08bh	; 6630  ..F.}d....F.....
	defb 05eh,010h,03bh,0d8h,073h,04ch,08bh,046h,00ch,03bh,046h,00ah,07dh,044h,0ffh,0b6h	; 6640  ^...sL.F..F.}D..
	defb 018h,002h,08dh,046h,012h,050h,0ffh,0b6h,012h,002h,0ffh,036h,024h,01fh,08dh,046h	; 6650  ...F.P.....6$..F
	defb 010h,050h,0e8h,0b9h,044h,08bh,0e5h,089h,046h,00eh,083h,0beh,018h,002h,000h,074h	; 6660  .P..D...F......t
	defb 009h,085h,0c0h,074h,005h,0c6h,006h,0deh,01eh,001h,0ffh,076h,00eh,08dh,046h,012h	; 6670  ...t.......v..F.
	defb 050h,0ffh,036h,084h,01eh,0e8h,01dh,047h,08bh,0e5h,0ffh,046h,010h,0ffh,046h,00ch	; 6680  P.6....G...F..F.
	defb 0ebh,0aah,0e8h,065h,0cch,0e8h,035h,061h,0ebh,094h,0c6h,006h,03ah,01fh,001h,0c7h	; 6690  ...e..5a....:...
	defb 006h,0ech,017h,000h,000h,081h,0c4h,014h,002h,05dh,0c3h,055h,083h,0ech,004h,08bh	; 66a0  .........].U....
	defb 0ech,0c7h,006h,00eh,01fh,003h,000h,0b8h,0ffh,0ffh,0c7h,046h,002h,000h,000h,0a3h	; 66b0  ...........F....
	defb 034h,01bh,0a3h,036h,01bh,0a1h,0bah,01eh,03bh,006h,010h,01fh,076h,00bh,0e8h,097h	; 66c0  4..6........v...
	defb 094h,0e8h,0f9h,060h,0ffh,046h,002h,0ebh,0ech,0a1h,010h,01fh,08bh,01eh,024h,01fh	; 66d0  ...`.F........$.
	defb 0a3h,0bch,01eh,089h,01eh,0c4h,01eh,089h,01eh,0c6h,01eh,0e8h,091h,09ah,0c7h,006h	; 66e0  ................
	defb 00eh,01fh,000h,000h,08bh,046h,002h,083h,0c4h,004h,05dh,0c3h,055h,083h,0ech,006h	; 66f0  .....F....].U...
	defb 08bh,0ech,083h,03eh,00eh,01fh,002h,075h,03bh,0a1h,0c4h,01eh,08bh,01eh,0c6h,01eh	; 6700  ...>...u........
	defb 089h,046h,002h,089h,05eh,004h,0e8h,0f6h,099h,0ffh,056h,00ah,0c6h,006h,03ch,019h	; 6710  .F..^.....V...<.
	defb 001h,0a1h,0c6h,01eh,03bh,046h,004h,07dh,00bh,0c7h,006h,00ah,01fh,000h,000h,0e8h	; 6720  .....F.}........
	defb 0c4h,08dh,0ebh,0edh,08bh,046h,002h,0c6h,006h,03ch,019h,000h,0a3h,0c4h,01eh,0e8h	; 6730  .....F...<......
	defb 0b2h,041h,0ebh,003h,0ffh,056h,00ah,083h,0c4h,006h,05dh,0c3h,055h,083h,0ech,020h	; 6740  .A...V....].U..
	defb 08bh,0ech,083h,03eh,00eh,01fh,000h,075h,005h,083h,0c4h,020h,05dh,0c3h,0a1h,026h	; 6750  ...>...u... ]..&
	defb 01fh,03bh,006h,0d6h,01eh,074h,020h,0a1h,0b8h,01eh,02bh,006h,0bch,01eh,08bh,01eh	; 6760  .....t ...+.....
	defb 02ah,01fh,003h,0d8h,081h,0fbh,010h,004h,076h,00dh,033h,0c0h,050h,0e8h,0fch,060h	; 6770  *.......v.3.P..`
	defb 08bh,0e5h,083h,0c4h,020h,05dh,0c3h,0a1h,00eh,01fh,0a3h,086h,019h,048h,075h,00eh	; 6780  .... ].......Hu.
	defb 0a1h,084h,01eh,0bbh,019h,003h,089h,046h,00eh,089h,05eh,01ch,0ebh,00ch,0a1h,072h	; 6790  .......F..^....r
	defb 01eh,0bbh,019h,001h,089h,046h,00eh,089h,05eh,01ch,083h,03eh,010h,01fh,000h,074h	; 67a0  .....F..^..>...t
	defb 003h,0e9h,065h,001h,0b8h,001h,000h,050h,0ffh,076h,00eh,0e8h,073h,002h,08bh,0e5h	; 67b0  ..e....P.v..s...
	defb 085h,0c0h,079h,005h,083h,0c4h,020h,05dh,0c3h,0c6h,006h,091h,03dh,001h,0a1h,0bch	; 67c0  ..y... ]....=...
	defb 01eh,02bh,006h,032h,01bh,08bh,01eh,0b4h,01eh,02bh,01eh,0bch,01eh,053h,0ffh,036h	; 67d0  .+.2.....+...S.6
	defb 0bch,01eh,0ffh,036h,032h,01bh,089h,046h,006h,0e8h,074h,03dh,08bh,0e5h,08bh,046h	; 67e0  ...62..F..t=...F
	defb 006h,029h,006h,0b4h,01eh,029h,006h,0bch,01eh,083h,03eh,014h,01fh,000h,075h,04bh	; 67f0  .)...)....>...uK
	defb 083h,03eh,0cah,01eh,000h,07eh,044h,0a1h,0ach,01eh,00dh,080h,000h,08bh,01eh,0cah	; 6800  .>...~D.........
	defb 01eh,04bh,053h,050h,0e8h,01ah,034h,08bh,0e5h,0ffh,036h,015h,000h,050h,089h,046h	; 6810  .KSP..4...6..P.F
	defb 00ch,0e8h,0a8h,056h,08bh,0e5h,0ffh,00eh,0cah,01eh,0b8h,060h,000h,050h,0ffh,076h	; 6820  ...V.......`.P.v
	defb 00ch,0e8h,0e7h,033h,08bh,0e5h,0a1h,0e2h,01eh,029h,006h,0ceh,01eh,0a1h,0e4h,01eh	; 6830  ...3.....)......
	defb 029h,006h,0d0h,01eh,0c7h,046h,006h,000h,008h,0ebh,014h,083h,03eh,014h,01fh,000h	; 6840  )....F......>...
	defb 075h,007h,0c7h,046h,006h,000h,000h,0ebh,006h,0a1h,014h,01fh,089h,046h,006h,0a1h	; 6850  u..F.........F..
	defb 0b4h,01eh,02bh,006h,032h,01bh,03dh,000h,010h,076h,003h,0e8h,00bh,054h,0a1h,0b4h	; 6860  ..+.2.=..v...T..
	defb 01eh,08bh,05eh,006h,003h,0d8h,02bh,006h,032h,01bh,050h,0ffh,036h,0b4h,01eh,053h	; 6870  ..^...+.2.P.6..S
	defb 0e8h,0e3h,03ch,08bh,0e5h,0ffh,076h,006h,0ffh,036h,015h,000h,0ffh,036h,032h,01bh	; 6880  ..<...v..6...62.
	defb 0e8h,0cdh,03ch,08bh,0e5h,08bh,046h,006h,08bh,01eh,0b4h,01eh,003h,0d8h,001h,006h	; 6890  ..<...F.........
	defb 0bch,01eh,03dh,0b0h,004h,089h,01eh,0b4h,01eh,073h,010h,02bh,01eh,032h,01bh,081h	; 68a0  ..=......s.+.2..
	defb 0fbh,0e8h,013h,076h,003h,0e8h,0c1h,053h,0e8h,03dh,054h,0a1h,0bch,01eh,02bh,006h	; 68b0  ...v...S.=T...+.
	defb 018h,01fh,08bh,01eh,0bch,01eh,02bh,01eh,01ah,01fh,08bh,00eh,022h,01fh,08bh,016h	; 68c0  ......+....."...
	defb 024h,01fh,0a3h,0b6h,01eh,0a1h,026h,01fh,0a3h,0d6h,01eh,0a1h,028h,01fh,0ffh,036h	; 68d0  $.....&.....(..6
	defb 0bch,01eh,0a3h,0d8h,01eh,0b8h,001h,000h,050h,089h,00eh,0c4h,01eh,089h,016h,0c6h	; 68e0  ........P.......
	defb 01eh,089h,01eh,0bah,01eh,0e8h,074h,03ch,08bh,0e5h,0ffh,036h,016h,01fh,0e8h,0d1h	; 68f0  ......t<...6....
	defb 0e7h,08bh,0e5h,0c7h,006h,0c8h,01eh,000h,000h,0c6h,006h,0deh,01eh,001h,0b8h,002h	; 6900  ................
	defb 000h,050h,0e8h,060h,004h,08bh,0e5h,0ebh,049h,0a1h,0bch,01eh,03bh,006h,010h,01fh	; 6910  .P.`....I.......
	defb 076h,02ah,0b8h,001h,000h,050h,0ffh,076h,01ch,0ffh,076h,00eh,0e8h,045h,002h,08bh	; 6920  v*...P.v..v..E..
	defb 0e5h,085h,0c0h,089h,046h,012h,079h,005h,083h,0c4h,020h,05dh,0c3h,0c6h,006h,091h	; 6930  ....F.y... ]....
	defb 03dh,001h,0ffh,076h,012h,0e8h,02dh,004h,08bh,0e5h,0ebh,016h,033h,0c0h,0c7h,006h	; 6940  =..v..-.....3...
	defb 0ech,017h,000h,000h,033h,0dbh,053h,0a3h,02eh,01fh,0a3h,034h,01fh,0e8h,015h,004h	; 6950  ....3.S....4....
	defb 08bh,0e5h,083h,0c4h,020h,05dh,0c3h,055h,083h,0ech,01ah,08bh,0ech,083h,03eh,00eh	; 6960  .... ].U......>.
	defb 01fh,000h,075h,005h,083h,0c4h,01ah,05dh,0c3h,0c7h,006h,0ech,017h,000h,000h,083h	; 6970  ..u....]........
	defb 03eh,00eh,01fh,001h,075h,00eh,0a1h,084h,01eh,0bbh,019h,003h,089h,046h,00ah,089h	; 6980  >...u........F..
	defb 05eh,016h,0ebh,00ch,0a1h,072h,01eh,0bbh,019h,001h,089h,046h,00ah,089h,05eh,016h	; 6990  ^....r.....F..^.
	defb 083h,03eh,010h,01fh,000h,075h,01fh,033h,0c0h,050h,0ffh,076h,00ah,0e8h,081h,000h	; 69a0  .>...u.3.P.v....
	defb 08bh,0e5h,085h,0c0h,079h,005h,083h,0c4h,01ah,05dh,0c3h,0b8h,002h,000h,050h,0e8h	; 69b0  ....y....]....P.
	defb 0b3h,003h,08bh,0e5h,0ebh,03dh,0a1h,0bch,01eh,03bh,006h,010h,01fh,076h,024h,033h	; 69c0  .....=.......v$3
	defb 0c0h,050h,0ffh,076h,016h,0ffh,076h,00ah,0e8h,099h,001h,08bh,0e5h,085h,0c0h,089h	; 69d0  .P.v..v.........
	defb 046h,00ch,079h,005h,083h,0c4h,01ah,05dh,0c3h,0ffh,076h,00ch,0e8h,086h,003h,08bh	; 69e0  F.y....]..v.....
	defb 0e5h,0ebh,010h,033h,0c0h,033h,0dbh,053h,0a3h,02eh,01fh,0a3h,034h,01fh,0e8h,074h	; 69f0  ...3.3.S....4..t
	defb 003h,08bh,0e5h,083h,0c4h,01ah,05dh,0c3h,055h,083h,0ech,002h,08bh,0ech,0b8h,04ah	; 6a00  ......].U......J
	defb 030h,050h,0b8h,092h,03dh,050h,0b8h,026h,000h,050h,0b8h,004h,000h,050h,033h,0c0h	; 6a10  0P..=P.&.P...P3.
	defb 050h,0e8h,03ch,06bh,08bh,0e5h,0e8h,033h,0e4h,0e8h,0bah,0f9h,083h,0c4h,002h,05dh	; 6a20  P.<k...3.......]
	defb 0c3h,055h,083h,0ech,010h,08bh,0ech,0ffh,036h,012h,01fh,0e8h,03bh,031h,08bh,0e5h	; 6a30  .U......6....1..
	defb 0a0h,066h,016h,030h,0e4h,050h,0e8h,012h,042h,08bh,0e5h,08bh,01eh,0cah,01eh,02bh	; 6a40  .f.0.P..B......+
	defb 01eh,0e6h,01eh,043h,043h,0d1h,0e3h,03bh,0c3h,073h,00bh,0e8h,0aah,0ffh,0b8h,0ffh	; 6a50  ...CC....s......
	defb 0ffh,083h,0c4h,010h,05dh,0c3h,033h,0c0h,050h,033h,0c0h,050h,033h,0dbh,053h,0ffh	; 6a60  ....].3.P3.P3.S.
	defb 076h,014h,0e8h,0f3h,042h,08bh,0e5h,033h,0c0h,050h,0ffh,036h,013h,000h,0ffh,076h	; 6a70  v...B..3.P.6...v
	defb 014h,0e8h,021h,043h,08bh,0e5h,0a1h,02ch,01fh,08bh,01eh,0bch,01eh,02bh,01eh,0b6h	; 6a80  ..!C...,.....+..
	defb 01eh,053h,0ffh,036h,0b6h,01eh,0ffh,076h,014h,0a3h,02eh,01fh,089h,01eh,034h,01fh	; 6a90  .S.6...v......4.
	defb 0e8h,002h,043h,08bh,0e5h,0ffh,036h,015h,000h,0ffh,036h,012h,01fh,0e8h,01ch,054h	; 6aa0  ..C...6...6....T
	defb 08bh,0e5h,0a1h,0cah,01eh,089h,046h,00ch,083h,07eh,016h,000h,074h,01fh,0b8h,060h	; 6ab0  ......F..~..t..`
	defb 000h,050h,0ffh,036h,012h,01fh,0e8h,052h,031h,08bh,0e5h,0a1h,0e2h,01eh,029h,006h	; 6ac0  .P.6...R1.....).
	defb 0ceh,01eh,0a1h,0e4h,01eh,029h,006h,0d0h,01eh,0ffh,00eh,0cah,01eh,0a1h,014h,01fh	; 6ad0  .....)..........
	defb 08bh,01eh,015h,000h,003h,0d8h,0b9h,000h,008h,02bh,0c8h,051h,053h,0ffh,076h,014h	; 6ae0  .........+.QS.v.
	defb 0e8h,0b2h,042h,08bh,0e5h,0a1h,0e6h,01eh,040h,089h,046h,008h,08bh,046h,008h,03bh	; 6af0  ..B.....@.F..F..
	defb 046h,00ch,07dh,055h,0a1h,0ach,01eh,00dh,080h,000h,0ffh,076h,008h,050h,0e8h,020h	; 6b00  F.}U.......v.P.
	defb 031h,08bh,0e5h,0ffh,036h,013h,000h,050h,089h,046h,00ah,0e8h,0aeh,053h,08bh,0e5h	; 6b10  1...6..P.F...S..
	defb 083h,07eh,016h,000h,074h,01eh,0ffh,00eh,0cah,01eh,0b8h,060h,000h,050h,0ffh,076h	; 6b20  .~..t......`.P.v
	defb 00ah,0e8h,0e7h,030h,08bh,0e5h,0a1h,0e2h,01eh,029h,006h,0ceh,01eh,0a1h,0e4h,01eh	; 6b30  ...0.....)......
	defb 029h,006h,0d0h,01eh,0b8h,000h,008h,050h,0ffh,036h,013h,000h,0ffh,076h,014h,0e8h	; 6b40  )......P.6...v..
	defb 053h,042h,08bh,0e5h,0ffh,046h,008h,0ebh,0a3h,0a1h,0b6h,01eh,02bh,006h,032h,01bh	; 6b50  SB...F......+.2.
	defb 050h,0ffh,036h,032h,01bh,0ffh,076h,014h,0e8h,03ah,042h,08bh,0e5h,033h,0c0h,083h	; 6b60  P.62..v..:B..3..
	defb 0c4h,010h,05dh,0c3h,055h,083h,0ech,00ah,08bh,0ech,0a0h,066h,016h,030h,0e4h,050h	; 6b70  ..].U......f.0.P
	defb 0e8h,0d8h,040h,08bh,0e5h,03dh,008h,000h,073h,00bh,0e8h,07bh,0feh,0b8h,0ffh,0ffh	; 6b80  ..@..=..s..{....
	defb 083h,0c4h,00ah,05dh,0c3h,0a1h,026h,01fh,03bh,006h,0d6h,01eh,074h,003h,0e9h,0a1h	; 6b90  ...]..&.....t...
	defb 000h,0c7h,006h,02eh,01fh,000h,000h,0a1h,0bch,01eh,02bh,006h,010h,01fh,03dh,0f4h	; 6ba0  ..........+...=.
	defb 001h,0a3h,034h,01fh,076h,037h,033h,0c0h,050h,033h,0c0h,050h,033h,0dbh,053h,0ffh	; 6bb0  ..4.v73.P3.P3.S.
	defb 076h,00eh,0e8h,0a3h,041h,08bh,0e5h,033h,0c0h,050h,0ffh,036h,013h,000h,0ffh,076h	; 6bc0  v...A..3.P.6...v
	defb 00eh,0e8h,0d1h,041h,08bh,0e5h,0ffh,036h,034h,01fh,0ffh,036h,010h,01fh,0ffh,076h	; 6bd0  ...A...64..6...v
	defb 00eh,0e8h,0c1h,041h,08bh,0e5h,0c7h,046h,008h,002h,000h,0ebh,015h,0ffh,036h,034h	; 6be0  ...A...F......64
	defb 01fh,0ffh,036h,010h,01fh,0ffh,076h,010h,0e8h,051h,02eh,08bh,0e5h,0c7h,046h,008h	; 6bf0  ..6...v..Q....F.
	defb 001h,000h,083h,07eh,012h,000h,075h,003h,0e9h,048h,001h,0a1h,0bch,01eh,08bh,01eh	; 6c00  ...~..u..H......
	defb 010h,01fh,08bh,00eh,016h,01fh,089h,01eh,0bch,01eh,02bh,01eh,01ah,01fh,08bh,016h	; 6c10  ..........+.....
	defb 024h,01fh,050h,089h,01eh,0bah,01eh,0bbh,001h,000h,053h,089h,046h,004h,089h,00eh	; 6c20  $.P.......S.F...
	defb 0c2h,01eh,089h,016h,0c4h,01eh,089h,016h,0c6h,01eh,0e8h,02fh,039h,08bh,0e5h,0e9h	; 6c30  .........../9...
	defb 011h,001h,0a1h,02ch,01fh,08bh,01eh,0bch,01eh,02bh,01eh,0b6h,01eh,08bh,00eh,0bch	; 6c40  ...,.....+......
	defb 01eh,02bh,00eh,010h,01fh,081h,0f9h,0f4h,001h,0a3h,02eh,01fh,089h,01eh,034h,01fh	; 6c50  .+............4.
	defb 076h,04bh,033h,0c0h,050h,033h,0c0h,050h,033h,0dbh,053h,0ffh,076h,00eh,0e8h,0f7h	; 6c60  vK3.P3.P3.S.v...
	defb 040h,08bh,0e5h,033h,0c0h,050h,0ffh,036h,013h,000h,0ffh,076h,00eh,0e8h,025h,041h	; 6c70  @..3.P.6...v..%A
	defb 08bh,0e5h,0ffh,036h,034h,01fh,0ffh,036h,0b6h,01eh,0ffh,076h,00eh,0e8h,015h,041h	; 6c80  ...64..6...v...A
	defb 08bh,0e5h,0a1h,0b6h,01eh,02bh,006h,010h,01fh,050h,0ffh,036h,010h,01fh,0ffh,076h	; 6c90  .....+...P.6...v
	defb 00eh,0e8h,001h,041h,08bh,0e5h,0c7h,046h,008h,002h,000h,0ebh,019h,0a1h,0bch,01eh	; 6ca0  ...A...F........
	defb 02bh,006h,010h,01fh,050h,0ffh,036h,010h,01fh,0ffh,076h,010h,0e8h,08dh,02dh,08bh	; 6cb0  +...P.6...v...-.
	defb 0e5h,0c7h,046h,008h,001h,000h,083h,07eh,012h,000h,075h,003h,0e9h,084h,000h,0a1h	; 6cc0  ..F....~..u.....
	defb 0b4h,01eh,02bh,006h,0bch,01eh,050h,0ffh,036h,0bch,01eh,0ffh,036h,010h,01fh,0e8h	; 6cd0  ..+...P.6...6...
	defb 07eh,038h,08bh,0e5h,0a1h,010h,01fh,08bh,01eh,0bch,01eh,02bh,0d8h,08bh,00eh,0b4h	; 6ce0  ~8.........+....
	defb 01eh,02bh,0cbh,08bh,016h,032h,01bh,0a3h,0bch,01eh,02bh,0c2h,03dh,0b0h,004h,089h	; 6cf0  .+...2....+.=...
	defb 00eh,0b4h,01eh,089h,05eh,006h,073h,00eh,02bh,0cah,081h,0f9h,0e8h,013h,076h,003h	; 6d00  ....^.s.+.....v.
	defb 0e8h,066h,04fh,0e8h,0e2h,04fh,0a1h,0bch,01eh,02bh,006h,018h,01fh,08bh,01eh,0bch	; 6d10  .fO..O...+......
	defb 01eh,02bh,01eh,01ah,01fh,08bh,00eh,024h,01fh,08bh,016h,026h,01fh,0a3h,0b6h,01eh	; 6d20  .+.....$...&....
	defb 0a1h,028h,01fh,0ffh,036h,0bch,01eh,0a3h,0d8h,01eh,0b8h,001h,000h,050h,089h,00eh	; 6d30  .(..6........P..
	defb 0c4h,01eh,089h,00eh,0c6h,01eh,089h,016h,0d6h,01eh,089h,01eh,0bah,01eh,0e8h,01bh	; 6d40  ................
	defb 038h,08bh,0e5h,083h,07eh,012h,000h,074h,014h,0ffh,036h,016h,01fh,0e8h,072h,0e3h	; 6d50  8...~..t..6...r.
	defb 08bh,0e5h,0c7h,006h,0c8h,01eh,000h,000h,0c6h,006h,0deh,01eh,001h,08bh,046h,008h	; 6d60  ..............F.
	defb 083h,0c4h,00ah,05dh,0c3h,055h,083h,0ech,002h,08bh,0ech,083h,03eh,00eh,01fh,001h	; 6d70  ...].U......>...
	defb 075h,01ch,0a1h,02eh,01fh,08bh,01eh,034h,01fh,08bh,04eh,006h,0c6h,006h,03ah,01fh	; 6d80  u......4..N...:.
	defb 000h,0a3h,030h,01fh,088h,00eh,03ch,01fh,089h,01eh,036h,01fh,0ebh,015h,0a1h,02eh	; 6d90  ..0...<...6.....
	defb 01fh,08bh,01eh,034h,01fh,08bh,04eh,006h,0a3h,032h,01fh,088h,00eh,03dh,01fh,089h	; 6da0  ...4..N..2...=..
	defb 01eh,038h,01fh,0e8h,030h,0f6h,083h,0c4h,002h,05dh,0c3h,055h,083h,0ech,002h,08bh	; 6db0  .8..0....].U....
	defb 0ech,0e8h,0c7h,001h,085h,0c0h,074h,005h,083h,0c4h,002h,05dh,0c3h,0e8h,005h,000h	; 6dc0  ......t....]....
	defb 083h,0c4h,002h,05dh,0c3h,055h,081h,0ech,008h,005h,08bh,0ech,0a1h,038h,01fh,08ah	; 6dd0  ...].U.......8..
	defb 01eh,03dh,01fh,030h,0ffh,085h,0dbh,089h,046h,006h,075h,006h,081h,0c4h,008h,005h	; 6de0  .=.0....F.u.....
	defb 05dh,0c3h,0b8h,002h,000h,0a3h,00eh,01fh,0a3h,062h,019h,0e8h,07ah,0f4h,0c7h,006h	; 6df0  ]........b..z...
	defb 00eh,01fh,000h,000h,0a0h,03dh,01fh,030h,0e4h,048h,075h,04dh,0b8h,019h,001h,050h	; 6e00  .....=.0.HuM...P
	defb 08dh,046h,008h,050h,0e8h,020h,02ch,08bh,0e5h,0c7h,046h,004h,000h,000h,08bh,076h	; 6e10  .F.P. ,...F....v
	defb 004h,082h,07ah,008h,000h,074h,005h,0ffh,046h,004h,0ebh,0f2h,08bh,076h,004h,08ah	; 6e20  ..z..t..F....v..
	defb 042h,007h,030h,0e4h,03dh,0feh,000h,07dh,00bh,08bh,0c6h,0ffh,046h,004h,08bh,0f0h	; 6e30  B.0.=..}....F...
	defb 0c6h,042h,008h,0ffh,0ffh,076h,004h,08dh,046h,008h,050h,0b8h,0ffh,0ffh,050h,033h	; 6e40  .B...v..F.P...P3
	defb 0c0h,050h,0e8h,09ah,006h,08bh,0e5h,0ebh,06bh,033h,0c0h,050h,033h,0c0h,050h,033h	; 6e50  .P......k3.P3.P3
	defb 0dbh,053h,0ffh,036h,072h,01eh,0e8h,0ffh,03eh,08bh,0e5h,083h,07eh,006h,000h,07eh	; 6e60  .S.6r...>...~..~
	defb 010h,0ffh,076h,006h,08dh,046h,008h,050h,0ffh,036h,072h,01eh,0e8h,00ch,03fh,08bh	; 6e70  ..v..F.P.6r...?.
	defb 0e5h,08bh,046h,006h,085h,0c0h,07eh,017h,08bh,0f0h,08ah,042h,007h,030h,0e4h,03dh	; 6e80  ..F...~....B.0.=
	defb 0feh,000h,07dh,00bh,08bh,0c6h,0ffh,046h,006h,08bh,0f0h,0c6h,042h,008h,0ffh,0ffh	; 6e90  ..}....F....B...
	defb 036h,072h,01eh,033h,0c0h,050h,0e8h,046h,006h,08bh,0e5h,083h,07eh,006h,000h,07eh	; 6ea0  6r.3.P.F....~..~
	defb 013h,0ffh,076h,006h,08dh,046h,008h,050h,0b8h,0ffh,0ffh,050h,033h,0c0h,050h,0e8h	; 6eb0  ..v..F.P...P3.P.
	defb 02dh,006h,08bh,0e5h,0b8h,001h,000h,050h,0e8h,02bh,0f6h,08bh,0e5h,081h,0c4h,008h	; 6ec0  -......P.+......
	defb 005h,05dh,0c3h,055h,083h,0ech,004h,08bh,0ech,0a1h,0b6h,01eh,048h,048h,089h,046h	; 6ed0  .].U........HH.F
	defb 002h,08bh,076h,002h,08ah,004h,030h,0e4h,03dh,0feh,000h,07dh,005h,0ffh,04eh,002h	; 6ee0  ..v...0.=..}..N.
	defb 0ebh,0efh,08bh,046h,002h,040h,08bh,01eh,0b6h,01eh,02bh,0d8h,08bh,0c3h,083h,0c4h	; 6ef0  ...F.@....+.....
	defb 004h,05dh,0c3h,055h,083h,0ech,002h,08bh,0ech,033h,0c0h,050h,033h,0c0h,050h,033h	; 6f00  .].U.....3.P3.P3
	defb 0dbh,053h,0ffh,036h,084h,01eh,0e8h,04fh,03eh,08bh,0e5h,0a1h,084h,01eh,0c7h,006h	; 6f10  .S.6...O>.......
	defb 0d3h,000h,001h,000h,08bh,01eh,0d7h,000h,0b9h,0d3h,000h,0a3h,0d5h,000h,089h,01eh	; 6f20  ................
	defb 0d9h,000h,089h,01eh,0dbh,000h,08bh,0c1h,083h,0c4h,002h,05dh,0c3h,055h,083h,0ech	; 6f30  ...........].U..
	defb 008h,08bh,0ech,08bh,046h,00eh,0ffh,076h,00ch,089h,046h,006h,0e8h,06ch,038h,08bh	; 6f40  ....F..v..F..l8.
	defb 0e5h,089h,046h,004h,040h,075h,008h,0b8h,0ffh,0ffh,083h,0c4h,008h,05dh,0c3h,08bh	; 6f50  ..F.@u.......]..
	defb 046h,004h,085h,0c0h,074h,015h,08bh,076h,00eh,0ffh,046h,00eh,088h,004h,0ffh,076h	; 6f60  F...t..v..F....v
	defb 00ch,0e8h,047h,038h,08bh,0e5h,089h,046h,004h,0ebh,0e4h,08bh,076h,00eh,0c6h,004h	; 6f70  ..G8...F....v...
	defb 000h,08bh,0c6h,02bh,046h,006h,083h,0c4h,008h,05dh,0c3h,055h,081h,0ech,074h,007h	; 6f80  ...+F....].U..t.
	defb 08bh,0ech,0a1h,00eh,01fh,089h,046h,004h,085h,0c0h,075h,003h,0e9h,0e2h,001h,03dh	; 6f90  ......F...u....=
	defb 004h,000h,074h,003h,0e9h,0ceh,001h,0a0h,03ah,01fh,030h,0e4h,085h,0c0h,074h,003h	; 6fa0  ..t.....:.0...t.
	defb 0e9h,0c2h,001h,0b8h,02bh,000h,050h,0e8h,0c2h,058h,08bh,0e5h,0e8h,0bbh,0b7h,085h	; 6fb0  ....+.P..X......
	defb 0c0h,075h,003h,0e9h,0aah,001h,0e8h,01dh,0f4h,0a1h,0c4h,01eh,08bh,01eh,024h,01fh	; 6fc0  .u............$.
	defb 03bh,0c3h,089h,046h,014h,076h,009h,0a1h,0bch,01eh,03bh,006h,010h,01fh,077h,009h	; 6fd0  ...F.v........w.
	defb 0b8h,001h,000h,081h,0c4h,074h,007h,05dh,0c3h,0e8h,0bfh,0f6h,089h,046h,004h,040h	; 6fe0  .....t.].....F.@
	defb 08bh,01eh,024h,01fh,08bh,04eh,014h,02bh,0cbh,08bh,01eh,0c6h,01eh,08bh,016h,000h	; 6ff0  ..$..N.+........
	defb 01fh,089h,046h,004h,033h,0c0h,0a3h,0ech,017h,0a3h,000h,01fh,0a0h,03ch,01fh,030h	; 7000  ..F.3........<.0
	defb 0e4h,085h,0c0h,089h,04eh,00eh,089h,056h,00ch,089h,05eh,014h,075h,010h,0c7h,046h	; 7010  ....N..V..^.u..F
	defb 012h,001h,000h,0a1h,015h,000h,089h,046h,018h,089h,046h,016h,0ebh,056h,0a0h,03ch	; 7020  .......F..F..V.<
	defb 01fh,030h,0e4h,048h,075h,01dh,0b8h,019h,003h,089h,046h,016h,089h,046h,018h,08bh	; 7030  .0.Hu.....F..F..
	defb 076h,018h,082h,03ch,000h,074h,005h,0ffh,046h,018h,0ebh,0f3h,0c7h,046h,012h,001h	; 7040  v..<.t..F....F..
	defb 000h,0ebh,031h,033h,0c0h,050h,033h,0c0h,050h,033h,0dbh,053h,0ffh,036h,084h,01eh	; 7050  ..13.P3.P3.S.6..
	defb 0e8h,005h,03dh,08bh,0e5h,0ffh,036h,036h,01fh,08dh,046h,01ch,050h,0ffh,036h,084h	; 7060  ..=...66..F.P.6.
	defb 01eh,0e8h,017h,03dh,08bh,0e5h,0a1h,015h,000h,0c7h,046h,012h,000h,000h,089h,046h	; 7070  ...=......F....F
	defb 018h,089h,046h,016h,033h,0c0h,0c6h,006h,03ah,019h,000h,089h,046h,006h,089h,046h	; 7080  ..F.3...:...F..F
	defb 010h,08bh,046h,006h,03bh,046h,004h,07ch,003h,0e9h,0cch,000h,0a1h,0c6h,01eh,08bh	; 7090  ..F..F.|........
	defb 05eh,014h,03bh,0c3h,089h,046h,000h,073h,020h,02bh,0d8h,0c7h,046h,008h,000h,000h	; 70a0  ^....F.s +..F...
	defb 089h,05eh,00ah,08bh,046h,008h,08bh,05eh,00ah,03bh,0d8h,07eh,011h,0ffh,046h,008h	; 70b0  .^..F..^...~..F.
	defb 08bh,0f0h,0c6h,082h,01ch,005h,020h,0ebh,0eah,0c7h,046h,008h,000h,000h,08dh,086h	; 70c0  ...... ...F.....
	defb 01ch,005h,08bh,05eh,008h,003h,0d8h,0c7h,046h,010h,000h,000h,089h,05eh,01ah,08dh	; 70d0  ...^....F....^..
	defb 046h,010h,050h,08dh,046h,01ah,050h,0ffh,076h,00eh,0ffh,076h,012h,0ffh,076h,018h	; 70e0  F.P.F.P.v..v..v.
	defb 0ffh,076h,016h,0e8h,081h,039h,08bh,0e5h,08bh,05eh,010h,03bh,05eh,00eh,089h,046h	; 70f0  .v...9...^..^..F
	defb 016h,07dh,03ch,0b8h,000h,010h,050h,0ffh,036h,015h,000h,0ffh,036h,084h,01eh,0e8h	; 7100  .}<...P.6...6...
	defb 079h,03ch,08bh,0e5h,085h,0c0h,089h,046h,008h,075h,016h,08dh,046h,01ch,08bh,01eh	; 7110  y<.....F.u..F...
	defb 036h,01fh,003h,0d8h,0c7h,046h,012h,001h,000h,089h,046h,016h,089h,05eh,018h,0ebh	; 7120  6....F....F..^..
	defb 0aeh,0a1h,015h,000h,089h,046h,016h,003h,046h,008h,089h,046h,018h,0ebh,0a0h,0c6h	; 7130  .....F..F..F....
	defb 006h,03bh,01fh,001h,08dh,086h,01ch,005h,050h,0e8h,0a1h,0b9h,08bh,0e5h,0c6h,006h	; 7140  ........P.......
	defb 03bh,01fh,000h,0e8h,077h,056h,08bh,046h,014h,0a3h,0c4h,01eh,0e8h,0deh,08ah,0e8h	; 7150  ....wV.F........
	defb 06bh,056h,0ffh,046h,006h,0e9h,029h,0ffh,08bh,046h,00ch,0a3h,000h,01fh,0ebh,008h	; 7160  kV.F..)..F......
	defb 0e8h,073h,0f2h,0ebh,003h,0e8h,06eh,0f2h,0b8h,001h,000h,081h,0c4h,074h,007h,05dh	; 7170  .s....n......t.]
	defb 0c3h,033h,0c0h,081h,0c4h,074h,007h,05dh,0c3h,055h,083h,0ech,002h,08bh,0ech,0e8h	; 7180  .3...t.].U......
	defb 0f9h,0fdh,085h,0c0h,074h,005h,083h,0c4h,002h,05dh,0c3h,0e8h,005h,000h,083h,0c4h	; 7190  ....t....]......
	defb 002h,05dh,0c3h,055h,081h,0ech,018h,00ah,08bh,0ech,0a1h,036h,01fh,08bh,01eh,030h	; 71a0  .].U.......6...0
	defb 01fh,089h,046h,010h,089h,05eh,012h,082h,03eh,03ah,01fh,000h,075h,003h,0e9h,07ch	; 71b0  ..F..^..>:..u..|
	defb 001h,0b8h,027h,000h,050h,0e8h,0b4h,056h,08bh,0e5h,0e8h,0d3h,02fh,083h,03eh,040h	; 71c0  ..'.P..V..../.>@
	defb 01fh,000h,0a3h,04ch,01fh,074h,0f3h,0e8h,051h,057h,083h,03eh,040h,01fh,003h,074h	; 71d0  ...L.t..QW.>@..t
	defb 006h,081h,0c4h,018h,00ah,05dh,0c3h,0a1h,000h,01fh,0c7h,006h,0ech,017h,000h,000h	; 71e0  .....]..........
	defb 08bh,01eh,04ch,01fh,083h,0fbh,009h,089h,046h,00ch,074h,005h,083h,0fbh,013h,075h	; 71f0  ..L.....F.t....u
	defb 018h,0a1h,0c6h,01eh,0c7h,046h,00eh,000h,000h,0c7h,006h,000h,01fh,001h,000h,0c6h	; 7200  .....F..........
	defb 006h,07ch,019h,001h,089h,046h,00ah,0ebh,062h,0a1h,04ch,01fh,03dh,008h,000h,074h	; 7210  .|...F..b.L.=..t
	defb 005h,03dh,012h,000h,075h,012h,0a1h,03eh,019h,0bbh,001h,000h,089h,046h,00ah,089h	; 7220  .=..u..>.....F..
	defb 01eh,000h,01fh,089h,05eh,00eh,0ebh,043h,0a1h,04ch,01fh,03dh,007h,000h,074h,005h	; 7230  ....^..C.L.=..t.
	defb 03dh,011h,000h,075h,00dh,0c7h,046h,00eh,002h,000h,0c7h,006h,000h,01fh,001h,000h	; 7240  =..u..F.........
	defb 0ebh,029h,0a1h,04ch,01fh,03dh,00ah,000h,074h,005h,03dh,014h,000h,075h,016h,0a1h	; 7250  .).L.=..t.=..u..
	defb 0c6h,01eh,033h,0dbh,0c6h,006h,07ch,019h,001h,089h,046h,00ah,089h,01eh,000h,01fh	; 7260  ..3...|...F.....
	defb 089h,05eh,00eh,0ebh,006h,081h,0c4h,018h,00ah,05dh,0c3h,0e8h,085h,0fch,089h,046h	; 7270  .^.......].....F
	defb 016h,0b0h,000h,0a2h,0fbh,017h,030h,0e4h,083h,07eh,00eh,000h,089h,046h,004h,075h	; 7280  ......0..~...F.u
	defb 025h,0a1h,0c6h,01eh,03bh,046h,00ah,07dh,01dh,08bh,05eh,00ah,02bh,0d8h,089h,05eh	; 7290  %....F.}..^.+..^
	defb 006h,08bh,046h,004h,08bh,05eh,006h,03bh,0d8h,07eh,00bh,0ffh,046h,004h,08bh,0f0h	; 72a0  ..F..^...~..F...
	defb 0c6h,042h,018h,020h,0ebh,0ebh,08dh,046h,018h,08bh,05eh,004h,003h,0d8h,053h,0ffh	; 72b0  .B. ...F..^...S.
	defb 076h,016h,0e8h,078h,0fch,08bh,0e5h,089h,046h,006h,040h,074h,058h,08bh,046h,006h	; 72c0  v..x....F.@tX.F.
	defb 085h,0c0h,07eh,027h,08bh,05eh,004h,003h,0d8h,053h,0e8h,07fh,0bah,08bh,0e5h,083h	; 72d0  ..~'.^...S......
	defb 07eh,00eh,002h,074h,005h,0c6h,006h,03bh,01fh,001h,08dh,046h,018h,050h,0e8h,0fch	; 72e0  ~..t.......F.P..
	defb 0b7h,08bh,0e5h,0c6h,006h,03bh,01fh,000h,0e8h,0d2h,054h,08bh,046h,00eh,03dh,002h	; 72f0  ..........T.F.=.
	defb 000h,07dh,013h,08bh,05eh,00ah,085h,0c0h,089h,01eh,0c4h,01eh,075h,005h,0e8h,02ch	; 7300  .}..^.......u..,
	defb 089h,0ebh,003h,0e8h,00fh,0c0h,0e8h,0b4h,054h,082h,03eh,0fbh,017h,000h,075h,003h	; 7310  ........T.>...u.
	defb 0e9h,05eh,0ffh,0ebh,000h,0c6h,006h,07ch,019h,000h,08bh,076h,016h,0c7h,004h,000h	; 7320  .^.....|...v....
	defb 000h,08bh,046h,00ch,0a3h,000h,01fh,081h,0c4h,018h,00ah,05dh,0c3h,0a0h,03ch,01fh	; 7330  ..F........]..<.
	defb 030h,0e4h,085h,0c0h,075h,006h,081h,0c4h,018h,00ah,05dh,0c3h,0b8h,001h,000h,0a3h	; 7340  0...u.....].....
	defb 00eh,01fh,0a3h,062h,019h,0e8h,020h,0efh,033h,0c0h,08ah,01eh,03ch,01fh,030h,0ffh	; 7350  ...b.. .3...<.0.
	defb 04bh,0a3h,00eh,01fh,074h,003h,0e9h,0c0h,000h,089h,046h,004h,08bh,076h,004h,082h	; 7360  K...t.....F..v..
	defb 0bch,019h,003h,000h,074h,005h,0ffh,046h,004h,0ebh,0f1h,08bh,046h,004h,02bh,046h	; 7370  ....t..F....F.+F
	defb 010h,08bh,05eh,012h,02bh,0c3h,085h,0dbh,089h,046h,006h,07eh,04eh,053h,0b8h,019h	; 7380  ..^.+....F.~NS..
	defb 003h,050h,08dh,046h,018h,050h,0e8h,0b3h,026h,08bh,0e5h,0a1h,0bch,01eh,03bh,006h	; 7390  .P.F.P..&.......
	defb 0b6h,01eh,075h,01bh,0ffh,076h,012h,08dh,046h,018h,050h,0b8h,0ffh,0ffh,050h,033h	; 73a0  ..u..v..F.P...P3
	defb 0c0h,050h,0e8h,03ah,001h,08bh,0e5h,0e8h,019h,0fbh,0a3h,02ch,01fh,0ebh,01ch,0a1h	; 73b0  .P.:.......,....
	defb 0bch,01eh,02bh,006h,0b6h,01eh,08dh,05eh,018h,053h,089h,046h,014h,0e8h,01dh,0b7h	; 73c0  ..+....^.S.F....
	defb 08bh,0e5h,0e8h,0feh,0fah,02bh,046h,014h,0a3h,02ch,01fh,08bh,046h,012h,005h,019h	; 73d0  .....+F..,..F...
	defb 003h,0ffh,076h,006h,050h,08dh,046h,018h,050h,0e8h,060h,026h,08bh,0e5h,083h,07eh	; 73e0  ..v.P.F.P.`&...~
	defb 006h,000h,07eh,013h,0ffh,076h,006h,08dh,046h,018h,050h,0b8h,0ffh,0ffh,050h,033h	; 73f0  ..~..v..F.P...P3
	defb 0c0h,050h,0e8h,0eah,000h,08bh,0e5h,08bh,046h,012h,005h,019h,003h,003h,046h,006h	; 7400  .P......F.....F.
	defb 0ffh,076h,010h,050h,08dh,046h,018h,050h,0e8h,031h,026h,08bh,0e5h,08dh,046h,018h	; 7410  .v.P.F.P.1&...F.
	defb 050h,0e8h,0c9h,0b6h,08bh,0e5h,0e9h,0b7h,000h,033h,0c0h,050h,033h,0c0h,050h,033h	; 7420  P........3.P3.P3
	defb 0dbh,053h,0ffh,036h,084h,01eh,0e8h,02fh,039h,08bh,0e5h,083h,07eh,010h,000h,07eh	; 7430  .S.6.../9...~..~
	defb 010h,0ffh,076h,010h,08dh,046h,018h,050h,0ffh,036h,084h,01eh,0e8h,03ch,039h,08bh	; 7440  ..v..F.P.6...<9.
	defb 0e5h,08bh,076h,010h,0c6h,042h,018h,000h,083h,07eh,012h,000h,07eh,011h,0ffh,076h	; 7450  ..v..B...~..~..v
	defb 012h,08dh,086h,018h,005h,050h,0ffh,036h,084h,01eh,0e8h,01eh,039h,08bh,0e5h,08bh	; 7460  .....P.6....9...
	defb 076h,012h,0c6h,082h,018h,005h,000h,085h,0f6h,07eh,04ah,0a1h,0bch,01eh,03bh,006h	; 7470  v........~J.....
	defb 0b6h,01eh,075h,01ah,056h,08dh,086h,018h,005h,050h,0b8h,0ffh,0ffh,050h,033h,0c0h	; 7480  ..u.V....P...P3.
	defb 050h,0e8h,05bh,000h,08bh,0e5h,0e8h,03ah,0fah,0a3h,02ch,01fh,0ebh,027h,0a1h,0bch	; 7490  P.[....:..,..'..
	defb 01eh,02bh,006h,0b6h,01eh,08dh,09eh,018h,005h,053h,089h,046h,014h,0e8h,03dh,0b6h	; 74a0  .+.......S.F..=.
	defb 08bh,0e5h,085h,0c0h,074h,006h,081h,0c4h,018h,00ah,05dh,0c3h,0e8h,014h,0fah,02bh	; 74b0  ....t.....]....+
	defb 046h,014h,0a3h,02ch,01fh,0ffh,036h,084h,01eh,033h,0c0h,050h,0e8h,020h,000h,08bh	; 74c0  F..,..6..3.P. ..
	defb 0e5h,083h,07eh,010h,000h,07eh,009h,08dh,046h,018h,050h,0e8h,00fh,0b6h,08bh,0e5h	; 74d0  ..~..~..F.P.....
	defb 0b8h,001h,000h,050h,0e8h,00fh,0f0h,08bh,0e5h,081h,0c4h,018h,00ah,05dh,0c3h,055h	; 74e0  ...P.........].U
	defb 081h,0ech,042h,001h,08bh,0ech,0b0h,000h,0a2h,079h,019h,030h,0e4h,08dh,05eh,004h	; 74f0  ..B......y.0..^.
	defb 083h,0beh,046h,001h,000h,0a2h,0b8h,018h,089h,086h,030h,001h,089h,086h,034h,001h	; 7500  ..F.......0...4.
	defb 089h,09eh,038h,001h,075h,01fh,083h,0beh,048h,001h,0ffh,075h,018h,08bh,086h,04ch	; 7510  ..8.u...H..u...L
	defb 001h,08bh,09eh,04ah,001h,0c7h,086h,032h,001h,001h,000h,089h,086h,03eh,001h,089h	; 7520  ...J...2.....>..
	defb 09eh,036h,001h,0ebh,04fh,083h,0beh,046h,001h,000h,075h,025h,0b8h,000h,008h,050h	; 7530  .6..O..F..u%...P
	defb 0ffh,036h,013h,000h,0ffh,0b6h,048h,001h,0e8h,040h,038h,08bh,0e5h,08bh,01eh,013h	; 7540  .6....H..@8.....
	defb 000h,0c7h,086h,032h,001h,000h,000h,089h,086h,03eh,001h,089h,09eh,036h,001h,0ebh	; 7550  ...2.....>...6..
	defb 023h,0b8h,000h,008h,050h,0ffh,036h,013h,000h,0ffh,0b6h,046h,001h,0e8h,0c9h,04ah	; 7560  #...P.6....F...J
	defb 08bh,0e5h,08bh,01eh,013h,000h,0c7h,086h,032h,001h,000h,000h,089h,086h,03eh,001h	; 7570  ........2.....>.
	defb 089h,09eh,036h,001h,083h,0beh,03eh,001h,000h,075h,008h,033h,0c0h,081h,0c4h,042h	; 7580  ..6...>..u.3...B
	defb 001h,05dh,0c3h,083h,0beh,046h,001h,000h,075h,05eh,0a1h,0b6h,01eh,03bh,006h,0bah	; 7590  .]...F..u^......
	defb 01eh,074h,055h,0e8h,069h,08bh,0b8h,0ffh,000h,050h,0e8h,0d4h,0b7h,08bh,0e5h,0e8h	; 75a0  .tU.i....P......
	defb 01bh,052h,0ebh,044h,083h,0beh,046h,001h,000h,075h,017h,0b8h,000h,008h,050h,0ffh	; 75b0  .R.D..F..u....P.
	defb 036h,013h,000h,0ffh,0b6h,048h,001h,0e8h,0c1h,037h,08bh,0e5h,089h,086h,03eh,001h	; 75c0  6....H...7....>.
	defb 0ebh,015h,0b8h,000h,008h,050h,0ffh,036h,013h,000h,0ffh,0b6h,046h,001h,0e8h,058h	; 75d0  .....P.6....F..X
	defb 04ah,08bh,0e5h,089h,086h,03eh,001h,083h,0beh,03eh,001h,000h,075h,003h,0e9h,01ch	; 75e0  J....>...>..u...
	defb 001h,0a1h,013h,000h,089h,086h,036h,001h,08bh,086h,03eh,001h,08bh,09eh,036h,001h	; 75f0  ......6...>...6.
	defb 003h,0d8h,089h,09eh,03ch,001h,08bh,086h,036h,001h,03bh,086h,03ch,001h,072h,003h	; 7600  ....<...6...<.r.
	defb 0e9h,0e0h,000h,08dh,086h,034h,001h,050h,0ffh,0b6h,03ch,001h,08dh,086h,036h,001h	; 7610  .....4.P..<...6.
	defb 050h,0ffh,0b6h,038h,001h,0e8h,0cfh,027h,08bh,0e5h,08bh,0f0h,08ah,004h,030h,0e4h	; 7620  P..8...'......0.
	defb 03dh,0fdh,000h,089h,0b6h,038h,001h,07ch,0cdh,08bh,0c6h,040h,08dh,05eh,004h,02bh	; 7630  =....8.|...@.^.+
	defb 0c3h,08bh,01eh,0b4h,01eh,089h,086h,040h,001h,003h,0c3h,02bh,01eh,0b6h,01eh,053h	; 7640  .......@...+...S
	defb 0ffh,036h,0b4h,01eh,050h,0e8h,00eh,02fh,08bh,0e5h,0ffh,0b6h,040h,001h,08dh,046h	; 7650  .6..P../....@..F
	defb 004h,050h,0ffh,036h,0b6h,01eh,0e8h,0f7h,02eh,08bh,0e5h,0c6h,006h,0deh,01eh,001h	; 7660  .P.6............
	defb 08bh,086h,040h,001h,001h,006h,0b4h,01eh,001h,006h,0b6h,01eh,001h,006h,0bah,01eh	; 7670  ..@.............
	defb 001h,006h,0bch,01eh,001h,006h,0b8h,01eh,0ffh,006h,0c2h,01eh,0ffh,006h,0d8h,01eh	; 7680  ................
	defb 08bh,0b6h,038h,001h,08ah,004h,030h,0e4h,03dh,0feh,000h,07ch,004h,0ffh,006h,0d6h	; 7690  ..8...0.=..|....
	defb 01eh,0a1h,0c2h,01eh,03bh,006h,0eeh,01eh,072h,003h,0e8h,0cfh,086h,08dh,046h,004h	; 76a0  ........r.....F.
	defb 0c7h,086h,034h,001h,000h,000h,08bh,09eh,030h,001h,043h,083h,0fbh,004h,089h,086h	; 76b0  ..4.....0.C.....
	defb 038h,001h,089h,09eh,030h,001h,075h,00ch,0e8h,023h,032h,0e8h,0ffh,050h,0c7h,086h	; 76c0  8...0.u..#2..P..
	defb 030h,001h,000h,000h,082h,03eh,0b8h,018h,000h,075h,003h,0e9h,028h,0ffh,0e8h,00dh	; 76d0  0....>...u..(...
	defb 032h,0b8h,00eh,000h,050h,0e8h,094h,051h,08bh,0e5h,0b8h,001h,000h,081h,0c4h,042h	; 76e0  2...P..Q.......B
	defb 001h,05dh,0c3h,083h,0beh,032h,001h,000h,075h,003h,0e9h,0b7h,0feh,083h,0beh,030h	; 76f0  .]...2..u......0
	defb 001h,000h,07eh,003h,0e8h,0e7h,031h,081h,0c4h,042h,001h,05dh,0c3h,083h,0beh,030h	; 7700  ..~...1..B.]...0
	defb 001h,000h,07eh,003h,0e8h,0d7h,031h,081h,0c4h,042h,001h,05dh,0c3h,055h,083h,0ech	; 7710  ..~...1..B.].U..
	defb 006h,08bh,0ech,08bh,036h,0bch,01eh,08ah,004h,088h,046h,004h,030h,0e4h,08bh,0f0h	; 7720  ....6.....F.0...
	defb 08ah,09ch,04bh,015h,030h,0ffh,081h,0e3h,001h,000h,089h,046h,000h,074h,01dh,03dh	; 7730  ..K.0......F.t.=
	defb 060h,000h,07eh,013h,03dh,07bh,000h,07dh,00eh,08bh,036h,0bch,01eh,08ah,046h,004h	; 7740  `.~.={.}..6...F.
	defb 030h,0e4h,02dh,020h,000h,088h,004h,0c6h,006h,0deh,01eh,001h,0e8h,05fh,07dh,083h	; 7750  0.- ........._}.
	defb 0c4h,006h,05dh,0c3h,055h,083h,0ech,006h,08bh,0ech,08bh,036h,0bch,01eh,08ah,004h	; 7760  ..].U......6....
	defb 088h,046h,004h,030h,0e4h,08bh,0f0h,08ah,09ch,04bh,015h,030h,0ffh,081h,0e3h,001h	; 7770  .F.0.....K.0....
	defb 000h,089h,046h,000h,074h,01dh,03dh,040h,000h,07eh,013h,03dh,05bh,000h,07dh,00eh	; 7780  ..F.t.=@.~.=[.}.
	defb 08bh,036h,0bch,01eh,08ah,046h,004h,030h,0e4h,005h,020h,000h,088h,004h,0c6h,006h	; 7790  .6...F.0.. .....
	defb 0deh,01eh,001h,0e8h,018h,07dh,083h,0c4h,006h,05dh,0c3h,055h,08bh,0ech,082h,03eh	; 77a0  .....}...].U...>
	defb 0eah,018h,000h,074h,00dh,0b8h,001h,073h,050h,0b8h,002h,000h,050h,0e8h,002h,0c3h	; 77b0  ...t...sP...P...
	defb 08bh,0e5h,05dh,0c3h,055h,08bh,0ech,033h,0c0h,050h,0e8h,004h,000h,08bh,0e5h,05dh	; 77c0  ..].U..3.P.....]
	defb 0c3h,055h,081h,0ech,0e0h,000h,08bh,0ech,08dh,046h,060h,050h,0b8h,0d4h,03dh,050h	; 77d0  .U.......F`P..=P
	defb 0e8h,020h,026h,08bh,0e5h,085h,0c0h,089h,046h,008h,07eh,015h,08bh,0f0h,08ah,05ah	; 77e0  . &.....F.~....Z
	defb 05fh,030h,0ffh,083h,0fbh,05ch,074h,009h,0ffh,046h,008h,08bh,0f0h,0c6h,042h,060h	; 77f0  _0...\t..F....B`
	defb 05ch,083h,0beh,0e4h,000h,000h,074h,003h,0e9h,0adh,000h,08dh,046h,060h,08bh,05eh	; 7800  \.....t.....F`.^
	defb 008h,003h,0d8h,0b8h,098h,03dh,050h,053h,0e8h,01ch,022h,08bh,0e5h,08dh,046h,060h	; 7810  .....=PS.."...F`
	defb 0bbh,0a2h,03dh,053h,08dh,05eh,010h,053h,0ffh,036h,0d2h,03dh,0bbh,03ch,000h,053h	; 7820  ..=S.^.S.6.=.<.S
	defb 0bbh,002h,000h,053h,0a3h,0a2h,03dh,0e8h,091h,064h,08bh,0e5h,089h,046h,00ah,0e8h	; 7830  ...S..=..d...F..
	defb 05ah,092h,08bh,046h,00ah,03dh,001h,000h,07dh,00fh,085h,0c0h,075h,005h,0c6h,006h	; 7840  Z..F.=..}...u...
	defb 0eah,018h,000h,081h,0c4h,0e0h,000h,05dh,0c3h,0c6h,046h,018h,000h,082h,03eh,081h	; 7850  .......]..F...>.
	defb 019h,000h,074h,00fh,0b8h,0ffh,07fh,050h,0e8h,0dah,0c2h,08bh,0e5h,081h,0c4h,0e0h	; 7860  ..t....P........
	defb 000h,05dh,0c3h,0c7h,046h,00ah,000h,000h,08bh,076h,00ah,08ah,042h,010h,030h,0e4h	; 7870  .]..F....v..B.0.
	defb 085h,0c0h,075h,01dh,08ah,084h,0eah,018h,030h,0e4h,085h,0c0h,075h,013h,0b8h,001h	; 7880  ..u.....0...u...
	defb 073h,050h,0b8h,002h,000h,050h,0e8h,029h,0c2h,08bh,0e5h,081h,0c4h,0e0h,000h,05dh	; 7890  sP...P.).......]
	defb 0c3h,08bh,076h,00ah,08ah,084h,0eah,018h,030h,0e4h,08ah,05ah,010h,030h,0ffh,03bh	; 78a0  ..v.....0..Z.0..
	defb 0d8h,075h,01bh,0ffh,046h,00ah,0ebh,0c0h,0a1h,076h,019h,0d1h,0e0h,08bh,0f0h,08bh	; 78b0  .u..F....v......
	defb 084h,0dfh,000h,040h,050h,08dh,046h,010h,050h,0e8h,06bh,021h,08bh,0e5h,08bh,046h	; 78c0  ...@P.F.P.k!...F
	defb 008h,0c7h,046h,00ah,000h,000h,089h,046h,00ch,08bh,076h,00ah,082h,07ah,010h,000h	; 78d0  ..F....F..v..z..
	defb 074h,017h,08bh,046h,008h,0ffh,046h,008h,08bh,0f8h,08bh,0c6h,0ffh,046h,00ah,08bh	; 78e0  t..F..F......F..
	defb 0f0h,08ah,042h,010h,088h,043h,060h,0ebh,0e0h,08dh,046h,060h,08bh,05eh,008h,003h	; 78f0  ..B..C`...F`.^..
	defb 0d8h,0b8h,0dch,03dh,050h,053h,0e8h,02eh,021h,08bh,0e5h,08dh,046h,060h,08bh,05eh	; 7900  ...=PS..!...F`.^
	defb 00ch,003h,0d8h,033h,0c0h,050h,053h,0e8h,00eh,034h,08bh,0e5h,089h,046h,00eh,040h	; 7910  ...3.PS..4...F.@
	defb 075h,00fh,033h,0c0h,050h,08dh,046h,060h,050h,0e8h,0fch,033h,08bh,0e5h,089h,046h	; 7920  u.3.P.F`P..3...F
	defb 00eh,083h,07eh,00eh,0ffh,074h,05ah,0b8h,0e4h,00ch,050h,0ffh,036h,015h,000h,0ffh	; 7930  ..~..tZ...P.6...
	defb 076h,00eh,0e8h,046h,034h,08bh,0e5h,0ffh,076h,00eh,0e8h,00fh,034h,08bh,0e5h,08bh	; 7940  v..F4...v...4...
	defb 036h,015h,000h,08ah,004h,030h,0e4h,03dh,0fdh,000h,075h,03eh,08bh,0c6h,005h,057h	; 7950  6....0.=..u>...W
	defb 000h,0bbh,08dh,00ch,053h,050h,0b8h,000h,073h,050h,0e8h,0ceh,021h,08bh,0e5h,0b8h	; 7960  ....SP..sP..!...
	defb 001h,073h,050h,0b8h,002h,000h,050h,0e8h,048h,0c1h,08bh,0e5h,08dh,046h,010h,050h	; 7970  .sP...P.H....F.P
	defb 0b8h,0eah,018h,050h,0e8h,0b0h,020h,08bh,0e5h,0c7h,006h,0e2h,01ah,088h,000h,0ebh	; 7980  ...P.. .........
	defb 009h,0b8h,007h,000h,050h,0e8h,0e4h,04eh,08bh,0e5h,081h,0c4h,0e0h,000h,05dh,0c3h	; 7990  ....P..N......].
	defb 055h,08bh,0ech,0c6h,006h,07bh,019h,001h,0c6h,006h,07eh,019h,000h,0e8h,007h,000h	; 79a0  U....{....~.....
	defb 0c6h,006h,07bh,019h,000h,05dh,0c3h,055h,081h,0ech,008h,005h,08bh,0ech,0a1h,038h	; 79b0  ..{..].U.......8
	defb 01fh,033h,0dbh,053h,0ffh,036h,0e8h,03dh,089h,046h,006h,0e8h,0b2h,032h,08bh,0e5h	; 79c0  .3.S.6.=.F...2..
	defb 033h,0c0h,050h,0b8h,014h,03eh,050h,0e8h,0a6h,032h,08bh,0e5h,082h,03eh,07bh,019h	; 79d0  3.P..>P..2...>{.
	defb 000h,074h,00eh,033h,0c0h,050h,0ffh,036h,012h,03eh,0e8h,093h,032h,08bh,0e5h,0ebh	; 79e0  .t.3.P.6.>..2...
	defb 00ch,033h,0c0h,050h,0ffh,036h,000h,03eh,0e8h,085h,032h,08bh,0e5h,0b8h,001h,000h	; 79f0  .3.P.6.>..2.....

; ======================================================================
; CODIGO 0x7a00..0x7b65  (357 bytes)
; ======================================================================


entrada_e3:		; Se ha quedado fuera de los puntos del Mundial
	jp animo_e3		;7a00   ; animo_e3: Un consejo
entrada2_e3:		; El aviso de la mitad del campeonato
	jp aviso_e3		;7a03   ; aviso_e3: Tras la octava
animo_e3:		; Un consejo; pero desde la novena carrera, si no va entre los seis primeros, fin de la partida
	ld a,080h		;7a06
	call 0a000h		;7a08   ; b03 s_toca: Musica A en el proximo cuadro
	call papel_e3		;7a0b   ; papel_e3: Limpia y prepara el sitio del texto
	ld hl,0c70ch		;7a0e   ; 0xC70C J1: nombre, 12 letras
	call di_nombre_e3		;7a11   ; di_nombre_e3: Las doce letras del nombre
	ld a,00bh		;7a14
	call di_e3		;7a16   ; di_e3: Un mensaje
	ld a,(0d002h)		;7a19   ; 0xD002 carrera, 0 a 15
	cp 008h		;7a1c
	jr c,animo_sigue_e3		;7a1e   ; animo_sigue_e3: Sigue
	ld hl,0d069h		;7a20   ; 0xD069 lista para ordenar: piloto y valor
	ld a,(0c800h)		;7a23   ; 0xC800 J1: piloto, 0 a 23
	call puesto_e3		;7a26   ; puesto_e3: En que puesto del Mundial va el piloto A
	cp 006h		;7a29   ; ¿seis?
	jr c,animo_sigue_e3		;7a2b   ; animo_sigue_e3: Sigue
	ld a,00dh		;7a2d
	call di_e3		;7a2f   ; di_e3: Un mensaje
	call 0d155h		;7a32   ; b48 cambia_pagina: La que se veia pasa a pintarse, y al reves
	call espera_boton_e3		;7a35   ; espera_boton_e3: Una pausa, y espera un boton
	call fin_partida_e3		;7a38   ; fin_partida_e3: GAME OVER en nueve sprites que se mueven
	call 0d4a4h		;7a3b   ; b48 limpia: Una pausa y calla
	or a			;7a3e
	ret			;7a3f
animo_sigue_e3:		; Sigue: un consejo
	call consejo_e3		;7a40   ; consejo_e3: Segun la carrera, o al azar
animo_fin_e3:		; Espera, y vuelve con acarreo
	call 0d155h		;7a43   ; b48 cambia_pagina: La que se veia pasa a pintarse, y al reves
	call espera_boton_e3		;7a46   ; espera_boton_e3: Una pausa, y espera un boton
	scf			;7a49   ; acarreo
	ret			;7a4a
aviso_e3:		; Tras la octava: a partir de ahora hay que puntuar
	ld a,080h		;7a4b
	call 0a000h		;7a4d   ; b03 s_toca: Musica A en el proximo cuadro
	ld a,(0d002h)		;7a50   ; 0xD002 carrera, 0 a 15
	cp 007h		;7a53
	ret nz			;7a55
	ld a,(0c70bh)		;7a56   ; 0xC70B modo: 0 TESTING, 1 GP, 2 GP(VS), 3 demostracion
	dec a			;7a59
	ret nz			;7a5a
	call papel_e3		;7a5b   ; papel_e3: Limpia y prepara el sitio del texto
	ld a,00ch		;7a5e
	call di_e3		;7a60   ; di_e3: Un mensaje
	jr animo_fin_e3		;7a63   ; animo_fin_e3: Espera, y vuelve con acarreo
fin_partida_e3:		; GAME OVER en nueve sprites que se mueven
	call papel_e3		;7a65   ; papel_e3: Limpia y prepara el sitio del texto
	exx			;7a68   ; cambia de registros
	ld de,0c800h		;7a69   ; 0xC800 J1: piloto, 0 a 23
	exx			;7a6c   ; cambia de registros
	call di_gameover_e3		;7a6d   ; di_gameover_e3: Las letras de GAME OVER, cada una en su sprite
	call 0d155h		;7a70   ; b48 cambia_pagina: La que se veia pasa a pintarse, y al reves
	call papel_e3		;7a73   ; papel_e3: Limpia y prepara el sitio del texto
	exx			;7a76   ; cambia de registros
	ld de,0c800h		;7a77   ; 0xC800 J1: piloto, 0 a 23
	exx			;7a7a   ; cambia de registros
	call di_gameover_e3		;7a7b   ; di_gameover_e3: Las letras de GAME OVER, cada una en su sprite
	call 0d155h		;7a7e   ; b48 cambia_pagina: La que se veia pasa a pintarse, y al reves
	call 0d466h		;7a81   ; b48 sprites_si_c: Enciende los sprites
	ld hl,07b65h		;7a84
	ld de,0ca80h		;7a87
	ld bc,00025h		;7a8a
	ldir		;7a8d   ; copia
	call fin_pinta_e3		;7a8f   ; fin_pinta_e3: Sube los nueve sprites
	ld de,00004h		;7a92
	ld c,007h		;7a95
fin_baja_e3:		; Se separan
	ld b,009h		;7a97
	ld hl,0caa1h		;7a99
fin_baja2_e3:		; Uno
	ld a,b			;7a9c
	dec a			;7a9d
	jr z,fin_baja3_e3		;7a9e   ; fin_baja3_e3: El siguiente
	add a,(hl)			;7aa0
	ld (hl),a			;7aa1
fin_baja3_e3:		; El siguiente
	or a			;7aa2   ; sin acarreo
	sbc hl,de		;7aa3
	djnz fin_baja2_e3		;7aa5   ; fin_baja2_e3: Uno
	call fin_pinta_e3		;7aa7   ; fin_pinta_e3: Sube los nueve sprites
	call espera_vuelta_e3		;7aaa   ; espera_vuelta_e3: Tiempo
	dec c			;7aad
	jr nz,fin_baja_e3		;7aae   ; fin_baja_e3: Se separan
	ld c,020h		;7ab0
fin_cruza_e3:		; Cruzan la pantalla
	ld b,009h		;7ab2
	ld hl,0caa1h		;7ab4
fin_cruza2_e3:		; Uno
	ld a,e			;7ab7
	add a,(hl)			;7ab8
	ld (hl),a			;7ab9
	or a			;7aba   ; sin acarreo
	sbc hl,de		;7abb
	djnz fin_cruza2_e3		;7abd   ; fin_cruza2_e3: Uno
	call fin_pinta_e3		;7abf   ; fin_pinta_e3: Sube los nueve sprites
	call espera_vuelta_e3		;7ac2   ; espera_vuelta_e3: Tiempo
	dec c			;7ac5
	jr nz,fin_cruza_e3		;7ac6   ; fin_cruza_e3: Cruzan la pantalla
	call espera_larga_e3		;7ac8   ; espera_larga_e3: Una pausa
	ld c,00ch		;7acb
	call fin_abajo_e3		;7acd   ; fin_abajo_e3: C pasos hacia abajo
	ld c,008h		;7ad0
	call fin_arriba_e3		;7ad2   ; fin_arriba_e3: C pasos hacia arriba
	ld c,008h		;7ad5
	call fin_abajo_e3		;7ad7   ; fin_abajo_e3: C pasos hacia abajo
	ld c,006h		;7ada
	call fin_arriba_e3		;7adc   ; fin_arriba_e3: C pasos hacia arriba
	ld c,006h		;7adf
	call fin_abajo_e3		;7ae1   ; fin_abajo_e3: C pasos hacia abajo
	ld c,004h		;7ae4
	call fin_arriba_e3		;7ae6   ; fin_arriba_e3: C pasos hacia arriba
	ld c,004h		;7ae9
	call fin_abajo_e3		;7aeb   ; fin_abajo_e3: C pasos hacia abajo
	ld c,003h		;7aee
	call fin_arriba_e3		;7af0   ; fin_arriba_e3: C pasos hacia arriba
	ld c,003h		;7af3
	call fin_abajo_e3		;7af5   ; fin_abajo_e3: C pasos hacia abajo
	ld c,002h		;7af8
	call fin_arriba_e3		;7afa   ; fin_arriba_e3: C pasos hacia arriba
	ld c,002h		;7afd
	call fin_abajo_e3		;7aff   ; fin_abajo_e3: C pasos hacia abajo
	ld c,001h		;7b02
	call fin_arriba_e3		;7b04   ; fin_arriba_e3: C pasos hacia arriba
	ld c,001h		;7b07
	call fin_abajo_e3		;7b09   ; fin_abajo_e3: C pasos hacia abajo
	call espera_larga_e3		;7b0c   ; espera_larga_e3: Una pausa
	ld c,004h		;7b0f
	call fin_arriba_e3		;7b11   ; fin_arriba_e3: C pasos hacia arriba
	call espera_larga_e3		;7b14   ; espera_larga_e3: Una pausa
	ld c,004h		;7b17
	call fin_abajo_e3		;7b19   ; fin_abajo_e3: C pasos hacia abajo
	ld c,004h		;7b1c
	call fin_arriba_e3		;7b1e   ; fin_arriba_e3: C pasos hacia arriba
	call espera_boton_e3		;7b21   ; espera_boton_e3: Una pausa, y espera un boton
	ret			;7b24
fin_abajo_e3:		; C pasos hacia abajo
	ld b,009h		;7b25
	ld hl,0caa0h		;7b27
fin_abajo2_e3:		; Uno
	ld a,e			;7b2a
	add a,(hl)			;7b2b
	ld (hl),a			;7b2c
	or a			;7b2d   ; sin acarreo
	sbc hl,de		;7b2e
	djnz fin_abajo2_e3		;7b30   ; fin_abajo2_e3: Uno
	call fin_pinta_e3		;7b32   ; fin_pinta_e3: Sube los nueve sprites
	call espera_vuelta_e3		;7b35   ; espera_vuelta_e3: Tiempo
	dec c			;7b38
	jr nz,fin_abajo_e3		;7b39   ; fin_abajo_e3: C pasos hacia abajo
	ret			;7b3b
fin_arriba_e3:		; C pasos hacia arriba: cada bote, menos
	ld b,009h		;7b3c
	ld hl,0caa0h		;7b3e
fin_arriba2_e3:		; Uno
	ld a,(hl)			;7b41
	sub e			;7b42
	ld (hl),a			;7b43
	or a			;7b44   ; sin acarreo
	sbc hl,de		;7b45
	djnz fin_arriba2_e3		;7b47   ; fin_arriba2_e3: Uno
	call fin_pinta_e3		;7b49   ; fin_pinta_e3: Sube los nueve sprites
	call espera_vuelta_e3		;7b4c   ; espera_vuelta_e3: Tiempo
	dec c			;7b4f
	jr nz,fin_arriba_e3		;7b50   ; fin_arriba_e3: C pasos hacia arriba
	ret			;7b52
fin_pinta_e3:		; Sube los nueve sprites
	exx			;7b53   ; cambia de registros
	ld hl,0a600h		;7b54   ; VRAM 0xA600
	ld de,0ca80h		;7b57   ; de 0xCA80
	ld bc,00025h		;7b5a
	call 0d2fch		;7b5d   ; b48 sube_b: B bytes de DE a la pagina oculta
	call 0d155h		;7b60   ; b48 cambia_pagina: La que se veia pasa a pintarse, y al reves
	exx			;7b63   ; cambia de registros
	ret			;7b64

; ----------------------------------------------------------------------
; DATOS fin_sprites_e3: Los nueve: Y, X, dibujo y color
;   0x7b65..0x7b8a  (37 bytes)
DATA_fin_sprites_e3:
	defb 00ah,00dh,000h,000h,00ah,00eh,004h,000h,00ah,00fh,008h,000h,00ah,010h,00ch,000h	; 7b65  ................
	defb 01eh,011h,020h,000h,00ah,012h,010h,000h,00ah,013h,014h,000h,00ah,014h,018h,000h	; 7b75  .. .............
	defb 00ah,015h,01ch,000h,0d8h	; 7b85

; ======================================================================
; CODIGO 0x7b8a..0x7bbe  (52 bytes)
; ======================================================================


consejo_e3:		; Segun la carrera, o al azar
	ld a,(0d002h)		;7b8a   ; 0xD002 carrera, 0 a 15
	add a,00eh		;7b8d
	cp 016h		;7b8f
	jr c,consejo4_e3		;7b91   ; consejo4_e3: Lo dice
consejo2_e3:		; Otro numero
	call azar_b_e3		;7b93   ; azar_b_e3: Azar por debajo de B
	cp 016h		;7b96
	jr nc,consejo2_e3		;7b98   ; consejo2_e3: Otro numero
	cp 00fh		;7b9a
	jr nc,consejo4_e3		;7b9c   ; consejo4_e3: Lo dice
consejo3_e3:		; De cuatro en cuatro
	add a,004h		;7b9e
	cp 00fh		;7ba0
	jr c,consejo3_e3		;7ba2   ; consejo3_e3: De cuatro en cuatro
consejo4_e3:		; Lo dice
	call di_e3		;7ba4   ; di_e3: Un mensaje
	ret			;7ba7
azar_b_e3:		; Azar por debajo de B
	push bc			;7ba8
	ld b,a			;7ba9
	ld a,(0d023h)		;7baa   ; 0xD023 semilla del azar
	rrca			;7bad
	ld c,a			;7bae
	ld a,r		;7baf   ; azar
	dec a			;7bb1
	xor c			;7bb2
azar_b2_e3:		; Parte por dos
	cp b			;7bb3
	jr c,azar_b3_e3		;7bb4   ; azar_b3_e3: Lo guarda
	rra			;7bb6   ; de bit en bit
	jr azar_b2_e3		;7bb7   ; azar_b2_e3: Parte por dos
azar_b3_e3:		; Lo guarda
	ld (0d023h),a		;7bb9   ; 0xD023 semilla del azar
	pop bc			;7bbc
	ret			;7bbd

; ----------------------------------------------------------------------
; DATOS textos_e3: Los mensajes
;   0x7bbe..0x7d5c  (414 bytes)
DATA_textos_e3:
	defb 0e2h,097h,0deh,0e9h,0dah,02dh,0bdh,096h,0f7h,000h,0c6h,0c4h,0dbh,0e9h,09eh,092h	; 7bbe  .....-..........
	defb 0e9h,093h,096h,0deh,000h,0b4h,0ddh,0bch,0deh,0ddh,0e9h,0cah,0dfh,0dch,02dh,096h	; 7bce  ..............-.
	defb 0deh,000h,0b4h,0ddh,0bch,0deh,0ddh,0e9h,09ch,0fdh,0f7h,092h,09eh,092h,096h,0deh	; 7bde  ................
	defb 000h,0c0h,0b2h,0d4h,0e9h,09eh,092h,0e9h,093h,096h,0deh,000h,0cah,0ddh,0c4h,0deh	; 7bee  ................
	defb 0d9h,0e9h,09fh,093h,09bh,09eh,092h,096h,0deh,000h,096h,0fdh,09fh,093h,095h,0f2h	; 7bfe  ................
	defb 0e3h,0deh,0e4h,093h,0a1h,000h,0e6h,08dh,093h,09ch,08eh,093h,095h,0f2h,0e3h,0deh	; 7c0e  ................
	defb 0e4h,093h,0a1h,000h,0f5h,093h,09ch,08eh,093h,095h,0f2h,0e3h,0deh,0e4h,093h,0a1h	; 7c1e  ................
	defb 000h,09bh,0deh,0fdh,0e8h,0fdh,0e8h,0a1h,0e3h,0deh,0f3h,020h,020h,020h,020h,020h	; 7c2e  ...........
	defb 020h,000h,09ah,0e9h,0e2h,097h,0deh,0e9h,0dah,02dh,0bdh,0f3h,00dh,096h,0deh,0fdh	; 7c3e   ........-......
	defb 0eah,0deh,08fh,0e3h,021h,000h,09bh,0fdh,0a4h,00dh,000h,09ah,093h,0eah,0fdh,0e9h	; 7c4e  ....!...........
	defb 038h,09eh,0fdh,0eah,0e6h,08dh,093h,09ch,08eh,093h,09ch,0e5h,092h,0e4h,0b9h,0deh	; 7c5e  8...............
	defb 02dh,0d1h,0b5h,0b0h,0cah,0deh,0b0h,0e6h,0e5h,0f9h,0e9h,0e3h,0deh,097h,086h,0e2h	; 7c6e  -...............
	defb 099h,0e3h,0e8h,021h,000h,092h,08fh,0e3h,095h,092h,0e0h,0eah,09dh,0deh,0f6h,0a4h	; 7c7e  ...!............
	defb 0e6h,08dh,093h,09ch,08eh,093h,09ch,0e5h,099h,0fah,0eah,0deh,0b9h,0deh,02dh,0d1h	; 7c8e  ..............-.
	defb 0b5h,02dh,0cah,0deh,02dh,0e0h,0deh,08fh,0e3h,0a1h,000h,0b1h,0b8h,0beh,0d9h,086h	; 7c9e  .-..-...........
	defb 0ech,0f0h,08fh,0eah,0dfh,0e5h,09ch,0e6h,09dh,0fah,0eah,0deh,092h,092h,08fh,0e3h	; 7cae  ................
	defb 0f3h,0e9h,0e3h,0deh,0f3h,0e5h,092h,0e9h,0f6h,0a1h,000h,0e5h,0fdh,0e4h,092h,08fh	; 7cbe  ................
	defb 0e3h,0f3h,0a4h,097h,091h,092h,096h,0deh,0e0h,0deh,092h,09ch,0deh,0e3h,0deh,09dh	; 7cce  ................
	defb 0a1h,000h,095h,09fh,092h,0fdh,0e0h,0deh,096h,0f7h,0a4h,096h,0f7h,0e0h,0deh,0e6h	; 7cde  ................
	defb 0e0h,0deh,099h,0eah,097h,086h,0e2h,099h,0e3h,0a1h,000h,0cch,0a7h,0b2h,0c5h,0d9h	; 7cee  ................
	defb 0d7h,0afh,0cch,0dfh,0e3h,0deh,0e3h,0deh,0f3h,0fah,0fdh,09ch,08dh,093h,09ch,0e0h	; 7cfe  ................
	defb 0f7h,0a1h,000h,0a5h,0a5h,0a5h,0edh,0e0h,0e6h,0e2h,099h,0f9h,098h,09dh,0f8h,0eah	; 7d0e  ................
	defb 0e5h,092h,0a1h,000h,0a5h,0a5h,09bh,092h,0e9h,093h,0e9h,0e5h,092h,0f3h,0e9h,0e9h	; 7d1e  ................
	defb 0e4h,0deh,0f8h,08eh,098h,0eah,0f1h,0e5h,09ch,092h,0a1h,000h,0efh,099h,0e3h,092h	; 7d2e  ................
	defb 0f9h,0e9h,0eah,0a4h,096h,095h,0e0h,0deh,099h,09ch,0deh,08ch,0e5h,092h,0e9h,0e8h	; 7d3e  ................
	defb 0a1h,000h,095h,09fh,092h,0ebh,0e4h,0eah,097h,0f7h,092h,0f6h,021h,000h	; 7d4e  ............!.

; ----------------------------------------------------------------------
; DATOS t_gameover_e3: GAME OVER
;   0x7d5c..0x7d66  (10 bytes)
DATA_t_gameover_e3:
	defb 047h,041h,04dh,045h,04fh,056h,045h,052h,020h,000h	; 7d5c  GAMEOVER .

; ----------------------------------------------------------------------
; DATOS textos2_e3: El ultimo mensaje
;   0x7d66..0x7d71  (11 bytes)
DATA_textos2_e3:
	defb 0a4h,0b1h,0afh,0cch,0dfh,09dh,0f9h,0fch,0f6h,0a1h,000h	; 7d66  ...........

; ======================================================================
; CODIGO 0x7d71..0x7def  (126 bytes)
; ======================================================================


di_e3:		; Un mensaje: el A de la lista
	ld de,07bbeh		;7d71
	call mensaje_e3		;7d74   ; mensaje_e3: DE, el mensaje A
	ex de,hl			;7d77   ; cambia DE y HL
	call di_texto_e3		;7d78   ; di_texto_e3: Hasta un codigo menor de 0x20
	call 0d466h		;7d7b   ; b48 sprites_si_c: Enciende los sprites
	ret			;7d7e
hueco_e3:		; La rejilla de sprites donde se escriben las letras: DE, el sitio
	call papel_borra_e3		;7d7f   ; papel_borra_e3: Colores de los sprites, y sus dibujos en blanco
	ld hl,0a600h		;7d82
	ld c,000h		;7d85
	call vram_pag_e3		;7d87   ; vram_pag_e3: Escritura en la pagina oculta
	ex de,hl			;7d8a   ; cambia DE y HL
hueco_fila_e3:		; Una fila
	push hl			;7d8b
	ld b,006h		;7d8c
	call fila_sprites_e3		;7d8e   ; fila_sprites_e3: B sprites seguidos, de 16 en 16 puntos
	pop hl			;7d91
	ld a,07fh		;7d92
	cp c			;7d94
	jr c,hueco_fin_e3		;7d95   ; hueco_fin_e3: Fin de la lista de sprites
	ld de,01000h		;7d97
	add hl,de			;7d9a
	jr hueco_fila_e3		;7d9b   ; hueco_fila_e3: Una fila
hueco_fin_e3:		; Fin de la lista de sprites
	ld a,0d8h		;7d9d
	out (098h),a		;7d9f   ; a la VRAM
	ret			;7da1
papel_e3:		; Limpia y prepara el sitio del texto
	call 0d44bh		;7da2   ; b48 sprites_estampa: Los dibujos de los sprites en C800, para las letras de encima de la es
	ld de,00800h		;7da5
	ld b,02fh		;7da8
	call hueco_e3		;7daa   ; hueco_e3: La rejilla de sprites donde se escriben las letras
	exx			;7dad   ; cambia de registros
	ld de,0c808h		;7dae   ; 0xC808 J1: velocidad (BCD, alto)
	exx			;7db1   ; cambia de registros
	ret			;7db2
papel_borra_e3:		; Colores de los sprites, y sus dibujos en blanco
	ld hl,0a400h		;7db3
	call vram_pag_e3		;7db6   ; vram_pag_e3: Escritura en la pagina oculta
	ld a,b			;7db9
	ld bc,00200h		;7dba
	call llena_v_e3		;7dbd   ; llena_v_e3: BC veces A
	ld hl,0c800h		;7dc0   ; 0xC800 J1: piloto, 0 a 23
	or a			;7dc3
	call vram_abajo_e3		;7dc4   ; vram_abajo_e3: En los 64 KB de abajo
	ld bc,00800h		;7dc7
	xor a			;7dca
	call llena_v_e3		;7dcb   ; llena_v_e3: BC veces A
	ret			;7dce
mensaje_e3:		; DE, el mensaje A
	or a			;7dcf
	ret z			;7dd0   ; nada que hacer
	ld b,a			;7dd1
mensaje2_e3:		; Se salta uno
	ld a,(de)			;7dd2
	inc de			;7dd3
	or a			;7dd4
	jr nz,mensaje2_e3		;7dd5   ; mensaje2_e3: Se salta uno
	djnz mensaje2_e3		;7dd7   ; mensaje2_e3: Se salta uno
	ret			;7dd9
di_nombre_e3:		; Las doce letras del nombre
	ld b,00ch		;7dda   ; doce
di_nombre2_e3:		; Una
	ld a,(hl)			;7ddc
	exx			;7ddd   ; cambia de registros
	call di_letra_e3		;7dde   ; di_letra_e3: Letra, fin de linea
	exx			;7de1   ; cambia de registros
	inc hl			;7de2
	djnz di_nombre2_e3		;7de3   ; di_nombre2_e3: Una
	ret			;7de5
di_texto_e3:		; Hasta un codigo menor de 0x20
	ld a,(hl)			;7de6
	exx			;7de7   ; cambia de registros
	call di_letra_e3		;7de8   ; di_letra_e3: Letra, fin de linea
	exx			;7deb   ; cambia de registros
	inc hl			;7dec
	jr di_texto_e3		;7ded   ; di_texto_e3: Hasta un codigo menor de 0x20

; ----------------------------------------------------------------------
; DATOS resto_e3b2: Lo que hubiera en el sector. Nadie lo lee
;   0x7def..0x7df0  (1 bytes)
DATA_resto_e3b2:
	defb 0c9h	; 7def

; ======================================================================
; CODIGO 0x7df0..0x7dfe  (14 bytes)
; ======================================================================


di_gameover_e3:		; Las letras de GAME OVER, cada una en su sprite
	ld hl,07d5ch		;7df0
di_gameover2_e3:		; Una
	ld a,(hl)			;7df3
	or a			;7df4
	ret z			;7df5   ; nada que hacer
	exx			;7df6   ; cambia de registros
	call di_gameover3_e3		;7df7   ; di_gameover3_e3: 32 bytes mas alla
	exx			;7dfa   ; cambia de registros
	inc hl			;7dfb
	jr di_gameover2_e3		;7dfc   ; di_gameover2_e3: Una

; ----------------------------------------------------------------------
; DATOS resto_e3b3: Lo que hubiera en el sector. Nadie lo lee
;   0x7dfe..0x7dff  (1 bytes)
DATA_resto_e3b3:
	defb 0c9h	; 7dfe

; ======================================================================
; CODIGO 0x7dff..0x7ec5  (198 bytes)
; ======================================================================


di_gameover3_e3:		; 32 bytes mas alla
	call lee_letra_e3		;7dff   ; lee_letra_e3: Lee el dibujo de la letra de la VRAM
	push de			;7e02
	call pon_letra_e3		;7e03   ; pon_letra_e3: La escribe en el dibujo del sprite
	pop de			;7e06
	ld a,020h		;7e07
	add a,e			;7e09   ; DE + A
	ld e,a			;7e0a
	jr nc,di_gameover4_e3		;7e0b   ; di_gameover4_e3: Vuelve
	inc d			;7e0d
di_gameover4_e3:		; Vuelve
	ret			;7e0e
di_letra_e3:		; Letra, fin de linea (0D) o final
	cp 00dh		;7e0f   ; ¿fin de linea?
	jp z,linea_nueva_e3		;7e11   ; linea_nueva_e3: A la linea siguiente
	cp 020h		;7e14   ; ¿un espacio?
	jr nc,di_letra2_e3		;7e16   ; di_letra2_e3: Una letra
	pop hl			;7e18
	exx			;7e19   ; cambia de registros
	ret			;7e1a
di_letra2_e3:		; Una letra
	ld c,a			;7e1b
	call lee_letra_e3		;7e1c   ; lee_letra_e3: Lee el dibujo de la letra de la VRAM
	ld a,c			;7e1f
	cp 0deh		;7e20   ; dakuten
	jr z,di_dakuten_e3		;7e22   ; di_dakuten_e3: El dakuten, 24 bytes antes
	cp 0dfh		;7e24   ; circulito
	jr nz,di_normal_e3		;7e26   ; di_normal_e3: La pinta y avanza 16 bytes
di_dakuten_e3:		; El dakuten, 24 bytes antes
	push de			;7e28
	ld a,e			;7e29
	sub 018h		;7e2a
	ld e,a			;7e2c
	jr nc,di_dakuten2_e3		;7e2d   ; di_dakuten2_e3: Lo pinta
	dec d			;7e2f
di_dakuten2_e3:		; Lo pinta
	call pon_letra_e3		;7e30   ; pon_letra_e3: La escribe en el dibujo del sprite
	pop de			;7e33
	ret			;7e34
di_normal_e3:		; La pinta y avanza 16 bytes
	call pon_letra_e3		;7e35   ; pon_letra_e3: La escribe en el dibujo del sprite
	ld a,010h		;7e38
	add a,e			;7e3a   ; DE + A
	ld e,a			;7e3b
	jr nc,di_normal2_e3		;7e3c   ; di_normal2_e3: Vuelve
	inc d			;7e3e
di_normal2_e3:		; Vuelve
	ret			;7e3f
lee_letra_e3:		; Lee el dibujo de la letra de la VRAM
	ld l,a			;7e40   ; HL = A
	ld h,000h		;7e41
	add hl,hl			;7e43   ; x2
	add hl,hl			;7e44   ; x4
	add hl,hl			;7e45   ; x8
	ld b,008h		;7e46   ; ocho
	call 0d2ach		;7e48   ; b48 vram_lee_alta: Lectura de los 64 KB de arriba
	ld hl,0d052h		;7e4b   ; 0xD052 una letra, 8 bytes
lee_letra2_e3:		; Una linea
	in a,(098h)		;7e4e   ; de la VRAM
	ld (hl),a			;7e50
	inc hl			;7e51
	djnz lee_letra2_e3		;7e52   ; lee_letra2_e3: Una linea
	ret			;7e54
pon_letra_e3:		; La escribe en el dibujo del sprite
	ld h,d			;7e55
	ld l,e			;7e56
	or a			;7e57
	call vram_abajo_e3		;7e58   ; vram_abajo_e3: En los 64 KB de abajo
	ld hl,0d052h		;7e5b   ; 0xD052 una letra, 8 bytes
	ld b,008h		;7e5e   ; ocho
pon_letra2_e3:		; Una linea
	ld a,(hl)			;7e60
	inc hl			;7e61
	out (098h),a		;7e62   ; a la VRAM
	djnz pon_letra2_e3		;7e64   ; pon_letra2_e3: Una linea
	ret			;7e66
fila_sprites_e3:		; B sprites seguidos, de 16 en 16 puntos
	ld a,h			;7e67
	out (098h),a		;7e68   ; a la VRAM
	ld a,010h		;7e6a
	add a,l			;7e6c
	out (098h),a		;7e6d   ; a la VRAM
	ld l,a			;7e6f
	ld a,c			;7e70
	out (098h),a		;7e71   ; a la VRAM
	add a,004h		;7e73
	ld c,a			;7e75
	out (098h),a		;7e76   ; a la VRAM
	djnz fila_sprites_e3		;7e78   ; fila_sprites_e3: B sprites seguidos, de 16 en 16 puntos
	ret			;7e7a
puesto_e3:		; En que puesto del Mundial va el piloto A
	ld c,000h		;7e7b
	ld hl,0d05ah		;7e7d   ; 0xD05A la clasificacion: ocho pilotos
puesto2_e3:		; Lo busca
	cp (hl)			;7e80
	jr z,puesto3_e3		;7e81   ; puesto3_e3: En A
	inc hl			;7e83
	inc c			;7e84
	jr puesto2_e3		;7e85   ; puesto2_e3: Lo busca
puesto3_e3:		; En A
	ld a,c			;7e87
	ret			;7e88
espera_larga_e3:		; Una pausa
	ei			;7e89
	push bc			;7e8a
	ld b,028h		;7e8b
espera_larga2_e3:		; Una vuelta
	call espera_vuelta_e3		;7e8d   ; espera_vuelta_e3: Tiempo
	djnz espera_larga2_e3		;7e90   ; espera_larga2_e3: Una vuelta
	pop bc			;7e92
	ret			;7e93
espera_vuelta_e3:		; Tiempo
	push bc			;7e94
	ld c,012h		;7e95
espera_vuelta2_e3:		; 256 veces
	ld b,000h		;7e97
espera_vuelta3_e3:		; Tiempo
	push hl			;7e99
	pop hl			;7e9a
	djnz espera_vuelta3_e3		;7e9b   ; espera_vuelta3_e3: Tiempo
	dec c			;7e9d
	jr nz,espera_vuelta2_e3		;7e9e   ; espera_vuelta2_e3: 256 veces
	pop bc			;7ea0
	ret			;7ea1
llena_v_e3:		; BC veces A
	out (098h),a		;7ea2   ; a la VRAM
	dec c			;7ea4
	jr nz,llena_v_e3		;7ea5   ; llena_v_e3: BC veces A
	djnz llena_v_e3		;7ea7   ; llena_v_e3: BC veces A
	ret			;7ea9
vram_pag_e3:		; Escritura en la pagina oculta
	ld a,(0d010h)		;7eaa   ; 0xD010 0x40: que pagina se pinta
	add a,h			;7ead
vram_pag2_e3:		; R#14 y la direccion
	rla			;7eae
	rla			;7eaf
	rla			;7eb0
	and 007h		;7eb1   ; 0 a 7
	di			;7eb3
	out (099h),a		;7eb4
	ld a,08eh		;7eb6   ; R#14
	out (099h),a		;7eb8
	ld a,l			;7eba
	out (099h),a		;7ebb   ; al VDP
	ld a,h			;7ebd
	and 03fh		;7ebe
	or 040h		;7ec0
	out (099h),a		;7ec2   ; al VDP
	ret			;7ec4

; ----------------------------------------------------------------------
; DATOS resto_e3b4: Lo que hubiera en el sector. Nadie lo lee
;   0x7ec5..0x7ed1  (12 bytes)
DATA_resto_e3b4:
	defb 0b7h,0cdh,0d1h,07eh,01ah,013h,0d3h,098h,010h,0fah,0fbh,0c9h	; 7ec5  ...~........

; ======================================================================
; CODIGO 0x7ed1..0x7f01  (48 bytes)
; ======================================================================


vram_abajo_e3:		; En los 64 KB de abajo
	or a			;7ed1
	ld a,h			;7ed2
	jr $-37		;7ed3
espera_boton_e3:		; Una pausa, y espera un boton
	call espera_larga_e3		;7ed5   ; espera_larga_e3: Una pausa
espera_boton2_e3:		; Mando o teclado
	call 0c027h		;7ed8   ; b02 r_mando1: Jugador 1 por el mando 1
	ld b,a			;7edb
	push bc			;7edc
	call 0c021h		;7edd   ; b02 r_teclas1: Jugador 1 por el teclado
	pop bc			;7ee0
	or b			;7ee1
	jr z,espera_boton2_e3		;7ee2   ; espera_boton2_e3: Mando o teclado
	ret			;7ee4
linea_nueva_e3:		; A la linea siguiente
	ld hl,07f01h		;7ee5
linea_nueva2_e3:		; Mira en que linea esta
	push de			;7ee8
	ld c,(hl)			;7ee9
	inc hl			;7eea
	ld b,(hl)			;7eeb
	inc hl			;7eec
	ex de,hl			;7eed   ; cambia DE y HL
	or a			;7eee   ; sin acarreo
	sbc hl,bc		;7eef
	jr c,linea_nueva3_e3		;7ef1   ; linea_nueva3_e3: Su principio
	ld a,l			;7ef3   ; ¿HL = 0?
	or h			;7ef4
	jr z,linea_nueva4_e3		;7ef5   ; linea_nueva4_e3: Vuelve
	ex de,hl			;7ef7   ; cambia DE y HL
	pop de			;7ef8
	jr linea_nueva2_e3		;7ef9   ; linea_nueva2_e3: Mira en que linea esta
linea_nueva3_e3:		; Su principio
	ld e,c			;7efb
	ld d,b			;7efc
	pop bc			;7efd
	push de			;7efe
linea_nueva4_e3:		; Vuelve
	pop de			;7eff
	ret			;7f00

; ----------------------------------------------------------------------
; DATOS lineas_e3: Donde empieza cada linea
;   0x7f01..0x7f15  (20 bytes)
DATA_lineas_e3:
	defb 0c8h,0c8h,088h,0c9h,048h,0cah,008h,0cbh,0c8h,0cbh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f01  ....H...........
	defb 0ffh,0ffh,0ffh,0ffh	; 7f11

; ----------------------------------------------------------------------
; DATOS resto_e3b5: Lo que hubiera en el sector. Nadie lo lee
;   0x7f15..0x8000  (235 bytes)
DATA_resto_e3b5:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f15  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f25  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f35  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f45  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f55  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f65  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,01ch,000h,000h,003h,0c0h	; 7f75  ................
	defb 0f0h,038h,01ch,00ch,00eh,006h,006h,006h,006h,00ch,00ch,018h,030h,060h,080h,021h	; 7f85  .8..........0`.!
	defb 0b0h,07fh,0d5h,04eh,023h,046h,023h,0ebh,0b7h,0edh,042h,038h,008h,07dh,0b4h,028h	; 7f95  ...N#F#...B8.}.(
	defb 008h,0ebh,0d1h,018h,0edh,059h,050h,0c1h,0d5h,0d1h,0c9h,0c8h,0c8h,088h,0c9h,048h	; 7fa5  .....YP........H
	defb 0cah,008h,0cbh,0c8h,0cbh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fb5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fc5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fd5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fe5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ff5  ...........
