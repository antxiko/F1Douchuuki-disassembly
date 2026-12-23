; ==========================================================================
; F1 Douchuuki - Namcot (1990) - MSX2 - disquete - 44: detras del residente
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08c00


; ----------------------------------------------------------------------
; DATOS resto_8c00: El residente se copia hasta CBFF; esto no lo lee nadie
;   0x8c00..0x9000  (1024 bytes)
DATA_resto_8c00:
	defb 0f9h,075h,0f7h,032h,0dbh,086h,05ch,001h,0b4h,03bh,0cdh,021h,072h,0ech,088h,05ch	; 8c00  .u.2..\....!r..\
	defb 001h,0e8h,051h,004h,046h,089h,036h,0b9h,042h,0bfh,05ch,000h,0b8h,002h,029h,0cdh	; 8c10  ..Q.F.6.B.\...).
	defb 021h,0c3h,093h,0c3h,033h,0dbh,0e8h,08dh,0feh,03ah,006h,0c7h,040h,075h,0f3h,081h	; 8c20  !...3....:..@u..
	defb 0cbh,000h,080h,046h,0e8h,07fh,0feh,03ch,00dh,074h,0e7h,046h,0e8h,019h,0fdh,0bfh	; 8c30  ...F...<.t.F....
	defb 026h,03eh,0b9h,005h,000h,090h,0f2h,0aeh,075h,009h,0b8h,001h,000h,0d3h,0e0h,00bh	; 8c40  &>......u.......
	defb 0d8h,0ebh,0d3h,0ebh,0d1h,0bah,0dbh,037h,0e9h,0f2h,000h,0e9h,08ah,000h,00ah,0c0h	; 8c50  .......7........
	defb 074h,0f9h,0bfh,0fch,03ch,033h,0c9h,0beh,03eh,041h,08ah,00dh,047h,0e3h,0ech,03ah	; 8c60  t...<3..>A..G..:
	defb 00eh,03dh,041h,075h,006h,089h,00eh,012h,042h,0f3h,0a6h,09fh,003h,0f9h,08ah,005h	; 8c70  .=Au....B.......
	defb 0a2h,0d5h,040h,047h,08bh,01dh,047h,047h,09eh,075h,0dch,0e8h,0d2h,002h,0f6h,006h	; 8c80  ..@G..GG.u......
	defb 0d5h,040h,001h,074h,00bh,0a0h,0d8h,040h,00ah,006h,0d9h,040h,03ch,0ffh,074h,0b5h	; 8c90  .@.t...@...@<.t.
	defb 0beh,024h,03fh,0e8h,010h,0feh,003h,036h,012h,042h,0bfh,081h,000h,033h,0c9h,0ach	; 8ca0  .$?....6.B...3..
	defb 0aah,03ch,00dh,074h,003h,041h,0ebh,0f7h,088h,00eh,080h,000h,0f6h,006h,0d5h,040h	; 8cb0  .<.t.A.........@
	defb 002h,075h,00bh,0e8h,00dh,000h,075h,006h,0bah,048h,038h,0e9h,07fh,000h,0ffh,0d3h	; 8cc0  .u....u..H8.....
	defb 0e9h,021h,0e8h,057h,0bfh,081h,000h,0beh,080h,000h,0ach,08ah,0c8h,032h,0edh,0a0h	; 8cd0  .!.W.........2..
	defb 0c7h,040h,03ch,000h,0f2h,0aeh,05fh,0c3h,0c6h,006h,0d6h,040h,000h,08ah,016h,0e3h	; 8ce0  .@<..._....@....
	defb 040h,088h,016h,03dh,041h,0bfh,0ebh,03fh,0c6h,005h,000h,0e8h,042h,009h,00bh,0c0h	; 8cf0  @..=A..?....B...
	defb 074h,00bh,03dh,004h,000h,07ch,003h,0ebh,007h,090h,0e9h,088h,0ech,0ebh,039h,090h	; 8d00  t.=..|........9.
	defb 0e8h,04dh,002h,08eh,006h,0d3h,040h,0b4h,049h,0cdh,021h,08eh,006h,0c3h,040h,026h	; 8d10  .M....@.I.!...@&
	defb 0feh,006h,06bh,00ch,026h,0c6h,006h,071h,00ch,000h,0bfh,05ch,000h,08bh,0f7h,0b9h	; 8d20  ..k.&..q...\....
	defb 052h,000h,0f3h,0a5h,0bah,0ebh,03fh,0bbh,07bh,00dh,0b8h,000h,04bh,08ch,0c1h,08eh	; 8d30  R.....?.{...K...
	defb 0d1h,0bch,08dh,007h,0ffh,02eh,0c9h,040h,00eh,01fh,0bah,0c8h,035h,0e8h,048h,019h	; 8d40  .......@....5.H.
	defb 0e9h,0a1h,0e7h,033h,0c9h,08eh,006h,0c3h,040h,0beh,024h,03fh,08bh,0feh,0ach,03ch	; 8d50  ...3....@.$?...<
	defb 022h,075h,004h,0feh,0c5h,0ebh,0f7h,03ch,00dh,075h,0f3h,051h,08bh,0f7h,0ach,0e8h	; 8d60  "u.....<.u.Q....
	defb 0c0h,0fbh,074h,00fh,08ah,0e0h,0ach,03dh,040h,081h,075h,0f2h,0c7h,044h,0feh,020h	; 8d70  ..t....=@.u..D.
	defb 020h,0ebh,0ebh,03ch,022h,075h,00dh,0feh,0cdh,074h,0e3h,0ach,03ch,022h,075h,0fbh	; 8d80   ..<"u...t..<"u.
	defb 0feh,0cdh,0ebh,0dah,03ch,00dh,075h,0d6h,059h,08bh,0f7h,0ach,0e8h,093h,0fbh,074h	; 8d90  ....<.u.Y......t
	defb 00dh,088h,005h,047h,0ach,088h,005h,047h,0feh,0c1h,0feh,0c1h,0ebh,0edh,03ch,022h	; 8da0  ...G...G......<"
	defb 075h,010h,0feh,0cdh,074h,00ch,088h,005h,047h,0feh,0c1h,0ach,03ch,022h,075h,0f6h	; 8db0  u...t...G...<"u.
	defb 0feh,0cdh,03ah,006h,0fch,03dh,075h,051h,038h,004h,075h,006h,0ach,026h,0feh,006h	; 8dc0  ..:..=uQ8.u..&..
	defb 07ch,00ch,0e8h,0e1h,0fch,03ch,00dh,075h,00dh,0c6h,005h,00dh,026h,0c7h,006h,07dh	; 8dd0  |....<.u....&..}
	defb 00ch,009h,000h,0e9h,0b1h,000h,057h,0bfh,07dh,00ch,08bh,0dfh,006h,051h,0b9h,050h	; 8de0  ......W.}....Q.P
	defb 000h,0ach,03ch,00dh,074h,020h,0e8h,0c5h,0fch,074h,01bh,03ah,006h,0c7h,040h,074h	; 8df0  ..<.t ...t.:..@t
	defb 015h,03ah,006h,0fch,03dh,074h,00fh,03ah,006h,0fbh,03dh,074h,009h,03ah,006h,0fah	; 8e00  .:..=t.:..=t.:..
	defb 03dh,074h,003h,0aah,0e2h,0dbh,059h,0ebh,05ah,03ah,006h,0fbh,03dh,075h,01fh,08bh	; 8e10  =t....Y.Z:..=u..
	defb 0deh,0e8h,092h,0fch,03ch,00dh,075h,00bh,0c6h,005h,00dh,0c7h,006h,06eh,040h,009h	; 8e20  ....<.u......n@.
	defb 000h,0ebh,064h,057h,0bfh,06eh,040h,08bh,0dfh,006h,00eh,007h,0ebh,0afh,08ah,0e0h	; 8e30  ..dW.n@.........
	defb 080h,0fch,07ch,074h,006h,03ah,026h,0fah,03dh,075h,03fh,026h,080h,03eh,0d2h,00ch	; 8e40  ..|t.:&.=u?&.>..
	defb 000h,075h,005h,026h,0d0h,026h,06eh,00ch,026h,0feh,006h,0d2h,00ch,0e8h,056h,0fch	; 8e50  .u.&.&n.&.....V.
	defb 03ch,00dh,074h,00ah,03ch,07ch,074h,006h,03ah,006h,0fah,03dh,075h,01ch,006h,01fh	; 8e60  <.t.<|t.:..=u...
	defb 0e9h,01eh,002h,086h,0e0h,0b0h,03ah,02bh,0dfh,083h,0fbh,0ffh,074h,007h,026h,038h	; 8e70  ......:+....t.&8
	defb 045h,0ffh,075h,001h,04fh,032h,0c0h,0aah,007h,05fh,088h,025h,047h,080h,0fch,00dh	; 8e80  E.u.O2..._.%G...
	defb 074h,005h,0feh,0c1h,0e9h,004h,0ffh,026h,080h,03eh,0d2h,00ch,000h,074h,014h,0bfh	; 8e90  t......&.>...t..
	defb 0f6h,00ch,026h,089h,03eh,0f4h,00ch,0beh,024h,03fh,0e8h,009h,0fch,0ach,0aah,03ch	; 8ea0  ..&.>...$?.....<
	defb 00dh,075h,0fah,088h,00eh,023h,03fh,026h,080h,03eh,0d2h,00ch,000h,00eh,007h,0c3h	; 8eb0  .u...#?&.>......
	defb 0beh,080h,000h,0ach,032h,0e4h,0a3h,010h,042h,089h,036h,012h,042h,0c6h,006h,0bbh	; 8ec0  ....2...B.6.B...
	defb 042h,000h,0c6h,006h,0b7h,042h,000h,08bh,036h,012h,042h,08bh,00eh,010h,042h,08bh	; 8ed0  B....B..6.B...B.
	defb 0d6h,0e3h,04fh,051h,056h,0e8h,03ch,0fdh,0a3h,014h,042h,05bh,02bh,0deh,059h,003h	; 8ee0  ..OQV.<...B[+.Y.
	defb 0cbh,08bh,0d6h,0c6h,006h,06fh,044h,000h,0e3h,038h,049h,0ach,0e8h,033h,0fah,074h	; 8ef0  .....oD..8I..3.t
	defb 008h,049h,046h,0feh,006h,06fh,044h,0ebh,0efh,0e8h,03dh,0fch,075h,004h,0feh,006h	; 8f00  .IF..oD...=.u...
	defb 0b7h,042h,03ch,03fh,075h,005h,080h,00eh,0bbh,042h,002h,03ah,006h,006h,03eh,075h	; 8f10  .B<?u....B.:..>u
	defb 005h,080h,00eh,0bbh,042h,002h,0e8h,095h,0fbh,074h,006h,03ah,006h,0c7h,040h,075h	; 8f20  ....B....t.:..@u
	defb 0c2h,04eh,032h,0c0h,086h,004h,046h,03ch,00dh,075h,002h,088h,004h,089h,036h,012h	; 8f30  .N2...F<.u....6.
	defb 042h,089h,00eh,010h,042h,0c3h,0beh,080h,000h,0ach,00ah,0c0h,074h,0f7h,0e8h,003h	; 8f40  B...B.......t...
	defb 000h,03ch,00dh,0c3h,0ach,0e8h,066h,0fbh,075h,004h,03ch,03bh,075h,0f6h,04eh,0c3h	; 8f50  .<....f.u.<.u.N.
	defb 01eh,052h,050h,053h,051h,02eh,08eh,01eh,0c3h,040h,080h,03eh,0d2h,00ch,000h,075h	; 8f60  .RPSQ....@.>...u
	defb 00dh,0f6h,006h,078h,00ch,0ffh,075h,006h,0e8h,009h,000h,0e8h,054h,000h,059h,05bh	; 8f70  ...x..u.....T.Y[
	defb 058h,05ah,01fh,0c3h,02eh,080h,03eh,06eh,040h,000h,074h,0f7h,01eh,00eh,01fh,0bah	; 8f80  XZ....>n@.t.....
	defb 06eh,040h,0b8h,000h,03dh,08bh,0d8h,0cdh,021h,01fh,072h,00bh,08bh,0d8h,0b0h,0ffh	; 8f90  n@..=...!.r.....
	defb 086h,047h,018h,0a2h,018h,000h,0c3h,00eh,01fh,0e8h,079h,000h,03dh,041h,000h,074h	; 8fa0  .G........y.=A.t
	defb 008h,080h,0ffh,03dh,074h,006h,0bah,0ceh,036h,0e9h,091h,0fdh,0bah,026h,036h,03dh	; 8fb0  ...=t...6....&6=
	defb 002h,000h,074h,0f5h,0bah,074h,036h,03dh,005h,000h,074h,0edh,0bah,056h,036h,0e9h	; 8fc0  ..t..t6=..t..V6.
	defb 07bh,0fdh,080h,03eh,07dh,00ch,000h,074h,03dh,080h,03eh,07ch,00ch,000h,074h,01fh	; 8fd0  {..>}..t=.>|..t.
	defb 0bah,07dh,00ch,0b8h,001h,03dh,050h,0cdh,021h,05bh,072h,00dh,033h,0d2h,033h,0c9h	; 8fe0  .}...=P.![r.3.3.
	defb 08bh,0d8h,0b8h,002h,042h,0cdh,021h,0ebh,015h,03dh,005h,000h,0f9h,074h,0a8h,0bah	; 8ff0  ....B.!..=...t..
