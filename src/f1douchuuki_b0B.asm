; ==========================================================================
; F1 Douchuuki - Namcot (1990) - MSX2 - disquete - 0B: modulo 0B
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x06000


; ----------------------------------------------------------------------
; DATOS panel_dibujos: Dibujos y colores del panel, comprimidos: empiezan en
;   0A (5BB0, 5CFC, 5E2E y 5F96) y siguen aqui (6082 y 61DC)
;   0x6000..0x6309  (777 bytes)

; ----------------------------------------------------------------------
; ===== DIBUJOS DEL PANEL Y PIEZAS DE LA PISTA =====
; ----------------------------------------------------------------------
DATA_panel_dibujos:
	defb 07ah,07ah,001h,077h,077h,001h,07ah,0aah,0aah,002h,07ah,07ah,001h,0f7h,077h,07ah	; 6000  zz.ww.z...zz..wz
	defb 0aah,0aah,002h,06ah,06ah,001h,07ah,07ah,006h,00ah,07ah,07ah,00bh,06ah,06ah,004h	; 6010  ...jj.zz..zz.jj.
	defb 07ah,07ah,006h,00ah,00ah,00fh,07ah,07ah,00fh,06ah,06ah,007h,00ah,00ah,007h,07fh	; 6020  zz....zz.jj.....
	defb 07fh,04fh,00ah,00ah,001h,07ah,07ah,005h,0a0h,0a0h,007h,00ah,00ah,007h,050h,050h	; 6030  .O...zz.......PP
	defb 006h,0a0h,050h,050h,006h,0a0h,050h,050h,006h,0a0h,050h,050h,006h,0a0h,00ah,00ah	; 6040  ..PP..PP..PP....
	defb 007h,07ah,07ah,007h,00ah,00ah,007h,0aah,0aah,001h,00ah,00ah,005h,0aah,0aah,001h	; 6050  .zz.............
	defb 00ah,0a0h,0a0h,004h,0aah,0aah,001h,00ah,0a0h,0a0h,004h,0aah,0aah,001h,00ah,0a0h	; 6060  ................
	defb 0a0h,004h,0aah,0aah,001h,00ah,0a0h,0a0h,004h,0aah,0aah,001h,00ah,00ah,005h,059h	; 6070  ...............Y
	defb 059h,059h,07ah,07ah,007h,00ah,00ah,002h,07ah,07ah,002h,00ah,00ah,004h,07ah,07ah	; 6080  YYzz....zz....zz
	defb 004h,0a0h,0a0h,001h,00ah,0aah,0aah,002h,07ah,07ah,001h,0a0h,0a0h,001h,00ah,0aah	; 6090  ........zz......
	defb 0aah,002h,07ah,07ah,001h,0a0h,0a0h,001h,00ah,0aah,0aah,001h,07ah,07ah,002h,0a0h	; 60a0  ..zz........zz..
	defb 0a0h,001h,00ah,0aah,0aah,002h,07ah,07ah,001h,00ah,00ah,002h,0aah,0aah,004h,07ah	; 60b0  ......zz.......z
	defb 07ah,007h,00ah,00ah,007h,07ah,07ah,003h,00ah,00ah,003h,07ah,07ah,003h,00ah,005h	; 60c0  z....zz....zz...
	defb 005h,002h,07ah,07ah,003h,00ah,005h,005h,002h,07ah,07ah,002h,0aah,0a0h,050h,050h	; 60d0  ..zz.....zz...PP
	defb 002h,07ah,07ah,003h,0a0h,050h,050h,002h,0aah,0aah,003h,00ah,00ah,003h,07ah,07ah	; 60e0  .zz..PP.......zz
	defb 008h,00ah,00ah,007h,0aah,0aah,005h,00ah,00ah,001h,0aah,0aah,005h,00ah,00ah,001h	; 60f0  ................
	defb 0aah,0aah,005h,00ah,0a0h,0aah,0aah,005h,00ah,0a0h,0aah,0aah,005h,00ah,00ah,001h	; 6100  ................
	defb 0aah,0aah,005h,00ah,0aah,0aah,001h,07ah,0aah,0aah,004h,00ah,00ah,002h,07ah,0aah	; 6110  .......z......z.
	defb 0aah,003h,00ah,00ah,003h,0aah,0aah,003h,03ch,03ch,002h,00ah,0aah,0aah,003h,03ch	; 6120  ........<<.....<
	defb 03ch,002h,00ah,0aah,0aah,003h,03ch,03ch,002h,00ah,0aah,0aah,003h,03ch,03ch,002h	; 6130  <.....<<.....<<.
	defb 00ah,0aah,0aah,003h,00ah,00ah,003h,0aah,0aah,004h,07ah,07ah,001h,06ah,06ah,004h	; 6140  ..........zz.jj.
	defb 0aah,0a7h,0a7h,001h,0a0h,0a0h,004h,0aah,07ah,07ah,006h,0aah,0aah,027h,06ah,06ah	; 6150  ........zz...'jj
	defb 004h,0aah,07ah,07ah,001h,0a0h,0a0h,002h,0a6h,0a6h,001h,0aah,06ah,06ah,001h,07ah	; 6160  ..zz........jj.z
	defb 07ah,004h,00ah,06ah,06ah,001h,0aah,0aah,005h,06ah,06ah,001h,0aah,0aah,005h,06ah	; 6170  z..jj....jj....j
	defb 06ah,001h,0aah,0aah,005h,06ah,06ah,001h,0aah,0aah,005h,06ah,06ah,001h,0aah,0aah	; 6180  j....jj....jj...
	defb 005h,06ah,06ah,001h,07ah,07ah,007h,07fh,07fh,02fh,06ah,06ah,007h,07ah,07ah,002h	; 6190  .jj.zz.../jj.zz.
	defb 0aah,0aah,004h,077h,077h,001h,07ah,0aah,0aah,004h,077h,077h,001h,07ah,0aah,0aah	; 61a0  ...ww.z...ww.z..
	defb 002h,07ah,07ah,004h,0aah,0aah,002h,06ah,06ah,001h,07ah,07ah,002h,0aah,0aah,002h	; 61b0  .zz....jj.zz....
	defb 06ah,06ah,001h,07ah,07ah,002h,0aah,0aah,002h,06ah,06ah,001h,07ah,07ah,002h,0aah	; 61c0  jj.zz....jj.zz..
	defb 0aah,002h,06ah,06ah,002h,07ah,0aah,0aah,005h,059h,059h,059h,00ah,00ah,00fh,07ah	; 61d0  ..jj.z...YYY...z
	defb 07ah,007h,0a7h,0a7h,005h,0aah,0aah,001h,07ah,07ah,001h,0a7h,0a7h,002h,07ah,07ah	; 61e0  z.......zz....zz
	defb 001h,0a7h,00ah,00ah,007h,07fh,07fh,04fh,07ah,07ah,006h,0aah,0a0h,0a0h,007h,00ah	; 61f0  .......Ozz......
	defb 00ah,007h,050h,050h,006h,0a0h,050h,050h,006h,0a0h,050h,050h,006h,0a0h,050h,050h	; 6200  ..PP..PP..PP..PP
	defb 006h,0a0h,00ah,00ah,007h,07ah,07ah,006h,00ah,00ah,008h,0aah,0aah,001h,00ah,00ah	; 6210  .....zz.........
	defb 005h,0aah,0aah,001h,0a0h,0a0h,005h,0aah,0aah,001h,0a0h,0a0h,005h,0aah,0aah,001h	; 6220  ................
	defb 000h,0a0h,0a0h,004h,0aah,0aah,001h,000h,0a0h,0a0h,004h,0aah,0aah,001h,00ah,00ah	; 6230  ................
	defb 005h,07ah,07ah,006h,07fh,00ah,00ah,002h,07ah,07ah,002h,00ah,00ah,004h,0aah,0aah	; 6240  .zz.....zz......
	defb 004h,0a0h,0a0h,002h,0aah,0aah,002h,07ah,07ah,001h,0a0h,0a0h,002h,0aah,0aah,002h	; 6250  .......zz.......
	defb 07ah,07ah,001h,0a0h,0a0h,001h,000h,0aah,0aah,002h,07ah,0aah,0a0h,0a0h,001h,000h	; 6260  zz........z.....
	defb 0aah,0aah,002h,07ah,07ah,001h,00ah,00ah,002h,0aah,0aah,004h,07ah,07ah,006h,00ah	; 6270  ...zz.......zz..
	defb 00ah,008h,0aah,0aah,003h,00ah,00ah,003h,07ah,07ah,003h,0a0h,050h,050h,002h,07ah	; 6280  ........zz..PP.z
	defb 07ah,003h,0a0h,050h,050h,002h,0aah,0aah,003h,0a0h,050h,050h,002h,07ah,07ah,003h	; 6290  z..PP.....PP.zz.
	defb 0a0h,050h,050h,002h,0aah,0aah,003h,00ah,00ah,003h,07ah,07ah,006h,000h,07ah,00ah	; 62a0  .PP.......zz..z.
	defb 00ah,007h,0aah,0aah,005h,00ah,0a0h,0aah,0aah,005h,0a0h,0a0h,001h,0aah,0aah,005h	; 62b0  ................
	defb 0a0h,0a0h,001h,0aah,0aah,005h,0a0h,0a0h,001h,0aah,0aah,005h,0a0h,00ah,0aah,0aah	; 62c0  ................
	defb 005h,00ah,06ah,07ah,07ah,005h,000h,00ah,00ah,002h,07ah,0aah,0aah,003h,00ah,00ah	; 62d0  ..jzz.....z.....
	defb 003h,0aah,0aah,003h,03ch,03ch,002h,0a0h,0aah,0aah,003h,03ch,03ch,002h,0a0h,0aah	; 62e0  ....<<.....<<...
	defb 0aah,003h,03ch,03ch,002h,0a0h,0aah,0aah,003h,03ch,03ch,002h,0a0h,0aah,0aah,003h	; 62f0  ..<<.....<<.....
	defb 00ah,00ah,003h,0aah,0aah,003h,059h,059h,059h	; 6300  ......YYY

; ----------------------------------------------------------------------
; DATOS panel_casillas: El panel: 24 filas de ocho casillas
;   0x6309..0x63c9  (192 bytes)
DATA_panel_casillas:
	defb 0c0h,0c0h,0c0h,0c0h,0c4h,0c5h,0c6h,0c7h	; 6309  ........
	defb 0c8h,0c9h,0cah,0cbh,0cch,0cdh,0ceh,0cfh	; 6311  ........
	defb 0d0h,0d1h,0d2h,0d3h,0d4h,0d5h,0d6h,0d7h	; 6319  ........
	defb 0d8h,0d9h,0dah,0dbh,0dbh,0dbh,0deh,0dfh	; 6321  ........
	defb 0e0h,0e1h,0e2h,0ffh,0ffh,0ffh,0e4h,0c0h	; 6329  ........
	defb 0c0h,0f0h,0c2h,0dch,0dch,0dch,0c1h,0c3h	; 6331  ........
	defb 0c0h,0f1h,0f2h,0f3h,0f4h,0f5h,0f6h,0e4h	; 6339  ........
	defb 0f8h,0f9h,0fah,0fbh,0fch,0fdh,0feh,0ffh	; 6341  ........
	defb 0c0h,0c1h,0c2h,0c3h,0c4h,0c5h,0c6h,0c7h	; 6349  ........
	defb 0c8h,0c9h,0cah,0cbh,0cch,0cdh,0ceh,0cfh	; 6351  ........
	defb 0d0h,0d1h,0d2h,0d3h,0d4h,0d5h,0d6h,0d7h	; 6359  ........
	defb 0d8h,0d9h,0dah,0dbh,0dch,0ddh,0deh,0dfh	; 6361  ........
	defb 0e0h,0e1h,0e2h,0e3h,0e4h,0e5h,0e6h,0e7h	; 6369  ........
	defb 0e8h,0e9h,0eah,0ebh,0ech,0edh,0eeh,0efh	; 6371  ........
	defb 0f0h,0f1h,0f2h,0f3h,0f4h,0f5h,0f6h,0f7h	; 6379  ........
	defb 0f8h,0f9h,0fah,0fbh,0fch,0fdh,0feh,0ffh	; 6381  ........
	defb 0c0h,0c1h,0c2h,0ffh,0ffh,0ffh,0d7h,0c0h	; 6389  ........
	defb 0c0h,0d0h,0d8h,0e0h,0e0h,0e0h,0f8h,0e8h	; 6391  ........
	defb 0c0h,0d1h,0d2h,0d3h,0d4h,0d5h,0d6h,0d7h	; 6399  ........
	defb 0c0h,0d9h,0dah,0dbh,0dch,0ddh,0deh,0dfh	; 63a1  ........
	defb 0c0h,0e1h,0e2h,0e3h,0e4h,0e5h,0e6h,0e7h	; 63a9  ........
	defb 0c0h,0e9h,0eah,0ebh,0ech,0edh,0eeh,0efh	; 63b1  ........
	defb 0c0h,0f1h,0f2h,0f3h,0f4h,0f5h,0f6h,0f7h	; 63b9  ........
	defb 0c0h,0f9h,0fah,0fbh,0fch,0fdh,0feh,0ffh	; 63c1  ........

; ----------------------------------------------------------------------
; DATOS tramo_centro: Para cada tipo de fila, donde cae el centro de la pista
;   (abajo) y lo ancha que es (arriba)
;   0x63c9..0x647a  (177 bytes)
DATA_tramo_centro:
	defb 04dh,04dh,04dh,04dh,06bh,06bh,06bh,06bh,08ah,08ah,08ah,08ah,04dh,04dh,04dh,06bh	; 63c9  MMMMkkkk....MMMk
	defb 06bh,06bh,04dh,05ch,06bh,06ch,07bh,08ah,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh	; 63d9  kkM\kl{.kkkkkkkk
	defb 06bh,06bh,06bh,06bh,06eh,06dh,06ch,06bh,06ah,06ah,06ah,06ah,06dh,06ch,06bh,06bh	; 63e9  kkkknmlkjjjjmlkk
	defb 06ch,06dh,06eh,06eh,06eh,06eh,06eh,06ch,06dh,06eh,06dh,06ch,05ch,05bh,05ch,05bh	; 63f9  lmnnnnnlmnml\[\[
	defb 05bh,06ah,06bh,06bh,06bh,06bh,06ch,05ch,05dh,05dh,05eh,05eh,06eh,06bh,06bh,06bh	; 6409  [jkkkkl\]]^^nkkk
	defb 06ah,06ah,06ah,06ah,06ah,06ah,06ah,06ah,06ah,069h,069h,06ah,06ah,06ah,06ah,06ah	; 6419  jjjjjjjjjiijjjjj
	defb 06ah,06ah,06ah,06ah,06ah,06ah,06ah,06ah,06bh,06bh,06bh,06bh,06bh,068h,068h,068h	; 6429  jjjjjjjjkkkkkhhh
	defb 068h,068h,068h,068h,068h,068h,068h,06bh,06bh,06bh,06bh,06ch,06ch,06ch,06ch,06ch	; 6439  hhhhhhhkkkklllll
	defb 06ch,05dh,06ch,069h,069h,069h,069h,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh	; 6449  l]liiiikkkkkkkkk
	defb 06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh	; 6459  kkkkkkkkkkkkkkkk
	defb 06bh,06bh,06bh,06ah,06ah,06ah,06ah,06ah,06ah,06ah,06ah,06bh,06bh,06bh,06bh,04bh	; 6469  kkkjjjjjjjjkkkkK
	defb 04bh	; 6479

; ----------------------------------------------------------------------
; DATOS pieza_limites: Los limites de los codigos: once lisas y siete series
;   0x647a..0x648c  (18 bytes)
DATA_pieza_limites:
	defb 008h,010h,018h,020h,028h,030h,038h,040h,048h,050h,058h,05eh,07dh,0a5h,0c4h,0dah	; 647a  ... (08@HPX^}...
	defb 0f3h,0fah	; 648a

; ----------------------------------------------------------------------
; DATOS p_series: Las siete series de casillas
;   0x648c..0x649a  (14 bytes)
DATA_p_series:
	defw 064a5h,064abh,064e9h,06561h,065ddh,0664bh,066e1h	; 648c

; ----------------------------------------------------------------------
; DATOS lisas: La casilla de cada pieza lisa
;   0x649a..0x64a5  (11 bytes)
DATA_lisas:
	defb 045h,044h,00fh,00eh,039h,038h,037h,036h,01ch,000h,01dh	; 649a  ED..9876...

; ----------------------------------------------------------------------
; DATOS series: Las casillas de las series
;   0x64a5..0x6712  (621 bytes)
DATA_series:
	defb 010h,011h,014h,015h,018h,01ah,012h,0feh,013h,0feh,016h,0fdh,017h,0fdh,019h,0fch	; 64a5  ................
	defb 01bh,0fbh,0f9h,0f7h,0e8h,0efh,0f1h,0efh,0f6h,0f2h,0f6h,0f4h,0ech,0eah,026h,0f5h	; 64b5  ..............&.
	defb 032h,034h,033h,035h,041h,048h,042h,049h,01dh,010h,01dh,011h,038h,03bh,039h,03ch	; 64c5  2435AHBI....8.9<
	defb 03ah,03dh,03eh,041h,03fh,042h,040h,043h,046h,047h,036h,038h,037h,039h,048h,04bh	; 64d5  :=>A?B@CFG6879HK
	defb 049h,04ch,04ah,04dh,000h,001h,000h,000h,002h,000h,000h,003h,000h,048h,04bh,04eh	; 64e5  ILJM.........HKN
	defb 049h,04ch,04fh,04ah,04dh,050h,03ah,03fh,046h,03bh,040h,047h,03ch,043h,04ah,03dh	; 64f5  ILOJMP:?F.@G<CJ=
	defb 044h,04bh,04dh,054h,05bh,04eh,055h,05ch,04fh,056h,05dh,050h,057h,05dh,051h,058h	; 6505  DKMT[NU\OV]PW]QX
	defb 05eh,052h,059h,05fh,020h,022h,024h,021h,023h,025h,02ah,028h,026h,02bh,029h,027h	; 6515  ^RY_ "$!#%*(&+)'
	defb 024h,022h,020h,025h,023h,021h,026h,028h,02ah,027h,029h,02bh,023h,0f1h,0efh,020h	; 6525  $" %#!&(*')+#..
	defb 0f9h,0f7h,0fah,0f8h,023h,0fah,0f8h,025h,0f0h,0eeh,020h,0ech,0e9h,024h,020h,0f9h	; 6535  ....#..%.. ..$ .
	defb 0f7h,024h,0f5h,0f3h,0f6h,0f2h,027h,027h,0edh,0ebh,02bh,0edh,0ebh,01dh,01dh,010h	; 6545  .$....''..+.....
	defb 032h,034h,01dh,033h,035h,01dh,01dh,032h,034h,01dh,033h,035h,032h,034h,01dh,010h	; 6555  24.35..24.3524..
	defb 012h,0feh,032h,034h,033h,035h,01dh,011h,013h,0feh,033h,035h,023h,022h,021h,020h	; 6565  ..2435....35#"!
	defb 020h,021h,022h,023h,024h,025h,026h,027h,027h,026h,025h,024h,005h,008h,005h,008h	; 6575   !"#$%&''&%$....
	defb 006h,009h,006h,009h,004h,007h,004h,007h,048h,050h,058h,011h,049h,051h,059h,010h	; 6585  ........HPX.IQY.
	defb 04ah,052h,05ah,011h,04bh,053h,05bh,010h,04ch,054h,05ch,011h,04dh,055h,05dh,010h	; 6595  JRZ.KS[.LT\.MU].
	defb 04eh,056h,05eh,011h,04fh,057h,05fh,010h,04bh,04eh,000h,000h,04ch,04fh,000h,000h	; 65a5  NV^.OW_.KN..LO..
	defb 04dh,050h,000h,000h,020h,000h,000h,000h,021h,020h,000h,000h,022h,023h,000h,000h	; 65b5  MP.. ...! .."#..
	defb 000h,024h,028h,02ah,023h,000h,000h,000h,01ch,048h,04bh,04eh,01ch,049h,04ch,04fh	; 65c5  .$(*#....HKN.ILO
	defb 01ch,04ah,04dh,050h,0f0h,0eeh,020h,000h,000h,001h,000h,001h,000h,000h,002h,000h	; 65d5  .JMP.. .........
	defb 002h,000h,000h,003h,000h,003h,000h,000h,000h,003h,000h,000h,000h,000h,004h,007h	; 65e5  ................
	defb 000h,000h,000h,005h,008h,000h,000h,000h,0e4h,006h,000h,004h,006h,006h,006h,008h	; 65f5  ................
	defb 004h,007h,004h,007h,000h,004h,007h,000h,000h,000h,000h,006h,009h,006h,009h,005h	; 6605  ................
	defb 008h,000h,000h,000h,000h,000h,000h,0e3h,004h,003h,000h,000h,000h,000h,004h,0e7h	; 6615  ................
	defb 000h,000h,000h,0e4h,006h,0e5h,005h,0e6h,0e2h,005h,0e1h,006h,0e0h,000h,006h,0e0h	; 6625  ................
	defb 000h,000h,000h,004h,007h,004h,007h,005h,007h,007h,007h,009h,000h,024h,025h,029h	; 6635  .............$%)
	defb 02bh,000h,027h,026h,028h,02ah,000h,0e3h,004h,0e2h,005h,0e1h,006h,0e0h,000h,000h	; 6645  +.'&(*..........
	defb 0e3h,004h,0e5h,005h,0e6h,004h,0e7h,000h,004h,0e7h,000h,000h,0e4h,006h,000h,0e4h	; 6655  ................
	defb 006h,0e5h,005h,0e6h,0e2h,005h,0e1h,006h,0e0h,000h,0e5h,005h,0e6h,004h,0e7h,000h	; 6665  ................
	defb 048h,04bh,04eh,049h,04ch,04fh,049h,04ch,04fh,04ah,04dh,050h,04ah,04dh,050h,048h	; 6675  HKNILOILOJMPJMPH
	defb 04bh,04eh,04ah,04dh,050h,01ch,01ch,01ch,048h,04bh,01dh,01dh,048h,04bh,049h,04ch	; 6685  KNJMP...HK..HKIL
	defb 048h,04bh,049h,04ch,04ah,04dh,049h,04ch,04ah,04dh,01dh,01dh,04ah,04dh,01dh,01dh	; 6695  HKILJMILJM..JM..
	defb 01dh,01dh,048h,04bh,01dh,01dh,048h,04bh,049h,04ch,048h,04bh,049h,04ch,04ah,04dh	; 66a5  ..HK..HKILHKILJM
	defb 049h,04ch,04ah,04dh,01dh,01dh,04ah,04dh,048h,04bh,01dh,01dh,01dh,01dh,049h,04ch	; 66b5  ILJM..JMHK....IL
	defb 048h,04bh,048h,04bh,04ah,04dh,049h,04ch,049h,04ch,01dh,01dh,04ah,04dh,04ah,04dh	; 66c5  HKHKJMILIL..JMJM
	defb 01dh,01dh,049h,04ch,01dh,01dh,04ah,04dh,048h,04bh,04ah,04dh,000h,001h,000h,001h	; 66d5  ..IL..JMHKJM....
	defb 000h,001h,000h,000h,002h,000h,002h,000h,002h,000h,000h,003h,000h,003h,000h,003h	; 66e5  ................
	defb 000h,048h,04bh,04eh,01ch,049h,04ch,04fh,049h,04ch,04fh,01ch,04ah,04dh,050h,04ah	; 66f5  .HKN.ILOILO.JMPJ
	defb 04dh,050h,01ch,048h,04bh,04eh,04ah,04dh,050h,01ch,01ch,01ch,01ch	; 6705  MP.HKNJMP....

; ----------------------------------------------------------------------
; DATOS filas: Los tipos de fila: hasta ocho piezas cada uno
;   0x6712..0x6c9a  (1416 bytes)
DATA_filas:
	defb 007h,007h,0a5h,07dh,0a6h,000h,007h,007h	; 6712  ...}....
	defb 007h,007h,0a7h,07eh,0a8h,000h,007h,007h	; 671a  ...~....
	defb 007h,007h,0a5h,07fh,0a6h,000h,007h,007h	; 6722  ........
	defb 007h,007h,0a7h,00ah,0a8h,000h,007h,007h	; 672a  ........
	defb 007h,005h,0a5h,0c4h,0a6h,007h,007h,007h	; 6732  ........
	defb 007h,005h,0a7h,0c5h,0a8h,007h,007h,007h	; 673a  ........
	defb 007h,005h,0a5h,0c6h,0a6h,007h,007h,007h	; 6742  ........
	defb 007h,005h,0a7h,00ch,0a8h,007h,007h,007h	; 674a  ........
	defb 007h,004h,0a5h,0f3h,0a6h,007h,007h,007h	; 6752  ........
	defb 007h,004h,0a7h,0f4h,0a8h,007h,007h,007h	; 675a  ........
	defb 007h,004h,0a5h,0f5h,0a6h,007h,007h,007h	; 6762  ........
	defb 007h,004h,0a7h,00eh,0a8h,007h,007h,007h	; 676a  ........
	defb 007h,005h,06bh,0c3h,07dh,0a6h,007h,007h	; 6772  ..k.}...
	defb 007h,005h,06ch,0a9h,07eh,0a8h,007h,007h	; 677a  ..l.~...
	defb 007h,007h,06bh,066h,07fh,0a6h,007h,007h	; 6782  ..kf....
	defb 007h,003h,06bh,0c3h,0c4h,0a6h,007h,007h	; 678a  ..k.....
	defb 007h,003h,06ch,0a9h,0c5h,0a8h,007h,007h	; 6792  ..l.....
	defb 007h,005h,06bh,066h,0c6h,0a6h,007h,007h	; 679a  ..kf....
	defb 007h,007h,06ch,064h,07eh,0a8h,007h,007h	; 67a2  ..ld~...
	defb 007h,005h,06bh,0aah,07fh,0a6h,007h,007h	; 67aa  ..k.....
	defb 007h,005h,06ch,097h,00bh,0a8h,007h,007h	; 67b2  ..l.....
	defb 007h,005h,06ch,064h,0c5h,0a8h,007h,007h	; 67ba  ..ld....
	defb 007h,003h,06bh,0aah,0c6h,0a6h,007h,007h	; 67c2  ..k.....
	defb 007h,003h,06ch,097h,00dh,0a8h,007h,007h	; 67ca  ..l.....
	defb 007h,005h,080h,058h,0c4h,0a6h,007h,007h	; 67d2  ...X....
	defb 007h,005h,081h,059h,0c5h,0a8h,007h,007h	; 67da  ...Y....
	defb 007h,005h,082h,058h,0c6h,0a6h,007h,007h	; 67e2  ...X....
	defb 007h,007h,06fh,0c4h,0a6h,007h,007h,007h	; 67ea  ..o.....
	defb 007h,005h,0b0h,0c5h,0a8h,007h,007h,007h	; 67f2  ........
	defb 007h,005h,0b1h,0c6h,0a6h,007h,007h,007h	; 67fa  ........
	defb 007h,005h,0b2h,00ch,0a8h,007h,007h,007h	; 6802  ........
	defb 007h,005h,0b3h,0c4h,0a6h,007h,007h,007h	; 680a  ........
	defb 007h,005h,0b4h,0c5h,0a8h,007h,007h,007h	; 6812  ........
	defb 007h,005h,0b5h,0c6h,0a6h,007h,007h,007h	; 681a  ........
	defb 007h,005h,0b6h,00ch,0a8h,007h,007h,007h	; 6822  ........
	defb 007h,005h,0b7h,0c4h,0a6h,007h,007h,007h	; 682a  ........
	defb 007h,006h,0a1h,096h,00ch,0a6h,007h,007h	; 6832  ........
	defb 007h,006h,06ch,0aah,0d2h,0a8h,007h,007h	; 683a  ..l.....
	defb 007h,004h,0a1h,0aah,0e0h,0a6h,007h,007h	; 6842  ........
	defb 007h,003h,0a4h,0aah,0deh,09ch,06ch,007h	; 684a  ......l.
	defb 007h,004h,06bh,097h,0ddh,0abh,06bh,007h	; 6852  ..k...k.
	defb 007h,004h,0a7h,0dch,0abh,0a4h,007h,007h	; 685a  ........
	defb 007h,004h,0a5h,0d3h,0abh,06bh,007h,007h	; 6862  .....k..
	defb 007h,004h,0a7h,0cah,067h,001h,06ch,007h	; 686a  ....g.l.
	defb 007h,004h,07ah,06bh,000h,0aah,0ddh,0abh	; 6872  ..zk....
	defb 007h,004h,07bh,06ch,0aah,0dch,0abh,06bh	; 687a  ..{l...k
	defb 007h,004h,07ch,000h,0aah,0deh,0abh,0a4h	; 6882  ..|.....
	defb 007h,004h,0a5h,00ch,09ah,000h,06bh,007h	; 688a  ......k.
	defb 007h,004h,0a7h,0d0h,0ach,06ch,007h,007h	; 6892  .....l..
	defb 007h,004h,0a5h,0dah,0ach,000h,06bh,007h	; 689a  ......k.
	defb 007h,004h,06ch,099h,0dfh,0ach,06ch,007h	; 68a2  ..l...l.
	defb 007h,003h,0a3h,0a9h,0dbh,09eh,06bh,007h	; 68aa  ......k.
	defb 007h,004h,0a2h,0a9h,0dah,05fh,06ch,007h	; 68b2  ....._l.
	defb 007h,006h,06bh,0a9h,0d4h,05eh,0a1h,007h	; 68ba  ..k..^..
	defb 007h,006h,0a2h,095h,0d5h,0a8h,007h,007h	; 68c2  ........
	defb 007h,003h,0a9h,0dbh,0ach,0a3h,07ah,007h	; 68ca  ......z.
	defb 007h,002h,06bh,0a9h,0dah,0ach,06ch,07bh	; 68d2  ..k...l{
	defb 007h,002h,0a2h,0a9h,0dfh,0ach,000h,07ch	; 68da  .......|
	defb 007h,007h,001h,064h,00ch,0a6h,007h,007h	; 68e2  ...d....
	defb 007h,006h,06bh,08dh,0cch,0a8h,007h,007h	; 68ea  ..k.....
	defb 007h,006h,06ch,08eh,0adh,06ah,0a3h,007h	; 68f2  ..l..j..
	defb 007h,004h,0a3h,08dh,0ceh,094h,0a2h,007h	; 68fa  ........
	defb 007h,005h,0a4h,08eh,00bh,093h,0a3h,007h	; 6902  ........
	defb 007h,004h,0a3h,08dh,0cch,094h,0a4h,007h	; 690a  ........
	defb 007h,004h,0a4h,08eh,0adh,093h,0a3h,007h	; 6912  ........
	defb 007h,003h,0a3h,08dh,0ceh,094h,0a4h,007h	; 691a  ........
	defb 007h,005h,06ch,098h,00bh,093h,0a3h,007h	; 6922  ..l.....
	defb 007h,005h,0a5h,0c4h,094h,0a4h,007h,007h	; 692a  ........
	defb 007h,005h,0a7h,0c5h,068h,002h,007h,007h	; 6932  ....h...
	defb 007h,004h,0a5h,00ch,069h,0a3h,007h,007h	; 693a  ....i...
	defb 007h,003h,0a4h,070h,0d6h,08fh,0a2h,007h	; 6942  ...p....
	defb 007h,003h,0a3h,099h,0adh,090h,0a3h,007h	; 694a  ........
	defb 007h,003h,0a4h,092h,0aeh,008h,08fh,06ch	; 6952  .......l
	defb 007h,005h,06bh,091h,00bh,090h,0a3h,007h	; 695a  ..k.....
	defb 007h,005h,06ch,092h,008h,0afh,08fh,06ch	; 6962  ..l....l
	defb 007h,006h,06bh,091h,0adh,090h,0a3h,007h	; 696a  ..k.....
	defb 007h,006h,06ch,092h,0aeh,008h,08fh,06ch	; 6972  ..l....l
	defb 007h,003h,0a3h,091h,00bh,09fh,007h,007h	; 697a  ........
	defb 007h,003h,0a4h,092h,0c4h,0a6h,007h,007h	; 6982  ........
	defb 007h,007h,065h,0c5h,0a8h,000h,007h,007h	; 698a  ..e.....
	defb 007h,0b8h,0a6h,058h,0c6h,0a6h,007h,007h	; 6992  ...X....
	defb 007h,0b9h,0a8h,059h,00ch,0a8h,007h,007h	; 699a  ...Y....
	defb 007h,0bah,0a6h,058h,0c4h,0a6h,007h,007h	; 69a2  ...X....
	defb 007h,00bh,0a8h,059h,0c5h,0a8h,007h,007h	; 69aa  ...Y....
	defb 007h,0bbh,05eh,0a0h,0c6h,0a6h,007h,007h	; 69b2  ..^.....
	defb 007h,0bch,09ah,070h,00ch,0a8h,007h,007h	; 69ba  ...p....
	defb 006h,0a9h,008h,0ach,058h,0c4h,0a6h,007h	; 69c2  ....X...
	defb 007h,0a9h,0d9h,0c5h,0a8h,007h,007h,007h	; 69ca  ........
	defb 007h,000h,0a9h,008h,094h,0c6h,0a6h,007h	; 69d2  ........
	defb 007h,001h,0a9h,00fh,0a8h,007h,007h,007h	; 69da  ........
	defb 007h,002h,0a9h,009h,0c4h,0a6h,007h,007h	; 69e2  ........
	defb 007h,003h,0a9h,008h,0c5h,0a8h,007h,007h	; 69ea  ........
	defb 007h,004h,0a9h,0c6h,0a6h,007h,007h,007h	; 69f2  ........
	defb 007h,005h,095h,00ch,0a8h,007h,007h,007h	; 69fa  ........
	defb 007h,002h,0a1h,09bh,00ch,0a6h,007h,007h	; 6a02  ........
	defb 007h,002h,06ch,0aah,0c4h,0a8h,007h,007h	; 6a0a  ..l.....
	defb 007h,000h,0a1h,0aah,008h,0c5h,05fh,007h	; 6a12  ......_.
	defb 007h,0a4h,0aah,009h,0c6h,0a6h,007h,007h	; 6a1a  ........
	defb 006h,0a1h,0aah,00fh,0a8h,007h,007h,007h	; 6a22  ........
	defb 006h,06ch,0aah,0beh,0c4h,0a6h,007h,007h	; 6a2a  .l......
	defb 004h,0a1h,0aah,0d8h,0c5h,0a8h,007h,007h	; 6a32  ........
	defb 004h,06ch,0aah,008h,0abh,058h,0c6h,0a6h	; 6a3a  .l...X..
	defb 007h,0bdh,09dh,070h,00ch,0a8h,007h,007h	; 6a42  ...p....
	defb 007h,0bfh,0a6h,058h,0c4h,0a6h,007h,007h	; 6a4a  ...X....
	defb 03fh,03fh,038h,05ch,0c6h,062h,03fh,03fh	; 6a52  ??8\.b??
	defb 017h,017h,010h,05bh,00ch,061h,017h,017h	; 6a5a  ...[.a..
	defb 017h,017h,010h,05ah,00ch,060h,017h,017h	; 6a62  ...Z.`..
	defb 047h,047h,040h,05dh,00ch,063h,047h,047h	; 6a6a  GG@].cGG
	defb 007h,007h,070h,00ch,05fh,007h,007h,007h	; 6a72  ..p._...
	defb 017h,011h,0c0h,05ah,0c8h,060h,080h,017h	; 6a7a  ...Z.`..
	defb 017h,0e1h,05bh,0c9h,061h,081h,017h,017h	; 6a82  ..[.a...
	defb 017h,0e2h,05ah,0c7h,060h,0e3h,017h,017h	; 6a8a  ..Z.`...
	defb 017h,0e3h,05bh,0cdh,061h,0e1h,017h,017h	; 6a92  ..[.a...
	defb 017h,011h,0c1h,05ah,0cfh,060h,0e2h,017h	; 6a9a  ...Z.`..
	defb 017h,011h,0c2h,05bh,0d1h,061h,082h,017h	; 6aa2  ...[.a..
	defb 017h,011h,0c0h,05ah,0c4h,060h,012h,080h	; 6aaa  ...Z.`..
	defb 017h,0e1h,05bh,0c5h,061h,0e1h,017h,017h	; 6ab2  ..[.a...
	defb 017h,0e2h,05ah,0c6h,060h,0e2h,017h,017h	; 6aba  ..Z.`...
	defb 017h,082h,012h,05bh,00ch,061h,0e4h,017h	; 6ac2  ...[.a..
	defb 007h,005h,0a5h,0cbh,0a6h,007h,007h,007h	; 6aca  ........
	defb 007h,005h,0a7h,0d7h,0a8h,007h,007h,007h	; 6ad2  ........
	defb 007h,005h,0a5h,00ch,0a6h,007h,007h,007h	; 6ada  ........
	defb 007h,007h,000h,059h,00ch,0a8h,007h,007h	; 6ae2  ...Y....
	defb 007h,003h,0e5h,058h,0c4h,05eh,0e5h,007h	; 6aea  ...X.^..
	defb 007h,003h,0e6h,059h,0c5h,05fh,0e6h,007h	; 6af2  ...Y._..
	defb 007h,003h,0e7h,058h,0c6h,05eh,0e7h,007h	; 6afa  ...X.^..
	defb 007h,003h,0e8h,059h,00ch,05fh,0e8h,007h	; 6b02  ...Y._..
	defb 007h,003h,0e9h,058h,0c4h,05eh,0edh,007h	; 6b0a  ...X.^..
	defb 007h,003h,0eah,059h,0c5h,05fh,0eeh,007h	; 6b12  ...Y._..
	defb 007h,003h,0ebh,058h,0c6h,05eh,0efh,007h	; 6b1a  ...X.^..
	defb 007h,003h,0ech,059h,00ch,05fh,0f0h,007h	; 6b22  ...Y._..
	defb 007h,003h,0a5h,0c4h,05eh,0e9h,007h,007h	; 6b2a  ....^...
	defb 007h,003h,0a7h,0c5h,05fh,0f1h,007h,007h	; 6b32  ...._...
	defb 007h,003h,0a5h,0c6h,05eh,0e8h,007h,007h	; 6b3a  ....^...
	defb 007h,003h,0a7h,00ch,05fh,007h,007h,007h	; 6b42  ...._...
	defb 027h,023h,071h,0a5h,0c4h,0a6h,007h,007h	; 6b4a  '#q.....
	defb 04fh,04bh,072h,0a7h,0c5h,0a8h,007h,007h	; 6b52  OKr.....
	defb 057h,053h,073h,0a5h,0c6h,0a6h,007h,007h	; 6b5a  WSs.....
	defb 04fh,04bh,071h,0a7h,0c5h,0a8h,007h,007h	; 6b62  OKq.....
	defb 057h,053h,072h,0a5h,0c6h,0a6h,007h,007h	; 6b6a  WSr.....
	defb 027h,023h,073h,0a7h,00ch,0a8h,007h,007h	; 6b72  '#s.....
	defb 007h,005h,0a7h,0c5h,0a8h,000h,074h,04fh	; 6b7a  ......tO
	defb 007h,005h,0a5h,0c6h,0a6h,000h,075h,057h	; 6b82  ......uW
	defb 007h,005h,0a7h,00ch,0a8h,000h,076h,027h	; 6b8a  ......v'
	defb 007h,005h,0a5h,0c4h,0a6h,000h,074h,027h	; 6b92  ......t'
	defb 007h,005h,0a7h,0c5h,0a8h,000h,075h,04fh	; 6b9a  ......uO
	defb 007h,005h,0a5h,0c6h,0a6h,000h,076h,057h	; 6ba2  ......vW
	defb 027h,023h,077h,0a5h,0c4h,0a6h,007h,007h	; 6baa  '#w.....
	defb 027h,023h,077h,0a7h,0c5h,0a8h,007h,007h	; 6bb2  '#w.....
	defb 027h,023h,077h,0a5h,0c6h,0a6h,007h,007h	; 6bba  '#w.....
	defb 027h,023h,077h,0a7h,00ch,0a8h,007h,007h	; 6bc2  '#w.....
	defb 007h,005h,0a5h,0c4h,0a6h,000h,077h,027h	; 6bca  ......w'
	defb 007h,005h,0a7h,0c5h,0a8h,000h,077h,027h	; 6bd2  ......w'
	defb 007h,005h,0a5h,0c6h,0a6h,000h,077h,026h	; 6bda  ......w&
	defb 007h,005h,0a7h,00ch,0a8h,000h,077h,026h	; 6be2  ......w&
	defb 007h,003h,078h,0a5h,0c4h,0a6h,007h,007h	; 6bea  ..x.....
	defb 007h,003h,079h,0a7h,0c5h,0a8h,007h,007h	; 6bf2  ..y.....
	defb 007h,005h,0a5h,0c6h,0a6h,000h,078h,007h	; 6bfa  ......x.
	defb 007h,005h,0a7h,00ch,0a8h,000h,079h,007h	; 6c02  ......y.
	defb 007h,001h,078h,001h,0a5h,0c4h,0a6h,007h	; 6c0a  ..x.....
	defb 007h,001h,079h,001h,0a7h,0c5h,0a8h,007h	; 6c12  ..y.....
	defb 007h,005h,0a5h,0c6h,0a6h,002h,078h,007h	; 6c1a  ......x.
	defb 007h,005h,0a7h,00ch,0a8h,002h,079h,007h	; 6c22  ......y.
	defb 01fh,01dh,083h,0c4h,087h,01ah,01fh,01fh	; 6c2a  ........
	defb 027h,025h,084h,0c5h,088h,027h,027h,027h	; 6c32  '%...'''
	defb 02fh,02dh,085h,0c6h,08bh,02fh,02fh,02fh	; 6c3a  /-...///
	defb 037h,035h,086h,00ch,08ch,037h,037h,037h	; 6c42  75...777
	defb 027h,026h,06dh,0c6h,089h,027h,027h,027h	; 6c4a  '&m..'''
	defb 027h,026h,06eh,00ch,08ah,027h,027h,027h	; 6c52  '&n..'''
	defb 027h,026h,06eh,0c4h,08ah,027h,027h,027h	; 6c5a  '&n..'''
	defb 027h,026h,06dh,0c5h,089h,027h,027h,027h	; 6c62  '&m..'''
	defb 007h,007h,06fh,0c4h,0a6h,007h,007h,007h	; 6c6a  ..o.....
	defb 007h,007h,070h,0c5h,0a8h,007h,007h,007h	; 6c72  ..p.....
	defb 007h,007h,06fh,0c6h,0a6h,007h,007h,007h	; 6c7a  ..o.....
	defb 007h,007h,070h,00ch,0a8h,007h,007h,007h	; 6c82  ..p.....
	defb 007h,005h,0a5h,0c4h,0a6h,007h,007h,007h	; 6c8a  ........
	defb 007h,005h,0a7h,0c5h,0a8h,007h,007h,007h	; 6c92  ........

; ----------------------------------------------------------------------
; DATOS p_decorados: Los dos juegos de decorado, segun el fotograma
;   0x6c9a..0x6ca2  (8 bytes)
DATA_p_decorados:
	defw 06ca1h,06cc0h,06cc0h,06ca1h	; 6c9a

; ----------------------------------------------------------------------
; DATOS decorados: Que casilla es cada codigo 0xC0 a 0xFF
;   0x6ca2..0x6ce0  (62 bytes)
DATA_decorados:
	defb 00ah,00bh,00ch,00dh,01dh,021h,02ch,02dh,02eh,02fh,030h,031h,030h,022h,01dh,02ch	; 6ca2  .....!,-./010".,
	defb 02dh,02eh,02fh,030h,031h,031h,025h,007h,008h,000h,000h,009h,006h,007h,008h,01dh	; 6cb2  -./011%.........
	defb 01ch,00eh,00fh,01dh,021h,02ch,02dh,02eh,02fh,02ah,01dh,026h,022h,01dh,02ch,02dh	; 6cc2  ....!,-./*.&".,-
	defb 02eh,02fh,01dh,027h,025h,024h,007h,008h,000h,000h,007h,008h,000h,000h	; 6cd2  ./.'%$........

; ----------------------------------------------------------------------
; DATOS p_tramos: Los 50 tramos
;   0x6ce0..0x6d44  (100 bytes)
DATA_p_tramos:
	defw 06d44h,06d49h,06d4eh,06d53h,06d58h,06d5dh,06d62h,06d67h	; 6ce0
	defw 06d70h,06d7dh,06d82h,06d86h,06d8bh,06d90h,06d94h,06d99h	; 6cf0
	defw 06d9eh,06da3h,06da9h,06daeh,06db3h,06db9h,06dc4h,06dc9h	; 6d00
	defw 06dd5h,06dd8h,06dddh,06de0h,06de5h,06dech,06df1h,06df6h	; 6d10
	defw 06dfbh,06e00h,06e05h,06e0ah,06e0fh,06e14h,06e19h,06e1eh	; 6d20
	defw 06e23h,06e28h,06e2bh,06e2eh,06e31h,06e34h,06e37h,06e3ah	; 6d30
	defw 06e3fh,06dd8h	; 6d40

; ----------------------------------------------------------------------
; DATOS tramos: Cuantas filas tiene cada uno, y sus tipos
;   0x6d44..0x6e44  (256 bytes)
DATA_tramos:
	defb 004h,000h,001h,002h,003h,004h,004h,005h,006h,007h,004h,008h,009h,00ah,00bh,004h	; 6d44  ................
	defb 00ch,00dh,00eh,003h,004h,00fh,010h,011h,007h,004h,000h,012h,013h,014h,004h,004h	; 6d54  ................
	defb 015h,016h,017h,008h,018h,019h,01ah,0aeh,004h,005h,006h,007h,00ch,01bh,01ch,01dh	; 6d64  ................
	defb 01eh,01fh,020h,021h,022h,023h,0ach,006h,007h,004h,024h,025h,026h,027h,003h,02ch	; 6d74  .. !"#....$%&'.,
	defb 02dh,02eh,004h,028h,029h,02ah,02bh,004h,02fh,030h,031h,032h,003h,037h,038h,039h	; 6d84  -..()*+./012.789
	defb 004h,033h,034h,035h,036h,004h,03ah,03bh,03ch,03dh,004h,03eh,03fh,040h,041h,005h	; 6d94  .3456.:.<=.>?@A.
	defb 042h,043h,044h,006h,007h,004h,045h,046h,047h,048h,004h,049h,04ah,04bh,04ch,005h	; 6da4  BCD...EFGH.IJKL.
	defb 04dh,04eh,04fh,006h,007h,00ah,054h,055h,056h,057h,058h,059h,05ah,05bh,05ch,05dh	; 6db4  MNO...TUVWXYZ[\]
	defb 004h,050h,051h,052h,053h,00bh,05eh,05fh,060h,061h,062h,063h,064h,065h,066h,067h	; 6dc4  .PQRS.^_`abcdefg
	defb 053h,002h,0a3h,0a4h,004h,0a7h,0a8h,0a9h,0aah,002h,0a5h,0a6h,004h,06ah,069h,06bh	; 6dd4  S............jik
	defb 06ch,006h,06dh,06eh,06fh,070h,071h,072h,004h,004h,005h,068h,069h,004h,073h,074h	; 6de4  l.mnopqr...hi.st
	defb 075h,076h,004h,077h,078h,079h,007h,004h,07bh,07ch,07dh,07eh,004h,083h,084h,085h	; 6df4  uv.wxy..{|}~....
	defb 086h,004h,07fh,080h,081h,082h,004h,087h,088h,089h,007h,004h,004h,08ah,08bh,08ch	; 6e04  ................
	defb 004h,004h,08dh,08eh,08fh,004h,090h,091h,092h,007h,004h,093h,094h,095h,096h,004h	; 6e14  ................
	defb 097h,098h,099h,09ah,002h,09bh,09ch,002h,09dh,09eh,002h,09fh,0a0h,002h,0a1h,0a2h	; 6e24  ................
	defb 002h,004h,005h,002h,006h,007h,004h,0afh,005h,006h,007h,004h,004h,0b0h,006h,007h	; 6e34  ................

; ======================================================================
; CODIGO 0x6e44..0x6f51  (269 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LAS DOS VENTANAS =====
; ----------------------------------------------------------------------
ventana1:		; La del jugador 1, en la columna 20
	ld ix,0c800h		;6e44   ; 0xC800 J1: piloto, 0 a 23
	ld hl,(0c830h)		;6e48   ; 0xC830 J1: filas a la vista (bajo)
	ld (0d01bh),hl		;6e4b   ; 0xD01B ventana: filas
	ld hl,(0c832h)		;6e4e   ; 0xC832 J1: X de las filas (bajo)
	ld (0d015h),hl		;6e51   ; 0xD015 ventana: X de las filas
	xor a			;6e54
	ld (0d01ah),a		;6e55   ; 0xD01A ventana: 0 la 1, 3 la 2
	ld a,(0c82ah)		;6e58   ; 0xC82A J1: posicion (bajo)
	and 007h		;6e5b   ; 0 a 7
	ld (0d017h),a		;6e5d   ; 0xD017 ventana: puntos sueltos
	ld a,(0c811h)		;6e60   ; 0xC811 J1: X en la pista
	and 004h		;6e63
	ld (0d019h),a		;6e65   ; 0xD019 ventana: X
	ld hl,06c9ah		;6e68
	add a,l			;6e6b   ; HL + A
	ld l,a			;6e6c
	jr nc,ventana1_b		;6e6d   ; ventana1_b: Su decorado
	inc h			;6e6f
ventana1_b:		; Su decorado
	ld a,(hl)			;6e70   ; HL, de la tabla
	inc hl			;6e71
	ld h,(hl)			;6e72
	ld l,a			;6e73
	ld (0d180h),hl		;6e74   ; 0xD180 decorado
	xor a			;6e77
	ld (0d230h),a		;6e78   ; 0xD230 el sumando de D22F
	ld (0d25dh),a		;6e7b   ; 0xD25D el sumando de D25C
	ld a,(0c811h)		;6e7e   ; 0xC811 J1: X en la pista
	rrca			;6e81   ; entre 8
	rrca			;6e82
	rrca			;6e83
	and 01fh		;6e84   ; 0 a 31
	ld (0d025h),a		;6e86   ; 0xD025 ventana 1: X en casillas
	ld hl,01834h		;6e89
	jp ventana		;6e8c   ; ventana: La pinta, y sube a la VRAM los dibujos que hagan falta para lo que se
ventana2:		; La del otro, en la columna 0
	ld ix,0c900h		;6e8f   ; 0xC900 J2: piloto, 0 a 23
	ld hl,(0c930h)		;6e93   ; 0xC930 J2: filas a la vista (bajo)
	ld (0d01bh),hl		;6e96   ; 0xD01B ventana: filas
	ld hl,(0c932h)		;6e99   ; 0xC932 J2: X de las filas (bajo)
	ld (0d015h),hl		;6e9c   ; 0xD015 ventana: X de las filas
	ld a,003h		;6e9f
	ld (0d01ah),a		;6ea1   ; 0xD01A ventana: 0 la 1, 3 la 2
	ld a,(0c92ah)		;6ea4   ; 0xC92A J2: posicion (bajo)
	and 007h		;6ea7   ; 0 a 7
	ld (0d017h),a		;6ea9   ; 0xD017 ventana: puntos sueltos
	ld a,(0c911h)		;6eac   ; 0xC911 J2: X en la pista
	and 004h		;6eaf
	ld (0d019h),a		;6eb1   ; 0xD019 ventana: X
	ld hl,06c9ah		;6eb4
	add a,l			;6eb7   ; HL + A
	ld l,a			;6eb8
	jr nc,ventana2_b		;6eb9   ; ventana2_b: Su decorado
	inc h			;6ebb
ventana2_b:		; Su decorado
	ld a,(hl)			;6ebc   ; HL, de la tabla
	inc hl			;6ebd
	ld h,(hl)			;6ebe
	ld l,a			;6ebf
	ld (0d180h),hl		;6ec0   ; 0xD180 decorado
	ld a,060h		;6ec3
	ld (0d230h),a		;6ec5   ; 0xD230 el sumando de D22F
	ld (0d25dh),a		;6ec8   ; 0xD25D el sumando de D25C
	ld a,(0c911h)		;6ecb   ; 0xC911 J2: X en la pista
	rrca			;6ece   ; entre 8
	rrca			;6ecf
	rrca			;6ed0
	and 01fh		;6ed1   ; 0 a 31
	ld (0d026h),a		;6ed3   ; 0xD026 ventana 2: X en casillas
	ld hl,01820h		;6ed6
ventana:		; La pinta, y sube a la VRAM los dibujos que hagan falta para lo que se ve
	ld de,(0d01bh)		;6ed9   ; 0xD01B ventana: filas
	call 0d17ch		;6edd   ; b48 pinta_pista: La ventana
	call dib_fondo		;6ee0   ; dib_fondo: El fondo liso, con las lineas corridas
	call dib_siempre		;6ee3   ; dib_siempre: Lo de siempre
	ld de,(0d01bh)		;6ee6   ; 0xD01B ventana: filas
	dec de			;6eea
	xor a			;6eeb
	ld (0d081h),a		;6eec   ; 0xD081 tercio de la pantalla
	ld b,008h		;6eef   ; ocho
	call tercio_dibujos		;6ef1   ; tercio_dibujos: Ocho filas
	ld b,008h		;6ef4   ; ocho
	call tercio_dibujos		;6ef6   ; tercio_dibujos: Ocho filas
	ld b,008h		;6ef9   ; ocho
	call tercio_dibujos		;6efb   ; tercio_dibujos: Ocho filas
	ld hl,0d097h		;6efe
	ld b,003h		;6f01
ventana_limpia:		; ¿Quedan rotulos de publicidad a la vista?
	ld a,(hl)			;6f03
	or a			;6f04
	ret z			;6f05   ; nada que hacer
	inc hl			;6f06
	djnz ventana_limpia		;6f07   ; ventana_limpia: ¿Quedan rotulos de publicidad a la vista?
	xor a			;6f09
	ld (ix+045h),a		;6f0a   ; +0x45 letreros: limite del choque
	ret			;6f0d
tercio_dibujos:		; Ocho filas: los dibujos de su tercio, sin repetir ninguno
	exx			;6f0e   ; cambia de registros
	ld b,020h		;6f0f   ; 32
	ld hl,0d082h		;6f11   ; 0xD082 dibujos ya subidos: 32 marcas
	ld a,0ffh		;6f14
tercio_dibujos2:		; Aun no se ha subido nada
	ld (hl),a			;6f16
	inc hl			;6f17
	djnz tercio_dibujos2		;6f18   ; tercio_dibujos2: Aun no se ha subido nada
	exx			;6f1a   ; cambia de registros
tercio_fila:		; Una fila
	ld a,(de)			;6f1b
	inc de			;6f1c
	push de			;6f1d
	push bc			;6f1e
	ld hl,tercio_sigue		;6f1f
	push hl			;6f22
	ld hl,06f51h		;6f23
	ld b,01bh		;6f26
tercio_busca:		; Que clase de fila es
	cp (hl)			;6f28
	jr c,tercio_salta		;6f29   ; tercio_salta: A la rutina de su clase
	inc hl			;6f2b
	djnz tercio_busca		;6f2c   ; tercio_busca: Que clase de fila es
	pop hl			;6f2e
tercio_sigue:		; Las lineas de la carretera, que van siempre
	call dib_recta		;6f2f   ; dib_recta: Lineas de la recta
	pop bc			;6f32
	pop de			;6f33
	dec b			;6f34
	jp nz,tercio_fila		;6f35   ; tercio_fila: Una fila
	ld a,(0d081h)		;6f38   ; 0xD081 tercio de la pantalla
	add a,008h		;6f3b
	ld (0d081h),a		;6f3d   ; 0xD081 tercio de la pantalla
	ret			;6f40
tercio_salta:		; A la rutina de su clase
	or a			;6f41
	ld de,06f51h		;6f42
	sbc hl,de		;6f45
	add hl,hl			;6f47   ; x2
	ld de,06f6dh		;6f48
	add hl,de			;6f4b   ; a la tabla
	ld a,(hl)			;6f4c   ; el puntero
	inc hl			;6f4d
	ld h,(hl)			;6f4e
	ld l,a			;6f4f
	jp (hl)			;6f50

; ----------------------------------------------------------------------
; DATOS fila_limites: Los limites de las 27 clases
;   0x6f51..0x6f6d  (28 bytes)
DATA_fila_limites:
	defb 00ch,012h,018h,01bh,024h,02fh,03ah,045h,050h,054h,05eh,068h,06ah,06dh,077h,07bh	; 6f51  ....$/:EPT^hjmw{
	defb 087h,08ah,08dh,090h,093h,097h,09bh,0a3h,0a5h,0a7h,0abh,0b1h	; 6f61  ............

; ----------------------------------------------------------------------
; DATOS p_clases: Y la rutina de cada una
;   0x6f6d..0x6fa3  (54 bytes)
DATA_p_clases:
	defw 06fb4h,07180h,07273h,0760eh,0734fh,07234h,07146h,071f7h,071bfh	; 6f6d
	defw 072eeh,07303h,072a4h,0754ah,075a4h,0767fh,076abh,074e0h,0736eh	; 6f7f
	defw 0738fh,073b0h,073d1h,07420h,07458h,06fedh,0706ch,070aah,0700ch	; 6f91

; ======================================================================
; CODIGO 0x6fa3..0x74ab  (1288 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== DIBUJOS SEGUN LO QUE SE VE =====
; ----------------------------------------------------------------------
dib_siempre:		; Lo de siempre: el borde de la carretera
	ld de,00a10h		;6fa3
	ld hl,(0d013h)		;6fa6   ; 0xD013 dibujos del fondo
	add hl,de			;6fa9
	ex de,hl			;6faa   ; cambia DE y HL
	ld hl,00008h		;6fab
	ld b,018h		;6fae
	call 0d320h		;6fb0   ; b48 sube_tercios: Los mismos dibujos en los tres tercios
	ret			;6fb3
dib_recta:		; Lineas de la recta
	ld a,(0d082h)		;6fb4   ; 0xD082 dibujos ya subidos: 32 marcas
	inc a			;6fb7
	ret nz			;6fb8
	ld (0d082h),a		;6fb9   ; 0xD082 dibujos ya subidos: 32 marcas
	ld de,00760h		;6fbc   ; fondo + 0x0760
	ld hl,00080h		;6fbf   ; VRAM 0x0080
	ld b,010h		;6fc2   ; 16 bytes
	call vent_sube		;6fc4   ; vent_sube: B bytes de D013 + DE
	ld a,030h		;6fc7
	add a,e			;6fc9   ; DE + A
	ld e,a			;6fca
	jr nc,dib_recta2		;6fcb   ; dib_recta2: Y el arcen
	inc d			;6fcd
dib_recta2:		; Y el arcen
	ld b,010h		;6fce   ; 16 bytes
	ld hl,00090h		;6fd0   ; VRAM 0x0090
	call 0d33eh		;6fd3   ; b48 sube_tercio: En el tercio que se esta pintando
	ld de,00800h		;6fd6   ; fondo + 0x0800
	ld hl,00190h		;6fd9   ; VRAM 0x0190
	ld b,020h		;6fdc   ; 32 bytes
	call vent_sube		;6fde   ; vent_sube: B bytes de D013 + DE
	ld de,00828h		;6fe1   ; fondo + 0x0828
	ld hl,02190h		;6fe4   ; VRAM 0x2190
	ld b,020h		;6fe7   ; 32 bytes
	call vent_sube		;6fe9   ; vent_sube: B bytes de D013 + DE
	ret			;6fec
dib_arboles:		; Los arboles
	ld a,(0d09fh)		;6fed
	inc a			;6ff0
	ret nz			;6ff1
	ld (0d09fh),a		;6ff2
	ld de,00930h		;6ff5   ; fondo + 0x0930
	ld hl,001b0h		;6ff8   ; VRAM 0x01B0
	ld b,020h		;6ffb   ; 32 bytes
	call vent_sube		;6ffd   ; vent_sube: B bytes de D013 + DE
	ld de,00958h		;7000   ; fondo + 0x0958
	ld hl,021b0h		;7003   ; VRAM 0x21B0
	ld b,020h		;7006   ; 32 bytes
	call vent_sube		;7008   ; vent_sube: B bytes de D013 + DE
	ret			;700b
dib_anuncio1:		; Un letrero grande, de cuatro columnas
	ld a,(0d097h)		;700c
	inc a			;700f
	ret nz			;7010
	ld (0d097h),a		;7011
	ld a,002h		;7014
	ld (ix+038h),a		;7016   ; +0x38 letreros a la vista
	ld (ix+039h),a		;7019   ; +0x39 letrero: color
	ld (ix+045h),a		;701c   ; +0x45 letreros: limite del choque
	ld bc,00058h		;701f   ; columna + 0x0058
	call dib_columna		;7022   ; dib_columna: Una columna del letrero, en dibujo y en color
	ld bc,00090h		;7025   ; columna + 0x0090
	call dib_columna		;7028   ; dib_columna: Una columna del letrero, en dibujo y en color
	ld bc,000c8h		;702b   ; columna + 0x00C8
	call dib_columna		;702e   ; dib_columna: Una columna del letrero, en dibujo y en color
	ld bc,00100h		;7031   ; columna + 0x0100
	call dib_columna		;7034   ; dib_columna: Una columna del letrero, en dibujo y en color
	ld de,005e8h		;7037   ; fondo + 0x05E8
	ld hl,002e8h		;703a   ; VRAM 0x02E8
	ld b,008h		;703d   ; 8 bytes
	call vent_sube		;703f   ; vent_sube: B bytes de D013 + DE
	ld de,00740h		;7042   ; fondo + 0x0740
	ld b,008h		;7045   ; 8 bytes
	ld hl,022e8h		;7047   ; VRAM 0x22E8
	call vent_sube		;704a   ; vent_sube: B bytes de D013 + DE
dib_casas:		; Casas
	ld a,(0d096h)		;704d
	inc a			;7050
	ret nz			;7051
	ld (0d096h),a		;7052
	ld de,004b8h		;7055   ; fondo + 0x04B8
	ld hl,001b8h		;7058   ; VRAM 0x01B8
	ld b,008h		;705b   ; 8 bytes
	call vent_sube		;705d   ; vent_sube: B bytes de D013 + DE
	ld de,00610h		;7060   ; fondo + 0x0610
	ld b,008h		;7063   ; 8 bytes
	ld hl,021b8h		;7065   ; VRAM 0x21B8
	call vent_sube		;7068   ; vent_sube: B bytes de D013 + DE
	ret			;706b
dib_anuncio2:		; De siete columnas
	ld a,(0d098h)		;706c
	inc a			;706f
	ret nz			;7070
	ld (0d098h),a		;7071
	ld a,002h		;7074
	ld (ix+038h),a		;7076   ; +0x38 letreros a la vista
	ld (ix+039h),a		;7079   ; +0x39 letrero: color
	ld (ix+045h),a		;707c   ; +0x45 letreros: limite del choque
	ld bc,00000h		;707f   ; columna + 0x0000
	call dib_columna		;7082   ; dib_columna: Una columna del letrero, en dibujo y en color
	ld bc,00020h		;7085   ; columna + 0x0020
	call dib_columna		;7088   ; dib_columna: Una columna del letrero, en dibujo y en color
	ld bc,00048h		;708b   ; columna + 0x0048
	call dib_columna		;708e   ; dib_columna: Una columna del letrero, en dibujo y en color
	ld bc,00080h		;7091   ; columna + 0x0080
	call dib_columna		;7094   ; dib_columna: Una columna del letrero, en dibujo y en color
	ld bc,000b8h		;7097   ; columna + 0x00B8
	call dib_columna		;709a   ; dib_columna: Una columna del letrero, en dibujo y en color
	ld bc,000f0h		;709d   ; columna + 0x00F0
	call dib_columna		;70a0   ; dib_columna: Una columna del letrero, en dibujo y en color
	ld bc,00128h		;70a3   ; columna + 0x0128
	call dib_columna		;70a6   ; dib_columna: Una columna del letrero, en dibujo y en color
	ret			;70a9
dib_anuncio3:		; Las otras siete
	ld a,(0d099h)		;70aa
	inc a			;70ad
	ret nz			;70ae
	ld (0d099h),a		;70af
	ld a,002h		;70b2
	ld (ix+038h),a		;70b4   ; +0x38 letreros a la vista
	ld (ix+039h),a		;70b7   ; +0x39 letrero: color
	ld (ix+045h),a		;70ba   ; +0x45 letreros: limite del choque
	ld bc,00010h		;70bd   ; columna + 0x0010
	call dib_columna		;70c0   ; dib_columna: Una columna del letrero, en dibujo y en color
	ld bc,00030h		;70c3   ; columna + 0x0030
	call dib_columna		;70c6   ; dib_columna: Una columna del letrero, en dibujo y en color
	ld bc,00068h		;70c9   ; columna + 0x0068
	call dib_columna		;70cc   ; dib_columna: Una columna del letrero, en dibujo y en color
	ld bc,000a0h		;70cf   ; columna + 0x00A0
	call dib_columna		;70d2   ; dib_columna: Una columna del letrero, en dibujo y en color
	ld bc,000d8h		;70d5   ; columna + 0x00D8
	call dib_columna		;70d8   ; dib_columna: Una columna del letrero, en dibujo y en color
	ld bc,00110h		;70db   ; columna + 0x0110
	call dib_columna		;70de   ; dib_columna: Una columna del letrero, en dibujo y en color
	ld bc,00140h		;70e1   ; columna + 0x0140
	call dib_columna		;70e4   ; dib_columna: Una columna del letrero, en dibujo y en color
	ret			;70e7
dib_columna:		; Una columna del letrero, en dibujo y en color
	ld hl,(0d013h)		;70e8   ; 0xD013 dibujos del fondo
	add hl,bc			;70eb
	ld de,004b0h		;70ec
	add hl,de			;70ef
	ex de,hl			;70f0   ; cambia DE y HL
	ld hl,001b0h		;70f1   ; VRAM 0x01B0
	add hl,bc			;70f4
	push bc			;70f5
	ld b,010h		;70f6   ; 16 bytes
	call 0d33eh		;70f8   ; b48 sube_tercio: En el tercio que se esta pintando
	pop bc			;70fb
	ld de,00608h		;70fc
	ld hl,(0d013h)		;70ff   ; 0xD013 dibujos del fondo
	add hl,bc			;7102
	add hl,de			;7103
	ex de,hl			;7104   ; cambia DE y HL
	ld hl,021b0h		;7105   ; VRAM 0x21B0
	add hl,bc			;7108
	ld b,010h		;7109   ; 16 bytes
	call 0d33eh		;710b   ; b48 sube_tercio: En el tercio que se esta pintando
	ret			;710e
dib_curva:		; El borde de una curva
	ld hl,00160h		;710f   ; VRAM 0x0160
	ld b,010h		;7112   ; 16 bytes
	call vent_sube		;7114   ; vent_sube: B bytes de D013 + DE
	ld a,008h		;7117
	add a,e			;7119   ; DE + A
	ld e,a			;711a
	jr nc,dib_curva2		;711b   ; dib_curva2: Sigue
	inc d			;711d
dib_curva2:		; Sigue
	ld hl,00170h		;711e   ; VRAM 0x0170
	ld b,c			;7121
	call 0d33eh		;7122   ; b48 sube_tercio: En el tercio que se esta pintando
	ld a,008h		;7125
	add a,e			;7127   ; DE + A
	ld e,a			;7128
	jr nc,dib_curva3		;7129   ; dib_curva3: Y su color
	inc d			;712b
dib_curva3:		; Y su color
	ld hl,00180h		;712c   ; VRAM 0x0180
	ld b,c			;712f
	call 0d33eh		;7130   ; b48 sube_tercio: En el tercio que se esta pintando
	ld a,(ix+039h)		;7133   ; +0x39 letrero: color
	or a			;7136
	ret z			;7137   ; nada que hacer
	ld hl,02100h		;7138
	ld a,026h		;713b
	ld b,090h		;713d
	call 0d346h		;713f   ; b48 llena_tercios: El mismo byte en los tres
	dec (ix+039h)		;7142   ; +0x39 letrero: color
	ret			;7145
dib_izq:		; Curva suave a la izquierda
	ld a,(0d087h)		;7146
	inc a			;7149
	ret nz			;714a
	ld (0d087h),a		;714b
	call dib_mediana		;714e   ; dib_mediana: La mediana de las curvas
	ld b,030h		;7151   ; 48 bytes
	ld de,00010h		;7153   ; fondo + 0x0010
	ld hl,00020h		;7156   ; VRAM 0x0020
	call vent_sube		;7159   ; vent_sube: B bytes de D013 + DE
	ld de,059f0h		;715c
	ld a,(0d017h)		;715f   ; 0xD017 ventana: puntos sueltos
	ld c,a			;7162
	ld a,(0d019h)		;7163   ; 0xD019 ventana: X
	ld b,a			;7166
	ld a,e			;7167
	sub b			;7168
	jr nc,dib_izq2		;7169   ; dib_izq2: Resta el desplazamiento
	dec d			;716b
dib_izq2:		; Resta el desplazamiento
	sub c			;716c
	ld e,a			;716d
	jr nc,dib_izq3		;716e   ; dib_izq3: Lo sube
	dec d			;7170
dib_izq3:		; Lo sube
	ld hl,00100h		;7171   ; VRAM 0x0100
	ld b,040h		;7174   ; 64 bytes
	call 0d33eh		;7176   ; b48 sube_tercio: En el tercio que se esta pintando
	ld de,00048h		;7179
	call dib_curva		;717c   ; dib_curva: El borde de una curva
	ret			;717f
dib_izq_b:		; Sin la mediana
	ld a,(0d083h)		;7180
	inc a			;7183
	ret nz			;7184
	ld (0d083h),a		;7185
	ld de,059f0h		;7188
	ld a,(0d017h)		;718b   ; 0xD017 ventana: puntos sueltos
	ld c,a			;718e
	ld a,(0d019h)		;718f   ; 0xD019 ventana: X
	ld b,a			;7192
	ld a,e			;7193
	sub b			;7194
	jr nc,dib_izq_b2		;7195   ; dib_izq_b2: Resta
	dec d			;7197
dib_izq_b2:		; Resta
	sub c			;7198
	ld e,a			;7199
	jr nc,dib_izq_b3		;719a   ; dib_izq_b3: Lo sube
	dec d			;719c
dib_izq_b3:		; Lo sube
	ld hl,00100h		;719d   ; VRAM 0x0100
	ld b,020h		;71a0   ; 32 bytes
	call 0d33eh		;71a2   ; b48 sube_tercio: En el tercio que se esta pintando
	ld de,00048h		;71a5   ; fondo + 0x0048
	ld hl,00160h		;71a8   ; VRAM 0x0160
	ld b,010h		;71ab   ; 16 bytes
	call vent_sube		;71ad   ; vent_sube: B bytes de D013 + DE
	ld a,008h		;71b0
	add a,e			;71b2   ; DE + A
	ld e,a			;71b3
	jr nc,dib_izq_b4		;71b4   ; dib_izq_b4: Sigue
	inc d			;71b6
dib_izq_b4:		; Sigue
	ld hl,00170h		;71b7   ; VRAM 0x0170
	ld b,c			;71ba
	call 0d33eh		;71bb   ; b48 sube_tercio: En el tercio que se esta pintando
	ret			;71be
dib_izq2x:		; Curva fuerte a la izquierda
	ld a,(0d089h)		;71bf
	inc a			;71c2
	ret nz			;71c3
	ld (0d089h),a		;71c4
	ld b,030h		;71c7   ; 48 bytes
	ld de,00170h		;71c9   ; fondo + 0x0170
	ld hl,00020h		;71cc   ; VRAM 0x0020
	call vent_sube		;71cf   ; vent_sube: B bytes de D013 + DE
	ld de,05a98h		;71d2
	ld a,(0d017h)		;71d5   ; 0xD017 ventana: puntos sueltos
	ld c,a			;71d8
	ld a,(0d019h)		;71d9   ; 0xD019 ventana: X
	rlca			;71dc
	ld b,a			;71dd
	ld a,e			;71de
	sub b			;71df
	jr nc,dib_izq2x2		;71e0   ; dib_izq2x2: Resta
	dec d			;71e2
dib_izq2x2:		; Resta
	sub c			;71e3
	ld e,a			;71e4
	jr nc,dib_izq2x3		;71e5   ; dib_izq2x3: Lo sube
	dec d			;71e7
dib_izq2x3:		; Lo sube
	ld hl,00100h		;71e8   ; VRAM 0x0100
	ld b,060h		;71eb   ; 96 bytes
	call 0d33eh		;71ed   ; b48 sube_tercio: En el tercio que se esta pintando
	ld de,001a8h		;71f0
	call dib_curva		;71f3   ; dib_curva: El borde de una curva
	ret			;71f6
dib_der2x:		; Curva fuerte a la derecha
	ld a,(0d088h)		;71f7
	inc a			;71fa
	ret nz			;71fb
	ld (0d088h),a		;71fc
	ld b,030h		;71ff   ; 48 bytes
	ld de,001f0h		;7201   ; fondo + 0x01F0
	ld hl,00020h		;7204   ; VRAM 0x0020
	call vent_sube		;7207   ; vent_sube: B bytes de D013 + DE
	ld de,05b00h		;720a
	ld a,(0d017h)		;720d   ; 0xD017 ventana: puntos sueltos
	ld c,a			;7210
	ld a,(0d019h)		;7211   ; 0xD019 ventana: X
	rlca			;7214
	add a,e			;7215
	jr nc,dib_der2x2		;7216   ; dib_der2x2: Resta
	inc d			;7218
dib_der2x2:		; Resta
	sub c			;7219
	ld e,a			;721a
	jr nc,dib_der2x3		;721b   ; dib_der2x3: Lo sube
	dec d			;721d
dib_der2x3:		; Lo sube
	ld hl,00100h		;721e   ; VRAM 0x0100
	ld b,030h		;7221   ; 48 bytes
	call 0d33eh		;7223   ; b48 sube_tercio: En el tercio que se esta pintando
	ld b,c			;7226
	ld hl,00130h		;7227   ; VRAM 0x0130
	call 0d33eh		;722a   ; b48 sube_tercio: En el tercio que se esta pintando
	ld de,00228h		;722d
	call dib_curva		;7230   ; dib_curva: El borde de una curva
	ret			;7233
dib_der:		; Curva suave a la derecha
	ld a,(0d086h)		;7234
	inc a			;7237
	ret nz			;7238
	ld (0d086h),a		;7239
	call dib_mediana		;723c   ; dib_mediana: La mediana de las curvas
	ld b,028h		;723f   ; 40 bytes
	ld de,000c0h		;7241   ; fondo + 0x00C0
	ld hl,00020h		;7244   ; VRAM 0x0020
	call vent_sube		;7247   ; vent_sube: B bytes de D013 + DE
	ld de,05a38h		;724a
	ld a,(0d017h)		;724d   ; 0xD017 ventana: puntos sueltos
	ld c,a			;7250
	ld a,(0d019h)		;7251   ; 0xD019 ventana: X
	add a,e			;7254
	jr nc,dib_der2		;7255   ; dib_der2: Resta
	inc d			;7257
dib_der2:		; Resta
	sub c			;7258
	ld e,a			;7259
	jr nc,dib_der3		;725a   ; dib_der3: Lo sube
	dec d			;725c
dib_der3:		; Lo sube
	ld hl,00100h		;725d   ; VRAM 0x0100
	ld b,020h		;7260   ; 32 bytes
	call 0d33eh		;7262   ; b48 sube_tercio: En el tercio que se esta pintando
	ld b,c			;7265
	ld hl,00120h		;7266   ; VRAM 0x0120
	call 0d33eh		;7269   ; b48 sube_tercio: En el tercio que se esta pintando
	ld de,000f8h		;726c
	call dib_curva		;726f   ; dib_curva: El borde de una curva
	ret			;7272
dib_der_b:		; Sin la mediana
	ld a,(0d084h)		;7273
	inc a			;7276
	ret nz			;7277
	ld (0d084h),a		;7278
	ld de,05a38h		;727b
	ld a,(0d017h)		;727e   ; 0xD017 ventana: puntos sueltos
	ld c,a			;7281
	ld a,(0d019h)		;7282   ; 0xD019 ventana: X
	add a,e			;7285
	jr nc,dib_der_b2		;7286   ; dib_der_b2: Resta
	inc d			;7288
dib_der_b2:		; Resta
	sub c			;7289
	ld e,a			;728a
	jr nc,dib_der_b3		;728b   ; dib_der_b3: Lo sube
	dec d			;728d
dib_der_b3:		; Lo sube
	ld hl,00100h		;728e   ; VRAM 0x0100
	ld b,020h		;7291   ; 32 bytes
	call 0d33eh		;7293   ; b48 sube_tercio: En el tercio que se esta pintando
	ld b,c			;7296
	ld hl,00120h		;7297   ; VRAM 0x0120
	call 0d33eh		;729a   ; b48 sube_tercio: En el tercio que se esta pintando
	ld de,000f8h		;729d
	call dib_curva		;72a0   ; dib_curva: El borde de una curva
	ret			;72a3
dib_der_c:		; Con el arcen
	ld a,(0d08ch)		;72a4
	inc a			;72a7
	ret nz			;72a8
	ld (0d08ch),a		;72a9
	ld de,05a38h		;72ac
	ld a,(0d017h)		;72af   ; 0xD017 ventana: puntos sueltos
	ld c,a			;72b2
	ld a,(0d019h)		;72b3   ; 0xD019 ventana: X
	add a,e			;72b6
	jr nc,dib_der_c2		;72b7   ; dib_der_c2: Resta
	inc d			;72b9
dib_der_c2:		; Resta
	sub c			;72ba
	ld e,a			;72bb
	jr nc,dib_der_c3		;72bc   ; dib_der_c3: Lo sube
	dec d			;72be
dib_der_c3:		; Lo sube
	ld hl,00100h		;72bf   ; VRAM 0x0100
	ld b,020h		;72c2   ; 32 bytes
	call 0d33eh		;72c4   ; b48 sube_tercio: En el tercio que se esta pintando
	ld b,c			;72c7
	ld hl,00120h		;72c8   ; VRAM 0x0120
	call 0d33eh		;72cb   ; b48 sube_tercio: En el tercio que se esta pintando
	ld de,00140h		;72ce   ; fondo + 0x0140
	ld hl,00140h		;72d1   ; VRAM 0x0140
	ld b,010h		;72d4   ; 16 bytes
	call vent_sube		;72d6   ; vent_sube: B bytes de D013 + DE
	ld a,008h		;72d9
	add a,e			;72db   ; DE + A
	ld e,a			;72dc
	jr nc,dib_der_c4		;72dd   ; dib_der_c4: Sigue
	inc d			;72df
dib_der_c4:		; Sigue
	ld hl,00150h		;72e0   ; VRAM 0x0150
	ld b,c			;72e3
	call 0d33eh		;72e4   ; b48 sube_tercio: En el tercio que se esta pintando
	ld de,000f8h		;72e7
	call dib_curva		;72ea   ; dib_curva: El borde de una curva
	ret			;72ed
dib_puente:		; El mar a los lados
	ld a,(0d08ah)		;72ee
	inc a			;72f1
	ret nz			;72f2
	ld (0d08ah),a		;72f3
	xor a			;72f6
	ld de,00338h		;72f7
	call vent_colores		;72fa   ; vent_colores: A la VRAM 0240, 80 bytes
	ld a,004h		;72fd
	call dib_paisaje_color		;72ff   ; dib_paisaje_color: Y sus dos colores, que alternan cada cuatro u ocho lineas
	ret			;7302
dib_izq_c:		; A la izquierda, con el arcen
	ld a,(0d08bh)		;7303
	inc a			;7306
	ret nz			;7307
	ld (0d08bh),a		;7308
	ld de,059f0h		;730b
	ld a,(0d017h)		;730e   ; 0xD017 ventana: puntos sueltos
	ld c,a			;7311
	ld a,(0d019h)		;7312   ; 0xD019 ventana: X
	ld b,a			;7315
	ld a,e			;7316
	sub b			;7317
	jr nc,dib_izq_c2		;7318   ; dib_izq_c2: Resta
	dec d			;731a
dib_izq_c2:		; Resta
	sub c			;731b
	ld e,a			;731c
	jr nc,dib_izq_c3		;731d   ; dib_izq_c3: Lo sube
	dec d			;731f
dib_izq_c3:		; Lo sube
	ld hl,00100h		;7320   ; VRAM 0x0100
	ld b,020h		;7323   ; 32 bytes
	call 0d33eh		;7325   ; b48 sube_tercio: En el tercio que se esta pintando
	ld b,c			;7328
	ld hl,00120h		;7329   ; VRAM 0x0120
	call 0d33eh		;732c   ; b48 sube_tercio: En el tercio que se esta pintando
	ld de,00090h		;732f   ; fondo + 0x0090
	ld hl,00140h		;7332   ; VRAM 0x0140
	ld b,010h		;7335   ; 16 bytes
	call vent_sube		;7337   ; vent_sube: B bytes de D013 + DE
	ld a,008h		;733a
	add a,e			;733c   ; DE + A
	ld e,a			;733d
	jr nc,dib_izq_c4		;733e   ; dib_izq_c4: Sigue
	inc d			;7340
dib_izq_c4:		; Sigue
	ld hl,00150h		;7341   ; VRAM 0x0150
	ld b,c			;7344
	call 0d33eh		;7345   ; b48 sube_tercio: En el tercio que se esta pintando
	ld de,00048h		;7348
	call dib_curva		;734b   ; dib_curva: El borde de una curva
	ret			;734e
dib_ciudad:		; Ciudad: 24 casillas y sus colores
	ld a,(0d090h)		;734f
	inc a			;7352
	ret nz			;7353
	ld (0d090h),a		;7354
	ld de,00270h		;7357   ; fondo + 0x0270
	ld hl,00240h		;735a   ; VRAM 0x0240
	ld b,0c0h		;735d   ; 192 bytes
	call vent_sube		;735f   ; vent_sube: B bytes de D013 + DE
	ld de,00c28h		;7362   ; fondo + 0x0C28
	ld hl,02240h		;7365   ; VRAM 0x2240
	ld b,0c0h		;7368   ; 192 bytes
	call vent_sube		;736a   ; vent_sube: B bytes de D013 + DE
	ret			;736d
dib_box1:		; Entrada de boxes, un lado
	ld a,(0d095h)		;736e
	inc a			;7371
	ret nz			;7372
	ld (0d095h),a		;7373
	ld hl,001c0h		;7376
	ld de,00a92h		;7379
	call dib_seis		;737c   ; dib_seis: Dos tiras de 24 bytes
	ld hl,021c0h		;737f
	ld de,00b7ah		;7382
	call dib_seis		;7385   ; dib_seis: Dos tiras de 24 bytes
	call dib_box_b		;7388   ; dib_box_b: Las otras esquinas
	call dib_casas		;738b   ; dib_casas: Casas
	ret			;738e
dib_box2:		; El otro
	ld a,(0d09ah)		;738f
	inc a			;7392
	ret nz			;7393
	ld (0d09ah),a		;7394
	ld hl,001c0h		;7397
	ld de,00a80h		;739a
	call dib_seis		;739d   ; dib_seis: Dos tiras de 24 bytes
	ld hl,021c0h		;73a0
	ld de,00b68h		;73a3
	call dib_seis		;73a6   ; dib_seis: Dos tiras de 24 bytes
	call dib_box_a		;73a9   ; dib_box_a: Las esquinas
	call dib_casas		;73ac   ; dib_casas: Casas
	ret			;73af
dib_box3:		; Salida de boxes
	ld a,(0d09bh)		;73b0
	inc a			;73b3
	ret nz			;73b4
	ld (0d09bh),a		;73b5
	ld hl,001f0h		;73b8
	ld de,00aa8h		;73bb
	call dib_seis		;73be   ; dib_seis: Dos tiras de 24 bytes
	ld hl,021f0h		;73c1
	ld de,00b90h		;73c4
	call dib_seis		;73c7   ; dib_seis: Dos tiras de 24 bytes
	call dib_box_a		;73ca   ; dib_box_a: Las esquinas
	call dib_casas		;73cd   ; dib_casas: Casas
	ret			;73d0
dib_box4:		; El otro lado
	ld a,(0d09ch)		;73d1
	inc a			;73d4
	ret nz			;73d5
	ld (0d09ch),a		;73d6
	ld hl,001f0h		;73d9
	ld de,00ac0h		;73dc
	call dib_seis		;73df   ; dib_seis: Dos tiras de 24 bytes
	ld hl,021f0h		;73e2
	ld de,00ba8h		;73e5
	call dib_seis		;73e8   ; dib_seis: Dos tiras de 24 bytes
	call dib_box_b		;73eb   ; dib_box_b: Las otras esquinas
	call dib_casas		;73ee   ; dib_casas: Casas
	ret			;73f1
dib_box_a:		; Las esquinas
	ld hl,00220h		;73f2   ; VRAM 0x0220
	ld de,00a58h		;73f5   ; fondo + 0x0A58
	ld b,010h		;73f8   ; 16 bytes
	call vent_sube		;73fa   ; vent_sube: B bytes de D013 + DE
	ld hl,02220h		;73fd   ; VRAM 0x2220
	ld de,00b40h		;7400   ; fondo + 0x0B40
	ld b,010h		;7403   ; 16 bytes
	call vent_sube		;7405   ; vent_sube: B bytes de D013 + DE
	ret			;7408
dib_box_b:		; Las otras esquinas
	ld hl,00220h		;7409   ; VRAM 0x0220
	ld de,00a68h		;740c   ; fondo + 0x0A68
	ld b,010h		;740f   ; 16 bytes
	call vent_sube		;7411   ; vent_sube: B bytes de D013 + DE
	ld hl,02220h		;7414   ; VRAM 0x2220
	ld de,00b50h		;7417   ; fondo + 0x0B50
	ld b,010h		;741a   ; 16 bytes
	call vent_sube		;741c   ; vent_sube: B bytes de D013 + DE
	ret			;741f
dib_box5:		; Carril de boxes
	ld a,(0d09dh)		;7420
	inc a			;7423
	ret nz			;7424
	ld (0d09dh),a		;7425
	ld hl,00230h		;7428   ; VRAM 0x0230
	ld de,00a90h		;742b   ; fondo + 0x0A90
	ld b,008h		;742e   ; 8 bytes
	call vent_sube		;7430   ; vent_sube: B bytes de D013 + DE
	ld hl,02230h		;7433   ; VRAM 0x2230
	ld de,00b78h		;7436   ; fondo + 0x0B78
	ld b,008h		;7439   ; 8 bytes
	call vent_sube		;743b   ; vent_sube: B bytes de D013 + DE
	ld hl,00238h		;743e   ; VRAM 0x0238
	ld de,00af0h		;7441   ; fondo + 0x0AF0
	ld b,008h		;7444   ; 8 bytes
	call vent_sube		;7446   ; vent_sube: B bytes de D013 + DE
	ld hl,02238h		;7449   ; VRAM 0x2238
	ld de,00bd8h		;744c   ; fondo + 0x0BD8
	ld b,008h		;744f   ; 8 bytes
	call vent_sube		;7451   ; vent_sube: B bytes de D013 + DE
	call dib_casas		;7454   ; dib_casas: Casas
	ret			;7457
dib_box6:		; El otro lado
	ld a,(0d09eh)		;7458
	inc a			;745b
	ret nz			;745c
	ld (0d09eh),a		;745d
	ld hl,00230h		;7460   ; VRAM 0x0230
	ld de,00ac0h		;7463   ; fondo + 0x0AC0
	ld b,008h		;7466   ; 8 bytes
	call vent_sube		;7468   ; vent_sube: B bytes de D013 + DE
	ld hl,02230h		;746b   ; VRAM 0x2230
	ld de,00ba8h		;746e   ; fondo + 0x0BA8
	ld b,008h		;7471   ; 8 bytes
	call vent_sube		;7473   ; vent_sube: B bytes de D013 + DE
	ld hl,00238h		;7476   ; VRAM 0x0238
	ld de,00b20h		;7479   ; fondo + 0x0B20
	ld b,008h		;747c   ; 8 bytes
	call vent_sube		;747e   ; vent_sube: B bytes de D013 + DE
	ld hl,02238h		;7481   ; VRAM 0x2238
	ld de,00c08h		;7484   ; fondo + 0x0C08
	ld b,008h		;7487   ; 8 bytes
	call vent_sube		;7489   ; vent_sube: B bytes de D013 + DE
	call dib_casas		;748c   ; dib_casas: Casas
	ret			;748f
dib_seis:		; Dos tiras de 24 bytes
	push hl			;7490
	ld b,018h		;7491   ; 24 bytes
	call vent_sube		;7493   ; vent_sube: B bytes de D013 + DE
	ld a,048h		;7496
	add a,e			;7498   ; DE + A
	ld e,a			;7499
	jr nc,dib_seis2		;749a   ; dib_seis2: La segunda
	inc d			;749c
dib_seis2:		; La segunda
	pop hl			;749d
	ld a,018h		;749e
	add a,l			;74a0   ; HL + A
	ld l,a			;74a1
	jr nc,dib_seis3		;74a2   ; dib_seis3: La sube
	inc h			;74a4
dib_seis3:		; La sube
	ld b,018h		;74a5   ; 24 bytes
	call 0d33eh		;74a7   ; b48 sube_tercio: En el tercio que se esta pintando
	ret			;74aa

; ----------------------------------------------------------------------
; DATOS resto_74ab: Otra rutina de dibujo, en codigo que nadie alcanza
;   0x74ab..0x74e0  (53 bytes)
DATA_resto_74ab:
	defb 021h,040h,002h,011h,090h,00ah,006h,018h,0cdh,01ch,077h,03eh,048h,083h,05fh,030h	; 74ab  !@........w>H._0
	defb 001h,014h,021h,058h,002h,006h,018h,0cdh,03eh,0d3h,021h,040h,022h,011h,078h,00bh	; 74bb  ..!X....>.!@".x.
	defb 006h,018h,0cdh,01ch,077h,03eh,048h,083h,05fh,030h,001h,014h,021h,058h,022h,006h	; 74cb  ....w>H._0..!X".
	defb 018h,0cdh,03eh,0d3h,0c9h	; 74db

; ======================================================================
; CODIGO 0x74e0..0x7675  (405 bytes)
; ======================================================================


dib_mediana:		; La mediana de las curvas
	ld a,(0d091h)		;74e0
	inc a			;74e3
	ret nz			;74e4
	ld (0d091h),a		;74e5
	ld hl,00240h		;74e8   ; VRAM 0x0240
	ld de,00850h		;74eb   ; fondo + 0x0850
	ld b,030h		;74ee   ; 48 bytes
	call vent_sube		;74f0   ; vent_sube: B bytes de D013 + DE
	ld a,008h		;74f3
	add a,e			;74f5   ; DE + A
	ld e,a			;74f6
	jr nc,dib_mediana2		;74f7   ; dib_mediana2: Su color
	inc d			;74f9
dib_mediana2:		; Su color
	ld hl,02240h		;74fa   ; VRAM 0x2240
	ld b,030h		;74fd   ; 48 bytes
	call 0d33eh		;74ff   ; b48 sube_tercio: En el tercio que se esta pintando
	ret			;7502
dib_raya:		; Las rayas blancas, medio punto mas abajo en los cuadros impares
	ld a,(0d094h)		;7503
	inc a			;7506
	ret nz			;7507
	ld (0d094h),a		;7508
	ld de,00780h		;750b   ; fondo + 0x0780
	ld hl,000a0h		;750e   ; VRAM 0x00A0
	ld b,010h		;7511   ; 16 bytes
	call vent_sube		;7513   ; vent_sube: B bytes de D013 + DE
	ld a,030h		;7516
	add a,e			;7518   ; DE + A
	ld e,a			;7519
	jr nc,dib_raya2		;751a   ; dib_raya2: Sigue
	inc d			;751c
dib_raya2:		; Sigue
	ld b,010h		;751d   ; 16 bytes
	ld hl,000b0h		;751f   ; VRAM 0x00B0
	call 0d33eh		;7522   ; b48 sube_tercio: En el tercio que se esta pintando
	ld de,047e8h		;7525
	ld a,(0d017h)		;7528   ; 0xD017 ventana: puntos sueltos
	rra			;752b   ; de bit en bit
	jr nc,dib_raya3		;752c   ; dib_raya3: Dibujo
	dec de			;752e
dib_raya3:		; Dibujo
	ld hl,00058h		;752f   ; VRAM 0x0058
	ld b,008h		;7532   ; 8 bytes
	call 0d33eh		;7534   ; b48 sube_tercio: En el tercio que se esta pintando
	ld de,0567ah		;7537
	ld a,(0d017h)		;753a   ; 0xD017 ventana: puntos sueltos
	rra			;753d   ; de bit en bit
	jr nc,dib_raya4		;753e   ; dib_raya4: Color
	dec de			;7540
dib_raya4:		; Color
	ld hl,000e0h		;7541   ; VRAM 0x00E0
	ld b,008h		;7544   ; 8 bytes
	call 0d33eh		;7546   ; b48 sube_tercio: En el tercio que se esta pintando
	ret			;7549
dib_plaza1:		; Las plazas de la P
	ld a,(0d092h)		;754a
	inc a			;754d
	ret nz			;754e
	ld (0d092h),a		;754f
	call dib_raya		;7552   ; dib_raya: Las rayas blancas, medio punto mas abajo en los cuadros impares
	ld de,047e8h		;7555
	ld hl,00060h		;7558   ; VRAM 0x0060
	call dib_corre		;755b   ; dib_corre: Ocho lineas, corridas lo que diga el desplazamiento
	ld de,054d8h		;755e
	ld hl,02060h		;7561   ; VRAM 0x2060
	call dib_corre		;7564   ; dib_corre: Ocho lineas, corridas lo que diga el desplazamiento
	ld de,00980h		;7567   ; fondo + 0x0980
	ld hl,00070h		;756a   ; VRAM 0x0070
	ld b,008h		;756d   ; 8 bytes
	call vent_sube		;756f   ; vent_sube: B bytes de D013 + DE
	ld de,054d8h		;7572
	ld hl,02070h		;7575   ; VRAM 0x2070
	call dib_corre		;7578   ; dib_corre: Ocho lineas, corridas lo que diga el desplazamiento
	ld de,00770h		;757b   ; fondo + 0x0770
	ld hl,000c0h		;757e   ; VRAM 0x00C0
	ld b,008h		;7581   ; 8 bytes
	call vent_sube		;7583   ; vent_sube: B bytes de D013 + DE
	ld de,054d8h		;7586
	ld hl,020c0h		;7589   ; VRAM 0x20C0
	call dib_corre		;758c   ; dib_corre: Ocho lineas, corridas lo que diga el desplazamiento
	ld de,007b0h		;758f   ; fondo + 0x07B0
	ld hl,000c8h		;7592   ; VRAM 0x00C8
	ld b,008h		;7595   ; 8 bytes
	call vent_sube		;7597   ; vent_sube: B bytes de D013 + DE
	ld de,054d8h		;759a
	ld hl,020c8h		;759d   ; VRAM 0x20C8
	call dib_corre		;75a0   ; dib_corre: Ocho lineas, corridas lo que diga el desplazamiento
	ret			;75a3
dib_plaza2:		; Las del otro lado
	ld a,(0d093h)		;75a4
	inc a			;75a7
	ret nz			;75a8
	ld (0d093h),a		;75a9
	call dib_raya		;75ac   ; dib_raya: Las rayas blancas, medio punto mas abajo en los cuadros impares
	ld de,047f0h		;75af
	ld hl,00068h		;75b2   ; VRAM 0x0068
	call dib_corre		;75b5   ; dib_corre: Ocho lineas, corridas lo que diga el desplazamiento
	ld hl,02068h		;75b8   ; VRAM 0x2068
	ld de,054e0h		;75bb
	call dib_corre		;75be   ; dib_corre: Ocho lineas, corridas lo que diga el desplazamiento
	ld de,009e8h		;75c1   ; fondo + 0x09E8
	ld hl,00078h		;75c4   ; VRAM 0x0078
	ld b,008h		;75c7   ; 8 bytes
	call vent_sube		;75c9   ; vent_sube: B bytes de D013 + DE
	ld hl,02078h		;75cc   ; VRAM 0x2078
	ld de,054e0h		;75cf
	call dib_corre		;75d2   ; dib_corre: Ocho lineas, corridas lo que diga el desplazamiento
	ld de,00790h		;75d5   ; fondo + 0x0790
	ld hl,000d0h		;75d8   ; VRAM 0x00D0
	ld b,008h		;75db   ; 8 bytes
	call vent_sube		;75dd   ; vent_sube: B bytes de D013 + DE
	ld de,054e0h		;75e0
	ld hl,020d0h		;75e3   ; VRAM 0x20D0
	call dib_corre		;75e6   ; dib_corre: Ocho lineas, corridas lo que diga el desplazamiento
	ld de,007d0h		;75e9   ; fondo + 0x07D0
	ld hl,000d8h		;75ec   ; VRAM 0x00D8
	ld b,008h		;75ef   ; 8 bytes
	call vent_sube		;75f1   ; vent_sube: B bytes de D013 + DE
	ld de,054e0h		;75f4
	ld hl,020d8h		;75f7   ; VRAM 0x20D8
	call dib_corre		;75fa   ; dib_corre: Ocho lineas, corridas lo que diga el desplazamiento
	ret			;75fd
dib_corre:		; Ocho lineas, corridas lo que diga el desplazamiento
	ld a,(0d017h)		;75fe   ; 0xD017 ventana: puntos sueltos
	ld c,a			;7601
	ld a,e			;7602
	sub c			;7603
	jr nc,dib_corre2		;7604   ; dib_corre2: Las sube
	dec d			;7606
dib_corre2:		; Las sube
	ld e,a			;7607
	ld b,008h		;7608   ; 8 bytes
	call 0d33eh		;760a   ; b48 sube_tercio: En el tercio que se esta pintando
	ret			;760d
dib_paisaje:		; El paisaje, segun los dos bits de arriba del tramo
	ld a,(0d085h)		;760e
	inc a			;7611
	ret nz			;7612
	ld (0d085h),a		;7613
	ld a,(ix+03bh)		;7616   ; +0x3B paisaje
	ld hl,00338h		;7619
	or a			;761c
	jr z,dib_paisaje3		;761d   ; dib_paisaje3: Lo sube
	ld de,00050h		;761f
dib_paisaje2:		; 80 bytes por paisaje
	add hl,de			;7622
	dec a			;7623
	jr nz,dib_paisaje2		;7624   ; dib_paisaje2: 80 bytes por paisaje
dib_paisaje3:		; Lo sube
	ex de,hl			;7626   ; cambia DE y HL
	call vent_colores		;7627   ; vent_colores: A la VRAM 0240, 80 bytes
	ei			;762a
	ld a,(ix+03bh)		;762b   ; +0x3B paisaje
dib_paisaje_color:		; Y sus dos colores, que alternan cada cuatro u ocho lineas
	add a,a			;762e   ; x2
	ld hl,07675h		;762f
	add a,l			;7632   ; HL + A
	ld l,a			;7633
	jr nc,dib_paisaje_color2		;7634   ; dib_paisaje_color2: Los dos
	inc h			;7636
dib_paisaje_color2:		; Los dos
	ld e,(hl)			;7637
	inc hl			;7638
	ld d,(hl)			;7639
	ld a,(0d017h)		;763a   ; 0xD017 ventana: puntos sueltos
	ld c,a			;763d
	add a,018h		;763e
	ld c,a			;7640
	ld b,a			;7641
	ld hl,02240h		;7642
	call 0d270h		;7645   ; b48 vram_ventana: A la ventana del jugador que toque
	ld a,d			;7648
dib_color_a:		; Uno
	out (098h),a		;7649   ; a la VRAM
	djnz dib_color_a		;764b   ; dib_color_a: Uno
	call dib_color16		;764d   ; dib_color16: 16 bytes del segundo
	ld b,008h		;7650   ; ocho
	ld a,d			;7652
dib_color_b:		; El otro
	out (098h),a		;7653   ; a la VRAM
	djnz dib_color_b		;7655   ; dib_color_b: El otro
	ld a,(0d019h)		;7657   ; 0xD019 ventana: X
	and 004h		;765a
	jr z,dib_color_c		;765c   ; dib_color_c: Sigue
	ld e,d			;765e
dib_color_c:		; Sigue
	call dib_color16		;765f   ; dib_color16: 16 bytes del segundo
	ld a,036h		;7662
	sub c			;7664
	ld b,a			;7665
	ld a,d			;7666
dib_color_d:		; Lo que falta
	out (098h),a		;7667   ; a la VRAM
	djnz dib_color_d		;7669   ; dib_color_d: Lo que falta
	ei			;766b
	ret			;766c
dib_color16:		; 16 bytes del segundo
	ld b,010h		;766d
	ld a,e			;766f
dib_color16_b:		; Uno
	out (098h),a		;7670   ; a la VRAM
	djnz dib_color16_b		;7672   ; dib_color16_b: Uno
	ret			;7674

; ----------------------------------------------------------------------
; DATOS paisaje_colores: Dos colores por paisaje
;   0x7675..0x767f  (10 bytes)
DATA_paisaje_colores:
	defb 07eh,02eh	; 7675
	defb 0fbh,02bh	; 7677
	defb 0fbh,02bh	; 7679
	defb 0fbh,02bh	; 767b
	defb 076h,066h	; 767d

; ======================================================================
; CODIGO 0x767f..0x770e  (143 bytes)
; ======================================================================


dib_salida:		; La parrilla: los corchetes de cada plaza
	ld a,(0d08dh)		;767f
	inc a			;7682
	ret nz			;7683
	ld (0d08dh),a		;7684
	call dib_raya		;7687   ; dib_raya: Las rayas blancas, medio punto mas abajo en los cuadros impares
	ld b,028h		;768a   ; 40 bytes
	ld de,00480h		;768c   ; fondo + 0x0480
	ld hl,00020h		;768f   ; VRAM 0x0020
	call vent_sube		;7692   ; vent_sube: B bytes de D013 + DE
	ld de,009a0h		;7695
	call vent_colores		;7698   ; vent_colores: A la VRAM 0240, 80 bytes
	ld hl,02240h		;769b
	call 0d270h		;769e   ; b48 vram_ventana: A la ventana del jugador que toque
	ld a,0a6h		;76a1
	ld b,048h		;76a3
dib_salida2:		; Su color
	out (098h),a		;76a5   ; a la VRAM
	djnz dib_salida2		;76a7   ; dib_salida2: Su color
	ei			;76a9
	ret			;76aa
dib_meta:		; La linea de meta
	ld a,(0d08fh)		;76ab
	inc a			;76ae
	ret nz			;76af
	ld (0d08fh),a		;76b0
	ld de,00a28h		;76b3   ; fondo + 0x0A28
	ld b,030h		;76b6   ; 48 bytes
	ld hl,00020h		;76b8   ; VRAM 0x0020
	call vent_sube		;76bb   ; vent_sube: B bytes de D013 + DE
	ret			;76be
dib_fondo:		; El fondo liso, con las lineas corridas
	ld a,(0d019h)		;76bf   ; 0xD019 ventana: X
	and 004h		;76c2
	jr z,dib_fondo2		;76c4   ; dib_fondo2: El otro fotograma
	ld hl,04cf8h		;76c6
	jr dib_fondo3		;76c9   ; dib_fondo3: Resta el desplazamiento
dib_fondo2:		; El otro fotograma
	ld hl,04008h		;76cb
dib_fondo3:		; Resta el desplazamiento
	ld a,(0d017h)		;76ce   ; 0xD017 ventana: puntos sueltos
	ld c,a			;76d1
	ld a,l			;76d2
	sub c			;76d3
	jr nc,dib_fondo4		;76d4   ; dib_fondo4: A los tres tercios
	dec h			;76d6
dib_fondo4:		; A los tres tercios
	ld l,a			;76d7
	ld (0d013h),hl		;76d8   ; 0xD013 dibujos del fondo
	ex de,hl			;76db   ; cambia DE y HL
	ld hl,000e8h		;76dc
	ld b,008h		;76df   ; ocho
	call 0d320h		;76e1   ; b48 sube_tercios: Los mismos dibujos en los tres tercios
	ret			;76e4

; ----------------------------------------------------------------------
; ===== DIBUJO DEL COCHE =====
; ----------------------------------------------------------------------
coche_der:		; Ruedas a la derecha
	call coche_quieto		;76e5   ; coche_quieto: Si esta fijo, no cambia
	ld a,(ix+013h)		;76e8   ; +0x13 primer dibujo
	add a,010h		;76eb
	ld (ix+00eh),a		;76ed   ; +0x0E dibujo
	ret			;76f0
coche_recto:		; Rectas
	call coche_quieto		;76f1   ; coche_quieto: Si esta fijo, no cambia
	ld a,(ix+013h)		;76f4   ; +0x13 primer dibujo
	add a,008h		;76f7
	ld (ix+00eh),a		;76f9   ; +0x0E dibujo
	ret			;76fc
coche_izq:		; A la izquierda
	call coche_quieto		;76fd   ; coche_quieto: Si esta fijo, no cambia
	ld a,(ix+013h)		;7700   ; +0x13 primer dibujo
	ld (ix+00eh),a		;7703   ; +0x0E dibujo
	ret			;7706
coche_quieto:		; Si esta fijo, no cambia: quita la vuelta de la pila
	ld a,(ix+05ah)		;7707   ; +0x5A dibujo fijo
	or a			;770a
	ret z			;770b   ; nada que hacer
	pop af			;770c
	ret			;770d

; ----------------------------------------------------------------------
; DATOS resto_770e: Codigo que nadie alcanza
;   0x770e..0x7717  (9 bytes)
DATA_resto_770e:
	defb 021h,040h,022h,006h,050h,0cdh,01ch,077h,0c9h	; 770e  !@".P..w.

; ======================================================================
; CODIGO 0x7717..0x7790  (121 bytes)
; ======================================================================


vent_colores:		; A la VRAM 0240, 80 bytes
	ld hl,00240h		;7717
	ld b,050h		;771a
vent_sube:		; B bytes de D013 + DE
	push hl			;771c
	ld hl,(0d013h)		;771d   ; 0xD013 dibujos del fondo
	add hl,de			;7720
	ex de,hl			;7721   ; cambia DE y HL
	pop hl			;7722
	call 0d33eh		;7723   ; b48 sube_tercio: En el tercio que se esta pintando
	ret			;7726

; ----------------------------------------------------------------------
; ===== EMPEZAR UN CIRCUITO =====
; ----------------------------------------------------------------------
empieza_pista:		; Paleta, dibujo del recorrido y principio de la lista de tramos
	push ix		;7727   ; HL, la ficha
	pop hl			;7729
	ld l,a			;772a
	ld a,h			;772b
	cp 0c8h		;772c
	ld a,l			;772e
	jr nz,empieza_pista5		;772f   ; empieza_pista5: Donde empieza y donde acaba
	push af			;7731
	ld hl,07790h		;7732
	add a,l			;7735   ; HL + A
	ld l,a			;7736
	jr nc,empieza_pista2		;7737   ; empieza_pista2: La paleta
	inc h			;7739
empieza_pista2:		; La paleta
	ld a,(hl)			;773a
	ld (0d0aeh),a		;773b   ; 0xD0AE paleta del circuito
	ld hl,0973bh		;773e
	add a,l			;7741   ; HL + A
	ld l,a			;7742
	jr nc,empieza_pista3		;7743   ; empieza_pista3: 0x11C bytes del circuito, desde 8000 + 0x180 x n
	inc h			;7745
empieza_pista3:		; 0x11C bytes del circuito, desde 8000 + 0x180 x n: el trafico
	call 0d4bfh		;7746   ; b48 pon_paleta_c: Los 16 colores de HL
	pop af			;7749
	push af			;774a
	ld l,000h		;774b
	ld d,a			;774d
	rra			;774e   ; de bit en bit
	rr l		;774f
	add a,d			;7751
	add a,080h		;7752
	ld h,a			;7754
	call 0d2ach		;7755   ; b48 vram_lee_alta: Lectura de los 64 KB de arriba
	ld c,09ch		;7758
	ld de,09a80h		;775a   ; 0x9A80 el trafico del circuito
empieza_pista4:		; Uno
	in a,(098h)		;775d   ; de la VRAM
	ld (de),a			;775f
	inc de			;7760
	ld a,c			;7761
	cp d			;7762
	jr nz,empieza_pista4		;7763   ; empieza_pista4: Uno
	pop af			;7765
empieza_pista5:		; Donde empieza y donde acaba
	ld hl,096a1h		;7766
	add a,a			;7769   ; x2
	add a,l			;776a   ; HL + A
	ld l,a			;776b
	jr nc,empieza_pista6		;776c   ; empieza_pista6: Y la primera cuenta
	inc h			;776e
empieza_pista6:		; Y la primera cuenta
	ld c,(hl)			;776f
	inc hl			;7770
	ld b,(hl)			;7771
	inc hl			;7772
	ld e,(hl)			;7773
	inc hl			;7774
	ld d,(hl)			;7775
	ld l,c			;7776
	ld h,b			;7777
	inc de			;7778
	call 0d2ach		;7779   ; b48 vram_lee_alta: Lectura de los 64 KB de arriba
	in a,(098h)		;777c   ; de la VRAM
	ei			;777e
	ld (ix+04bh),e		;777f   ; +0x4B final del circuito (bajo)
	ld (ix+04ch),d		;7782   ; +0x4C final del circuito (alto)
	ld (ix+02ch),a		;7785   ; +0x2C tramo: repeticiones
	inc hl			;7788
	ld (ix+02dh),l		;7789   ; +0x2D tramo: puntero (bajo)
	ld (ix+02eh),h		;778c   ; +0x2E tramo: puntero (alto)
	ret			;778f

; ----------------------------------------------------------------------
; DATOS pista_paleta: Que paleta lleva cada circuito: 00, 20 o 40
;   0x7790..0x77a0  (16 bytes)
DATA_pista_paleta:
	defb 000h,000h,000h,000h,020h,000h,020h,000h,020h,020h,000h,020h,000h,040h,040h,040h	; 7790  .... . .  . .@@@

; ======================================================================
; CODIGO 0x77a0..0x7991  (497 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== CHOQUES =====
; ----------------------------------------------------------------------
roza:		; Mira en la VRAM que hay a los lados del coche: contra lo que no es carretera, golpe
	ld a,(ix+04fh)		;77a0   ; +0x4F 2, va a boxes
	or a			;77a3
	ret nz			;77a4
	ld a,(ix+043h)		;77a5   ; +0x43 mando
	rrca			;77a8
	jr nc,roza_der		;77a9   ; roza_der: Va a la derecha
	call roza_izq		;77ab   ; roza_izq: La casilla de la izquierda
	jr nc,roza_coche		;77ae   ; roza_coche: ¿Le ha tocado otro coche?
	ld a,(ix+05bh)		;77b0   ; +0x5B ya ha tocado
	or a			;77b3
	ret nz			;77b4
	inc a			;77b5
	ld (ix+05bh),a		;77b6   ; +0x5B ya ha tocado
	call 09821h		;77b9   ; b08 golpe: Un toque
	ret			;77bc
roza_der:		; Va a la derecha
	rrca			;77bd   ; entre 4
	rrca			;77be
	jr nc,roza_coche		;77bf   ; roza_coche: ¿Le ha tocado otro coche?
	call roza_dcha		;77c1   ; roza_dcha: La de la derecha
	jr nc,roza_coche		;77c4   ; roza_coche: ¿Le ha tocado otro coche?
	ld a,(ix+05bh)		;77c6   ; +0x5B ya ha tocado
	or a			;77c9
	ret nz			;77ca
	inc a			;77cb
	ld (ix+05bh),a		;77cc   ; +0x5B ya ha tocado
	call 09821h		;77cf   ; b08 golpe: Un toque
	ret			;77d2
roza_coche:		; ¿Le ha tocado otro coche?
	ld a,(0d022h)		;77d3   ; 0xD022 trafico que toca
	or a			;77d6
	jr z,roza_no		;77d7   ; roza_no: Nada
	dec a			;77d9
	ld a,021h		;77da
	jr nz,roza_coche2		;77dc   ; roza_coche2: Sale despedido
	ld a,024h		;77de
roza_coche2:		; Sale despedido
	ld (ix+043h),a		;77e0   ; +0x43 mando
	call 09821h		;77e3   ; b08 golpe: Un toque
	ret			;77e6
roza_no:		; Nada
	xor a			;77e7
	ld (ix+05bh),a		;77e8   ; +0x5B ya ha tocado
	ret			;77eb
roza_izq:		; La casilla de la izquierda
	ld hl,(0d01dh)		;77ec   ; 0xD01D casilla a su izquierda
	call 0d2b0h		;77ef   ; b48 vram_lee_oculta: Lectura de la pagina que no se ve
	in a,(098h)		;77f2   ; de la VRAM
	ei			;77f4
	ld d,a			;77f5
	sub 060h		;77f6   ; las casillas van en tres juegos de 0x60
	jr c,roza_izq2		;77f8   ; roza_izq2: Sin la variante
	ld d,a			;77fa
roza_izq2:		; Sin la variante
	ld a,031h		;77fb
	cp d			;77fd
	ret nc			;77fe
	ld a,(ix+045h)		;77ff   ; +0x45 letreros: limite del choque
	cp 002h		;7802
	jr z,roza_izq3		;7804   ; roza_izq3: Con letreros a la vista el limite es otro
	scf			;7806   ; acarreo
	ret			;7807
roza_izq3:		; Con letreros a la vista el limite es otro
	ld a,045h		;7808
	cp d			;780a
	ret			;780b
roza_dcha:		; La de la derecha
	ld hl,(0d01fh)		;780c   ; 0xD01F casilla a su derecha
	call 0d2b0h		;780f   ; b48 vram_lee_oculta: Lectura de la pagina que no se ve
	in a,(098h)		;7812   ; de la VRAM
	ei			;7814
	ld d,a			;7815
	sub 060h		;7816   ; las casillas van en tres juegos de 0x60
	jr c,roza_dcha2		;7818   ; roza_dcha2: Sin la variante
	ld d,a			;781a
roza_dcha2:		; Sin la variante
	ld a,031h		;781b
	cp d			;781d
	ret nc			;781e
	ld a,(ix+045h)		;781f   ; +0x45 letreros: limite del choque
	cp 002h		;7822
	jr z,roza_dcha3		;7824   ; roza_dcha3: El otro limite
	scf			;7826   ; acarreo
	ret			;7827
roza_dcha3:		; El otro limite
	ld a,053h		;7828
	cp d			;782a
	ret			;782b
sale_despacio:		; Fuera de la pista: derrapa y pierde 14 km/h por cuadro, o A si va a menos de 100
	ld hl,(0d000h)		;782c   ; 0xD000 velocidad del que toca
	ld a,h			;782f
	ld b,020h		;7830   ; 32
	or a			;7832
	ld a,014h		;7833
	jr nz,sale_despacio2		;7835   ; sale_despacio2: Desgasta neumaticos
	ld a,00ah		;7837
	ld b,006h		;7839
sale_despacio2:		; Desgasta neumaticos
	call 09384h		;783b   ; b08 gasta_derrape: Lo de derrapar
	call 08eb6h		;783e   ; b08 resta_bcd: HL menos B, en BCD y sin bajar de 0
	ret			;7841
mira_fila:		; Que tipo de fila hay debajo del coche, y donde empieza
	ld l,030h		;7842
	ld h,(ix+033h)		;7844   ; +0x33 X de las filas (alto)
	ld c,(hl)			;7847
	inc l			;7848
	inc l			;7849
	ld a,(hl)			;784a
	add a,00ah		;784b
	ld l,a			;784d
	ld a,(hl)			;784e
	ld (ix+040h),a		;784f   ; +0x40 X de esa fila
	ld a,00dh		;7852
	add a,c			;7854
	ld l,a			;7855
	ld a,(hl)			;7856
	ld (ix+03fh),a		;7857   ; +0x3F tipo de fila que pisa
	cp 05eh		;785a
	ret c			;785c
	cp 064h		;785d
	ret nc			;785f
	xor a			;7860
	ld (ix+04fh),a		;7861   ; +0x4F 2, va a boxes
	ret			;7864
mira_choque:		; Que hay justo delante: cero, carretera; acarreo, un golpe
	ld a,(ix+03dh)		;7865   ; +0x3D lo que hace solo: 0 nada, 1 se aparta, 2 a 13 boxes
	cp 002h		;7868
	jr c,mira_choque2		;786a   ; mira_choque2: Lee dos casillas
mira_nada:		; Nada
	xor a			;786c
	ret			;786d
mira_choque2:		; Lee dos casillas
	ld a,(ix+04fh)		;786e   ; +0x4F 2, va a boxes
	or a			;7871
	jr nz,mira_nada		;7872   ; mira_nada: Nada
	call 0d2b0h		;7874   ; b48 vram_lee_oculta: Lectura de la pagina que no se ve
	in a,(098h)		;7877   ; de la VRAM
	ld d,a			;7879
	sub 060h		;787a   ; las casillas van en tres juegos de 0x60
	jr nc,mira_choque3		;787c   ; mira_choque3: La otra
	ld a,d			;787e
mira_choque3:		; La otra
	ld d,a			;787f
	ld e,a			;7880
	in a,(098h)		;7881   ; de la VRAM
	ei			;7883
	ld l,a			;7884
	sub 060h		;7885   ; las casillas van en tres juegos de 0x60
	jr nc,mira_choque4		;7887   ; mira_choque4: La mayor
	ld a,l			;7889
mira_choque4:		; La mayor
	cp d			;788a
	jr nc,mira_choque5		;788b   ; mira_choque5: Sin la variante
	ld a,d			;788d
mira_choque5:		; Sin la variante
	ld d,a			;788e
	sub 060h		;788f   ; las casillas van en tres juegos de 0x60
	jr nc,mira_choque6		;7891   ; mira_choque6: Hierba, 1C y 1D
	ld a,d			;7893
mira_choque6:		; Hierba, 1C y 1D
	ld d,a			;7894
	cp 032h		;7895
	jr nc,mira_duro		;7897   ; mira_duro: Algo duro
	cp 01ch		;7899
	jr z,mira_hierba		;789b   ; mira_hierba: Pisa la hierba
	cp 01dh		;789d
	jr nz,mira_nada		;789f   ; mira_nada: Nada
mira_hierba:		; Pisa la hierba
	or h			;78a1
	ret			;78a2
mira_duro:		; Algo duro
	ld a,(ix+045h)		;78a3   ; +0x45 letreros: limite del choque
	cp 002h		;78a6
	jr nz,mira_golpe		;78a8   ; mira_golpe: Se para en seco
	ld a,d			;78aa
	cp 04bh		;78ab
	jr c,mira_duro2		;78ad   ; mira_duro2: Distintas
	cp 053h		;78af
	jr c,mira_nada		;78b1   ; mira_nada: Nada
mira_golpe:		; Se para en seco
	xor a			;78b3
	ld (ix+029h),a		;78b4   ; +0x29 posicion, fraccion
	ld (ix+024h),a		;78b7   ; +0x24 nitro en marcha
	ld a,(ix+05bh)		;78ba   ; +0x5B ya ha tocado
	or a			;78bd
	ret nz			;78be
	inc a			;78bf
	ld (ix+05bh),a		;78c0   ; +0x5B ya ha tocado
	call 09821h		;78c3   ; b08 golpe: Un toque
	or h			;78c6
	scf			;78c7   ; acarreo
	ret			;78c8
mira_duro2:		; Distintas: solo la mitad
	sub e			;78c9
	ret z			;78ca
	jr mira_golpe		;78cb   ; mira_golpe: Se para en seco
mira_boxes:		; ¿Ha entrado en el area de servicio? Si va por la izquierda del todo, el juego toma el mando
	ld a,(ix+03fh)		;78cd   ; +0x3F tipo de fila que pisa
	cp 05ch		;78d0
	jr nc,mira_boxes3		;78d2   ; mira_boxes3: El paso en el que esta
	sub 054h		;78d4
	jr c,mira_boxes3		;78d6   ; mira_boxes3: El paso en el que esta
	ld h,a			;78d8
	ld a,(ix+040h)		;78d9   ; +0x40 X de esa fila
	add a,003h		;78dc
	add a,a			;78de   ; x2
	add a,a			;78df   ; x4
	add a,a			;78e0   ; x8
	ld c,a			;78e1
	ld a,(ix+011h)		;78e2   ; +0x11 X en la pista
	cp c			;78e5
	jr nc,mira_boxes3		;78e6   ; mira_boxes3: El paso en el que esta
	ld a,h			;78e8
	ld h,(ix+02bh)		;78e9   ; +0x2B posicion (alto)
	add a,a			;78ec   ; x2
	add a,a			;78ed   ; x4
	add a,a			;78ee   ; x8
	add a,008h		;78ef
	add a,(ix+02ah)		;78f1   ; +0x2A posicion (bajo)
	jr nc,mira_boxes2		;78f4   ; mira_boxes2: Donde acaba
	inc h			;78f6
mira_boxes2:		; Donde acaba
	and 0f8h		;78f7   ; de ocho en ocho
	ld (ix+041h),a		;78f9   ; +0x41 final del area (bajo)
	ld (ix+042h),h		;78fc   ; +0x42 final del area (alto)
	ld a,002h		;78ff
	ld (ix+04fh),a		;7901   ; +0x4F 2, va a boxes
	ld (ix+03dh),a		;7904   ; +0x3D lo que hace solo: 0 nada, 1 se aparta, 2 a 13 boxes
mira_boxes3:		; El paso en el que esta
	ld a,(ix+03dh)		;7907   ; +0x3D lo que hace solo: 0 nada, 1 se aparta, 2 a 13 boxes
	or a			;790a
	ret			;790b

; ----------------------------------------------------------------------
; ===== HACIA DONDE VA UN RIVAL =====
; ----------------------------------------------------------------------
esquiva:		; Que trafico hay en el sitio al que va
	xor a			;790c
	ld l,(ix+02ah)		;790d   ; +0x2A posicion (bajo)
	ld h,(ix+02bh)		;7910   ; +0x2B posicion (alto)
	ld de,(0d008h)		;7913   ; 0xD008 por donde va el trafico
	sbc hl,de		;7917
	jr nc,esquiva2		;7919   ; esquiva2: Delante de la ventana
	ld b,a			;791b
	ret			;791c
esquiva2:		; Delante de la ventana
	ld (0d006h),hl		;791d   ; 0xD006 sprites: posicion
	call trafico_de		;7920   ; trafico_de: Que coche toca en la posicion HL
	ld a,(0d006h)		;7923   ; 0xD006 sprites: posicion
	cp 028h		;7926   ; ¿recto?
	jr nc,esquiva3		;7928   ; esquiva3: La siguiente
	ld a,(hl)			;792a
	and 0f0h		;792b   ; los cuatro bits de arriba
	jr nz,esquiva_algo		;792d   ; esquiva_algo: Hay algo
esquiva3:		; La siguiente
	inc hl			;792f
	ld a,(hl)			;7930
	and 0f0h		;7931   ; los cuatro bits de arriba
	jr nz,esquiva_algo		;7933   ; esquiva_algo: Hay algo
	ld a,(0d0a4h)		;7935   ; 0xD0A4 lado que se prueba
	ld b,a			;7938
	or a			;7939
	ret nz			;793a
	ld a,(ix+03fh)		;793b   ; +0x3F tipo de fila que pisa
	cp 004h		;793e
	jr c,esquiva_recto		;7940   ; esquiva_recto: Recto
	ld a,(ix+05fh)		;7942   ; +0x5F lado al que va
	ld b,004h		;7945
	sub c			;7947
	jr nc,esquiva4		;7948   ; esquiva4: Lo justo
	ld b,001h		;794a
	neg		;794c   ; cambia el signo
esquiva4:		; Lo justo
	cp 008h		;794e
	ret nc			;7950
esquiva_recto:		; Recto
	ld b,000h		;7951
	ret			;7953
esquiva_algo:		; Hay algo: cuanto ocupa
	cp 050h		;7954
	call nc,vaiven		;7956   ; vaiven: Los que cambian de carril
	push af			;7959
	ld a,b			;795a
	rra			;795b   ; de bit en bit
	and 078h		;795c
	ld b,a			;795e
	pop af			;795f
	cp b			;7960
	jr c,esquiva_algo2		;7961   ; esquiva_algo2: Por que lado
	ld a,b			;7963
esquiva_algo2:		; Por que lado
	ld e,a			;7964
	ld b,001h		;7965
	sub 00ah		;7967
	sub c			;7969
	jr nc,esquiva_algo3		;796a   ; esquiva_algo3: Cabe
	ld b,004h		;796c
	neg		;796e   ; cambia el signo
esquiva_algo3:		; Cabe
	cp 00ch		;7970
	jr c,esquiva_algo4		;7972   ; esquiva_algo4: Segun el sitio
	ld b,000h		;7974
	ret			;7976
esquiva_algo4:		; Segun el sitio
	ld a,e			;7977
	cp 018h		;7978
	jr c,esquiva_der		;797a   ; esquiva_der: A la derecha
	cp 028h		;797c   ; ¿recto?
	jr c,esquiva_fin		;797e   ; esquiva_fin: Si no puede, frena
	ld b,001h		;7980
	jr esquiva_fin		;7982   ; esquiva_fin: Si no puede, frena
esquiva_der:		; A la derecha
	ld b,004h		;7984
esquiva_fin:		; Si no puede, frena
	ld a,(0d0a4h)		;7986   ; 0xD0A4 lado que se prueba
	or a			;7989
	ret z			;798a   ; nada que hacer
	cp b			;798b
	ret nz			;798c
	or 020h		;798d
	ld b,a			;798f
	ret			;7990

; ----------------------------------------------------------------------
; DATOS boxes_centros: El centro del carril en cada fila de un area de
;   servicio
;   0x7991..0x79c0  (47 bytes)
DATA_boxes_centros:
	defb 024h,024h,024h,024h,024h,024h,024h,025h,026h,027h,028h,029h,02ah,02bh,02bh,02ah	; 7991  $$$$$$$%&'()*++*
	defb 029h,028h,027h,026h,025h,024h,024h,0feh,0feh,0feh,0feh,000h,000h,000h,000h,000h	; 79a1  )('&%$$.........
	defb 000h,001h,001h,002h,002h,002h,002h,001h,001h,001h,000h,000h,000h,000h,000h	; 79b1  ...............

; ======================================================================
; CODIGO 0x79c0..0x7aef  (303 bytes)
; ======================================================================


timon:		; B: 1 a la izquierda, 4 a la derecha, 0 recto. Los rivales paran cuando les queda poca gasolina o van gastados
	ld a,(ix+03fh)		;79c0   ; +0x3F tipo de fila que pisa
	ld e,a			;79c3
	ld hl,063c9h		;79c4
	ld a,(ix+04fh)		;79c7   ; +0x4F 2, va a boxes
	or a			;79ca
	jr nz,timon_boxes		;79cb   ; timon_boxes: Va a boxes
	ld a,e			;79cd
	cp 054h		;79ce
	jr c,timon_centro		;79d0   ; timon_centro: El centro de la pista
	cp 05eh		;79d2
	jr nc,timon_centro		;79d4   ; timon_centro: El centro de la pista
	ld a,(ix+020h)		;79d6   ; +0x20 gasolina
	cp 00ah		;79d9
	jr c,timon_boxes		;79db   ; timon_boxes: Va a boxes
	ld a,(ix+034h)		;79dd   ; +0x34 desgaste del motor
	cp 080h		;79e0
	jr nc,timon_boxes		;79e2   ; timon_boxes: Va a boxes
	ld a,(ix+035h)		;79e4   ; +0x35 desgaste de los neumaticos
	cp 080h		;79e7
	jr c,timon_centro		;79e9   ; timon_centro: El centro de la pista
timon_boxes:		; Va a boxes: con los centros del carril
	ld a,e			;79eb
	sub 050h		;79ec
	ld e,a			;79ee
	ld hl,07991h		;79ef
timon_centro:		; El centro de la pista
	ld a,e			;79f2
	add a,l			;79f3   ; HL + A
	ld l,a			;79f4
	jr nc,timon_centro2		;79f5   ; timon_centro2: Mas la X de la fila
	inc h			;79f7
timon_centro2:		; Mas la X de la fila
	ld a,(hl)			;79f8
	and 0f0h		;79f9   ; los cuatro bits de arriba
	ld b,a			;79fb
	ld a,00fh		;79fc
	and (hl)			;79fe
	add a,(ix+040h)		;79ff   ; +0x40 X de esa fila
	sub 007h		;7a02
	add a,a			;7a04   ; x2
	add a,a			;7a05   ; x4
	jr c,timon_der		;7a06   ; timon_der: A la derecha
	add a,a			;7a08   ; x2
	and 0f8h		;7a09   ; de ocho en ocho
	add a,004h		;7a0b
	sub (ix+011h)		;7a0d   ; +0x11 X en la pista
	jr c,timon_izq		;7a10   ; timon_izq: ¿Se ha ido al otro lado?
	neg		;7a12   ; cambia el signo
	ld c,a			;7a14
	ld a,004h		;7a15
	ld (0d0a4h),a		;7a17   ; 0xD0A4 lado que se prueba
	call esquiva		;7a1a   ; esquiva: Que trafico hay en el sitio al que va
	ld a,b			;7a1d
	rra			;7a1e   ; de bit en bit
	jr c,timon_izq3		;7a1f   ; timon_izq3: A la izquierda
timon_der:		; A la derecha
	ld b,004h		;7a21
	ret			;7a23
timon_izq:		; ¿Se ha ido al otro lado?
	neg		;7a24   ; cambia el signo
	ld c,a			;7a26
	ld a,b			;7a27
	rrca			;7a28
	and 078h		;7a29
	sub 008h		;7a2b
	cp c			;7a2d
	jr c,timon_izq2		;7a2e   ; timon_izq2: Mira si puede
	xor a			;7a30
	ld (0d0a4h),a		;7a31   ; 0xD0A4 lado que se prueba
	call esquiva		;7a34   ; esquiva: Que trafico hay en el sitio al que va
	ld a,b			;7a37
	bit 2,a		;7a38
	jr nz,timon_der		;7a3a   ; timon_der: A la derecha
	rra			;7a3c   ; de bit en bit
	jr nc,timon_recto		;7a3d   ; timon_recto: Recto
	jr timon_izq3		;7a3f   ; timon_izq3: A la izquierda
timon_izq2:		; Mira si puede
	ld a,001h		;7a41
	ld (0d0a4h),a		;7a43   ; 0xD0A4 lado que se prueba
	call esquiva		;7a46   ; esquiva: Que trafico hay en el sitio al que va
	bit 2,b		;7a49
	jr nz,timon_der		;7a4b   ; timon_der: A la derecha
timon_izq3:		; A la izquierda
	ld b,001h		;7a4d
	ret			;7a4f
timon_recto:		; Recto
	ld b,000h		;7a50
	ret			;7a52

; ----------------------------------------------------------------------
; ===== FRENOS, MARCADOR Y PINCHAZOS =====
; ----------------------------------------------------------------------
freno:		; Con el freno apretado: 50 km/h menos y desgaste. Rotos, solo responden una de cada seis veces
	bit 5,a		;7a53
	ret z			;7a55
	call 093cah		;7a56   ; b08 gasta_frenos: Tres de cada cuatro veces
	ld a,(de)			;7a59
	or a			;7a5a
	jr z,freno_si		;7a5b   ; freno_si: Frena
	inc e			;7a5d
	ld a,(de)			;7a5e
	or a			;7a5f
	jr z,freno_roto		;7a60   ; freno_roto: Otras cinco
	dec a			;7a62
	ld (de),a			;7a63
	ret			;7a64
freno_roto:		; Otras cinco
	ld a,005h		;7a65
	ld (de),a			;7a67
freno_si:		; Frena
	ld b,032h		;7a68
	jp 08eb6h		;7a6a   ; b08 resta_bcd: HL menos B, en BCD y sin bajar de 0
numero4:		; Cuatro cifras de DE en decimal
	call 0d279h		;7a6d   ; b48 vram_oculta: Escritura en la pagina que no se ve
	ld bc,003e8h		;7a70
	call numero_cifra		;7a73   ; numero_cifra: Una cifra
	ld bc,00064h		;7a76
	call numero_cifra		;7a79   ; numero_cifra: Una cifra
	ld bc,0000ah		;7a7c
	call numero_cifra		;7a7f   ; numero_cifra: Una cifra
	ld a,e			;7a82
	call numero_pon		;7a83   ; numero_pon: La escribe
	ei			;7a86
	ret			;7a87
numero_cifra:		; Una cifra
	xor a			;7a88
	ex de,hl			;7a89   ; cambia DE y HL
numero_resta:		; Resta hasta pasarse
	ld e,l			;7a8a
	ld d,h			;7a8b
	sbc hl,bc		;7a8c
	jr c,numero_pon		;7a8e   ; numero_pon: La escribe
	inc a			;7a90
	jr numero_resta		;7a91   ; numero_resta: Resta hasta pasarse
numero_pon:		; La escribe
	add a,0e6h		;7a93   ; a cifra del panel
	out (098h),a		;7a95   ; a la VRAM
	ret			;7a97
pierde_control:		; Con los neumaticos muy gastados (0x90), el coche se empieza a ir
	ld a,(ix+035h)		;7a98   ; +0x35 desgaste de los neumaticos
	cp 090h		;7a9b
	ret c			;7a9d
	ld a,(ix+054h)		;7a9e   ; +0x54 derrape: cuenta
	or a			;7aa1
	ret nz			;7aa2
	call 09516h		;7aa3   ; b08 azar63: Azar de 0 a 63
	and 003h		;7aa6   ; 0 a 3
	ld (ix+053h),a		;7aa8   ; +0x53 derrape: serie
	ld a,080h		;7aab
	ld (ix+054h),a		;7aad   ; +0x54 derrape: cuenta
	ret			;7ab0
volante_loco:		; Lo que hace el volante: el mando, o el derrape que toque
	ld a,(ix+03dh)		;7ab1   ; +0x3D lo que hace solo: 0 nada, 1 se aparta, 2 a 13 boxes
	or a			;7ab4
	jr nz,volante_mando		;7ab5   ; volante_mando: El mando
	ld a,(ix+008h)		;7ab7   ; +0x08 velocidad (BCD, alto)
	cp 002h		;7aba
	jr c,volante_mando		;7abc   ; volante_mando: El mando
	push hl			;7abe
	call derrape		;7abf   ; derrape: Una de cuatro series de ocho cuadros
	pop hl			;7ac2
	ret c			;7ac3
volante_mando:		; El mando
	ld a,(ix+043h)		;7ac4   ; +0x43 mando
	ret			;7ac7
derrape:		; Una de cuatro series de ocho cuadros
	ld hl,derrape_series		;7ac8
	ld a,(ix+054h)		;7acb   ; +0x54 derrape: cuenta
	or a			;7ace
	ret z			;7acf   ; nada que hacer
	dec a			;7ad0
	ld (ix+054h),a		;7ad1   ; +0x54 derrape: cuenta
	cp 010h		;7ad4
	ret nc			;7ad6
	sub 008h		;7ad7
	jr nc,derrape2		;7ad9   ; derrape2: Los ultimos
	xor a			;7adb
derrape2:		; Los ultimos
	add a,l			;7adc   ; HL + A
	ld l,a			;7add
	jr nc,derrape3		;7ade   ; derrape3: La serie
	inc h			;7ae0
derrape3:		; La serie
	ld a,(ix+053h)		;7ae1   ; +0x53 derrape: serie
	add a,a			;7ae4   ; x2
	add a,a			;7ae5   ; x4
	add a,a			;7ae6   ; x8
	add a,l			;7ae7   ; HL + A
	ld l,a			;7ae8
	jr nc,derrape4		;7ae9   ; derrape4: Lo que hace en este
	inc h			;7aeb
derrape4:		; Lo que hace en este
	ld a,(hl)			;7aec
	scf			;7aed   ; acarreo
derrape_series:		; El `ret` y, detras, las cuatro series: ocho valores cada una
	ret			;7aee

; ----------------------------------------------------------------------
; DATOS derrape_lista: Sigue
;   0x7aef..0x7b0d  (30 bytes)
DATA_derrape_lista:
	defb 001h,000h,004h,004h,000h,001h,000h,004h,000h,001h,001h,000h,004h,004h,000h,001h	; 7aef  ................
	defb 000h,001h,000h,001h,004h,000h,001h,001h,000h,004h,000h,001h,000h,001h	; 7aff  ..............

; ======================================================================
; CODIGO 0x7b0d..0x7c24  (279 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== SPRITES =====
; ----------------------------------------------------------------------
sprites:		; Prepara la lista de los que se ven en las dos ventanas y la sube
	ld iy,097a9h		;7b0d   ; 0x97A9 los demas sprites
	ld a,(0c70bh)		;7b11   ; 0xC70B modo: 0 TESTING, 1 GP, 2 GP(VS), 3 demostracion
	or a			;7b14
	jr nz,sprites_j1		;7b15   ; sprites_j1: Sitio de los dos jugadores
	ld iy,097a5h		;7b17   ; 0x97A5 J2: su sprite
sprites_j1:		; Sitio de los dos jugadores
	ld a,(0c80eh)		;7b1b   ; 0xC80E J1: dibujo
	ld (097a3h),a		;7b1e   ; 0x97A3 J1: dibujo del sprite
	ld a,(0c90eh)		;7b21   ; 0xC90E J2: dibujo
	ld (097a7h),a		;7b24   ; 0x97A7 J2: dibujo del sprite
	ld ix,0c800h		;7b27   ; 0xC800 J1: piloto, 0 a 23
	ld a,(0c70bh)		;7b2b   ; 0xC70B modo: 0 TESTING, 1 GP, 2 GP(VS), 3 demostracion
	or a			;7b2e
	jr z,sprites_trafico1		;7b2f   ; sprites_trafico1: El trafico del circuito, en la ventana 1
	ld a,0c8h		;7b31
	ld (0d003h),a		;7b33   ; 0xD003 sprites: Y base
	call sprites_coches		;7b36   ; sprites_coches: Los coches que se ven desde la ficha IX
	ld ix,0c900h		;7b39   ; 0xC900 J2: piloto, 0 a 23
	ld a,028h		;7b3d
	ld (0d003h),a		;7b3f   ; 0xD003 sprites: Y base
	call sprites_coches		;7b42   ; sprites_coches: Los coches que se ven desde la ficha IX
	call sale_meta		;7b45   ; sale_meta: Los que ya han acabado se van por arriba
sprites_trafico1:		; El trafico del circuito, en la ventana 1
	ld a,(0c811h)		;7b48   ; 0xC811 J1: X en la pista
	and 004h		;7b4b
	ld (0d028h),a		;7b4d   ; 0xD028 sprites: puntos sueltos
	ld a,088h		;7b50
	ld (0d027h),a		;7b52   ; 0xD027 sprites: X base
	ld a,(0d025h)		;7b55   ; 0xD025 ventana 1: X en casillas
	ld (0d024h),a		;7b58   ; 0xD024 sprites: X de la ventana
	ld hl,(0c832h)		;7b5b   ; 0xC832 J1: X de las filas (bajo)
	ld (0d015h),hl		;7b5e   ; 0xD015 ventana: X de las filas
	ld hl,(0c830h)		;7b61   ; 0xC830 J1: filas a la vista (bajo)
	ld (0d01bh),hl		;7b64   ; 0xD01B ventana: filas
	ld hl,(0c82ah)		;7b67   ; 0xC82A J1: posicion (bajo)
	call trafico		;7b6a   ; trafico: Los que se ven en una ventana
	ld a,(0c946h)		;7b6d   ; 0xC946 J2: trafico que toca
	ld (0c846h),a		;7b70   ; 0xC846 J1: trafico que toca
	ld a,(0c70bh)		;7b73   ; 0xC70B modo: 0 TESTING, 1 GP, 2 GP(VS), 3 demostracion
	or a			;7b76
	jr z,sprites_charco		;7b77   ; sprites_charco: El charco que haya en la carretera
	ld a,(0c911h)		;7b79   ; 0xC911 J2: X en la pista
	and 004h		;7b7c
	ld (0d028h),a		;7b7e   ; 0xD028 sprites: puntos sueltos
	ld a,0e8h		;7b81
	ld (0d027h),a		;7b83   ; 0xD027 sprites: X base
	ld a,(0d026h)		;7b86   ; 0xD026 ventana 2: X en casillas
	ld (0d024h),a		;7b89   ; 0xD024 sprites: X de la ventana
	ld hl,(0c930h)		;7b8c   ; 0xC930 J2: filas a la vista (bajo)
	ld (0d01bh),hl		;7b8f   ; 0xD01B ventana: filas
	ld hl,(0c932h)		;7b92   ; 0xC932 J2: X de las filas (bajo)
	ld (0d015h),hl		;7b95   ; 0xD015 ventana: X de las filas
	ld hl,(0c92ah)		;7b98   ; 0xC92A J2: posicion (bajo)
	call trafico		;7b9b   ; trafico: Los que se ven en una ventana
sprites_charco:		; El charco que haya en la carretera
	ld bc,00004h		;7b9e
	ld hl,0c858h		;7ba1   ; 0xC858 J1: charco: dibujo
	call sprite_suelto		;7ba4   ; sprite_suelto: Un sprite de los de la ficha
	ld hl,0c958h		;7ba7   ; 0xC958 J2: charco: dibujo
	call sprite_suelto		;7baa   ; sprite_suelto: Un sprite de los de la ficha
	ld a,0d8h		;7bad
	ld (iy+000h),a		;7baf   ; +0x00 sprite: Y
	exx			;7bb2   ; cambia de registros
	ld hl,0a400h		;7bb3
	ld c,020h		;7bb6
	exx			;7bb8   ; cambia de registros
	ld de,097a1h		;7bb9   ; 0x97A1 J1: su sprite
	ld bc,09c00h		;7bbc
sprites_colores:		; El color de cada uno
	ld a,(de)			;7bbf
	cp 0d8h		;7bc0   ; ¿el final de la lista?
	jr z,sprites_sube		;7bc2   ; sprites_sube: A la VRAM
	inc de			;7bc4
	inc de			;7bc5
	ld a,(de)			;7bc6
	inc de			;7bc7
	ld l,a			;7bc8   ; HL = A
	ld h,000h		;7bc9
	add hl,hl			;7bcb   ; x2
	add hl,hl			;7bcc   ; x2
	add hl,bc			;7bcd
	push hl			;7bce
	exx			;7bcf   ; cambia de registros
	pop de			;7bd0
	ld b,c			;7bd1
	call 0d2fch		;7bd2   ; b48 sube_b: B bytes de DE a la pagina oculta
	add hl,bc			;7bd5
	ld a,h			;7bd6
	cp 0a6h		;7bd7
	jr nz,sprites_colores2		;7bd9   ; sprites_colores2: El siguiente
	ld h,0ach		;7bdb
sprites_colores2:		; El siguiente
	exx			;7bdd   ; cambia de registros
	inc de			;7bde
	jr sprites_colores		;7bdf   ; sprites_colores: El color de cada uno
sprites_sube:		; A la VRAM: con mas de 16, el resto a la segunda tabla
	ld hl,097a1h		;7be1   ; 0x97A1 J1: su sprite
	ld c,098h		;7be4   ; datos de la VRAM
	exx			;7be6   ; cambia de registros
	ld b,010h		;7be7
	ld hl,0a600h		;7be9
	call 0d279h		;7bec   ; b48 vram_oculta: Escritura en la pagina que no se ve
	xor a			;7bef
	ld (0d00fh),a		;7bf0   ; 0xD00F 1: mas de 16 sprites
sprites_uno:		; Dos sprites por coche: las dos mitades de color
	exx			;7bf3   ; cambia de registros
	ld a,(hl)			;7bf4
	cp 0d8h		;7bf5   ; ¿el final de la lista?
	jr z,$+48		;7bf7
	ld d,a			;7bf9
	out (c),d		;7bfa   ; al VDP
	inc hl			;7bfc
	ld e,(hl)			;7bfd
	out (c),e		;7bfe   ; al VDP
	inc hl			;7c00
	ld b,(hl)			;7c01
	out (c),b		;7c02   ; al VDP
	inc hl			;7c04
	out (c),a		;7c05   ; al VDP
	ld a,004h		;7c07
	out (c),d		;7c09   ; al VDP
	add a,b			;7c0b
	out (c),e		;7c0c   ; al VDP
	inc hl			;7c0e
	out (c),a		;7c0f   ; al VDP
	nop			;7c11   ; tiempo
	out (c),a		;7c12   ; al VDP
	exx			;7c14   ; cambia de registros
	djnz sprites_uno		;7c15   ; sprites_uno: Dos sprites por coche
	ld (0d00fh),a		;7c17   ; 0xD00F 1: mas de 16 sprites
	ld b,010h		;7c1a
	ld hl,0ae00h		;7c1c
	call 0d279h		;7c1f   ; b48 vram_oculta: Escritura en la pagina que no se ve
	jr sprites_uno		;7c22   ; sprites_uno: Dos sprites por coche

; ----------------------------------------------------------------------
; DATOS resto_7c24: Codigo que nadie alcanza
;   0x7c24..0x7c27  (3 bytes)
DATA_resto_7c24:
	defb 0d9h,03eh,0d8h	; 7c24

; ======================================================================
; CODIGO 0x7c27..0x7ce2  (187 bytes)
; ======================================================================


sprites_fin:		; La marca de fin
	out (098h),a		;7c27   ; a la VRAM
	ei			;7c29
	ret			;7c2a
sprites_coches:		; Los coches que se ven desde la ficha IX
	push ix		;7c2b   ; DE, la ficha
	pop de			;7c2d
	ld e,012h		;7c2e
	ld hl,0c800h		;7c30   ; 0xC800 J1: piloto, 0 a 23
sprites_coche:		; Uno
	push de			;7c33
	ld a,d			;7c34
	cp h			;7c35
	jr z,sprites_coche3		;7c36   ; sprites_coche3: El siguiente
	ld a,(ix+03dh)		;7c38   ; +0x3D lo que hace solo: 0 nada, 1 se aparta, 2 a 13 boxes
	cp 006h		;7c3b   ; ¿seis?
	jr c,sprites_coche2		;7c3d   ; sprites_coche2: Si cae dentro del ancho de la ventana
	cp 00dh		;7c3f   ; ¿fin de linea?
	jr c,sprites_solo		;7c41   ; sprites_solo: En boxes no se ve a nadie mas
sprites_coche2:		; Si cae dentro del ancho de la ventana
	ld l,04dh		;7c43
	ld a,(hl)			;7c45
	cp l			;7c46
	jr nc,sprites_coche3		;7c47   ; sprites_coche3: El siguiente
	ld l,011h		;7c49
	ld e,l			;7c4b
	ld a,(hl)			;7c4c
	and 0fch		;7c4d   ; de cuatro en cuatro
	ld b,a			;7c4f
	and 0fch		;7c50   ; de cuatro en cuatro
	ld a,(de)			;7c52
	and 0fch		;7c53   ; de cuatro en cuatro
	sub b			;7c55
	ld b,a			;7c56
	and 0fch		;7c57   ; de cuatro en cuatro
	ld b,a			;7c59
	cp 026h		;7c5a
	jr c,sprites_coche4		;7c5c   ; sprites_coche4: Su sitio
	cp 0d6h		;7c5e
	jr nc,sprites_coche4		;7c60   ; sprites_coche4: Su sitio
sprites_coche3:		; El siguiente
	pop de			;7c62
	inc h			;7c63
	ld a,h			;7c64
	sub 0d0h		;7c65
	jr nz,sprites_coche		;7c67   ; sprites_coche: Uno
	ret			;7c69
sprites_solo:		; En boxes no se ve a nadie mas
	pop de			;7c6a
	ret			;7c6b
sprites_coche4:		; Su sitio
	ld l,02ah		;7c6c
	ld a,(hl)			;7c6e
	inc hl			;7c6f
	ex af,af'			;7c70   ; guarda A
	ld a,(hl)			;7c71
	exx			;7c72   ; cambia de registros
	ld d,a			;7c73
	ex af,af'			;7c74   ; guarda A
	ld e,a			;7c75
	ld l,(ix+02ah)		;7c76   ; +0x2A posicion (bajo)
	ld h,(ix+02bh)		;7c79   ; +0x2B posicion (alto)
	call distancia		;7c7c   ; distancia: Cuantos puntos por delante o por detras
	jr c,sprites_coche5		;7c7f   ; sprites_coche5: No cabe
	ld (iy+000h),a		;7c81   ; +0x00 sprite: Y
	ld c,a			;7c84
	exx			;7c85   ; cambia de registros
	ld a,(0d003h)		;7c86   ; 0xD003 sprites: Y base
	sub b			;7c89
	ld (iy+001h),a		;7c8a   ; +0x01 sprite: X
	ld l,00eh		;7c8d
	ld a,(hl)			;7c8f
	ld (iy+002h),a		;7c90   ; +0x02 sprite: dibujo
	ld bc,00004h		;7c93
	add iy,bc		;7c96
	exx			;7c98   ; cambia de registros
sprites_coche5:		; No cabe
	exx			;7c99   ; cambia de registros
	jp sprites_coche3		;7c9a   ; sprites_coche3: El siguiente
distancia:		; Cuantos puntos por delante o por detras; acarreo si no se ve
	ld a,076h		;7c9d
	add a,l			;7c9f   ; HL + A
	ld l,a			;7ca0
	jr nc,distancia2		;7ca1   ; distancia2: Resta
	inc h			;7ca3
distancia2:		; Resta
	or a			;7ca4   ; sin acarreo
	sbc hl,de		;7ca5
	ret c			;7ca7
	ld a,h			;7ca8
	or a			;7ca9
	jr nz,distancia3		;7caa   ; distancia3: Lejos
	ld a,0c0h		;7cac
	cp l			;7cae
	ld a,l			;7caf
	ret			;7cb0
distancia3:		; Lejos
	scf			;7cb1   ; acarreo
	ret			;7cb2
trafico_de:		; Que coche toca en la posicion HL: uno cada 64 puntos, y la lista se repite cada 376
	ld (0d006h),hl		;7cb3   ; 0xD006 sprites: posicion
	srl h		;7cb6
	rr l		;7cb8
	srl h		;7cba
	rr l		;7cbc
	srl h		;7cbe
	rr l		;7cc0
	srl h		;7cc2
	rr l		;7cc4
	srl h		;7cc6
	rr l		;7cc8
	srl h		;7cca
	rr l		;7ccc
trafico_de2:		; Da la vuelta
	ld de,00178h		;7cce
	push hl			;7cd1
	or a			;7cd2   ; sin acarreo
	sbc hl,de		;7cd3
	jr nc,trafico_de4		;7cd5   ; trafico_de4: Justo
	pop hl			;7cd7
trafico_de3:		; HL, su byte
	ld de,09a80h		;7cd8   ; 0x9A80 el trafico del circuito
	add hl,de			;7cdb
	ret			;7cdc
trafico_de4:		; Justo
	pop de			;7cdd
	jr z,trafico_de3		;7cde   ; trafico_de3: HL, su byte
	jr trafico_de2		;7ce0   ; trafico_de2: Da la vuelta

; ----------------------------------------------------------------------
; DATOS trafico_vaiven: Los que cambian de carril: 16 sitios
;   0x7ce2..0x7cf3  (17 bytes)
DATA_trafico_vaiven:
	defb 01eh,024h,029h,02ch,02dh,02ch,029h,024h,01eh,017h,012h,00fh,00eh,00fh,012h,017h	; 7ce2  .$),-,)$........
	defb 01dh	; 7cf2

; ======================================================================
; CODIGO 0x7cf3..0x7f70  (637 bytes)
; ======================================================================


trafico:		; Los que se ven en una ventana
	xor a			;7cf3
	ld (0c946h),a		;7cf4   ; 0xC946 J2: trafico que toca
	ld de,(0d008h)		;7cf7   ; 0xD008 por donde va el trafico
	sbc hl,de		;7cfb
	ret c			;7cfd
	call trafico_de		;7cfe   ; trafico_de: Que coche toca en la posicion HL
	ld b,003h		;7d01
trafico_uno:		; Uno
	ld a,(hl)			;7d03
	and 0f0h		;7d04   ; los cuatro bits de arriba
	jr nz,trafico_pinta		;7d06   ; trafico_pinta: Su sitio
	exx			;7d08   ; cambia de registros
trafico_no:		; No se ve
	exx			;7d09   ; cambia de registros
trafico_otro:		; El siguiente
	inc hl			;7d0a
	djnz trafico_uno		;7d0b   ; trafico_uno: Uno
	ret			;7d0d
trafico_pinta:		; Su sitio
	cp 050h		;7d0e
	call nc,vaiven		;7d10   ; vaiven: Los que cambian de carril
	ld (0d0a4h),a		;7d13   ; 0xD0A4 lado que se prueba
	ld a,b			;7d16
	dec a			;7d17
	rrca			;7d18   ; entre 4
	rrca			;7d19
	ld c,a			;7d1a
	ld a,(0d006h)		;7d1b   ; 0xD006 sprites: posicion
	and 03fh		;7d1e
	add a,c			;7d20
	ld c,a			;7d21
	add a,007h		;7d22
	cp 0c0h		;7d24   ; ¿192?
	jr nc,trafico_otro		;7d26   ; trafico_otro: El siguiente
	ld (iy+000h),a		;7d28   ; +0x00 sprite: Y
	ld a,c			;7d2b
	exx			;7d2c   ; cambia de registros
	rrca			;7d2d   ; entre 8
	rrca			;7d2e
	rrca			;7d2f
	and 01fh		;7d30   ; 0 a 31
	ld d,a			;7d32
	call trafico_equis		;7d33   ; trafico_equis: Donde cae la pista en la fila A
	ld e,a			;7d36
	inc d			;7d37
	dec d			;7d38
	jr z,trafico_pinta2		;7d39   ; trafico_pinta2: La X, con la curva
	push af			;7d3b
	dec d			;7d3c
	ld a,d			;7d3d
	call trafico_equis		;7d3e   ; trafico_equis: Donde cae la pista en la fila A
	ld e,a			;7d41
	pop af			;7d42
	add a,e			;7d43
	rra			;7d44   ; de bit en bit
	ld e,a			;7d45
trafico_pinta2:		; La X, con la curva
	ld a,(0d028h)		;7d46   ; 0xD028 sprites: puntos sueltos
	ld d,a			;7d49
	ld hl,0d027h		;7d4a   ; 0xD027 sprites: X base
	ld a,(hl)			;7d4d
	add a,e			;7d4e
	sub d			;7d4f
	ex af,af'			;7d50   ; guarda A
	ld a,(hl)			;7d51
	cp 088h		;7d52
	jr z,trafico_pinta3		;7d54   ; trafico_pinta3: La otra ventana
	ex af,af'			;7d56   ; guarda A
	cp 051h		;7d57
	jp nc,trafico_no		;7d59   ; trafico_no: No se ve
	jr trafico_pinta4		;7d5c   ; trafico_pinta4: Cabe
trafico_pinta3:		; La otra ventana
	ex af,af'			;7d5e   ; guarda A
	cp 0a0h		;7d5f
	jp c,trafico_no		;7d61   ; trafico_no: No se ve
trafico_pinta4:		; Cabe
	ld (iy+001h),a		;7d64   ; +0x01 sprite: X
	ld d,a			;7d67
	sub (hl)			;7d68
	ld d,a			;7d69
	exx			;7d6a   ; cambia de registros
	ld a,(hl)			;7d6b
	exx			;7d6c   ; cambia de registros
	and 007h		;7d6d   ; 0 a 7
	ld e,06ch		;7d6f
	jr nz,trafico_choca		;7d71   ; trafico_choca: ¿Toca al jugador?
	ld e,05ah		;7d73
trafico_choca:		; ¿Toca al jugador?
	ld a,(iy+000h)		;7d75   ; +0x00 sprite: Y
	cp e			;7d78
	jr c,trafico_dibujo		;7d79   ; trafico_dibujo: Que dibujo es
	cp 082h		;7d7b
	jr nc,trafico_dibujo		;7d7d   ; trafico_dibujo: Que dibujo es
	ld a,d			;7d7f
	cp 035h		;7d80
	jr c,trafico_dibujo		;7d82   ; trafico_dibujo: Que dibujo es
	cp 049h		;7d84
	jr nc,trafico_dibujo		;7d86   ; trafico_dibujo: Que dibujo es
	cp 03fh		;7d88
	ld a,001h		;7d8a
	jr c,trafico_choca2		;7d8c   ; trafico_choca2: Por que lado
	inc a			;7d8e
trafico_choca2:		; Por que lado
	ld (0c946h),a		;7d8f   ; 0xC946 J2: trafico que toca
trafico_dibujo:		; Que dibujo es
	exx			;7d92   ; cambia de registros
	ld a,(hl)			;7d93
	and 007h		;7d94   ; 0 a 7
	jr z,trafico_dibujo2		;7d96   ; trafico_dibujo2: Los del tipo 0 son camiones
	inc a			;7d98
trafico_dibujo2:		; Los del tipo 0 son camiones: dos sprites de alto
	add a,a			;7d99   ; x2
	add a,a			;7d9a   ; x4
	add a,a			;7d9b   ; x8
	add a,0c0h		;7d9c
	ld (iy+002h),a		;7d9e   ; +0x02 sprite: dibujo
	ld de,00004h		;7da1
	cp 0c0h		;7da4   ; ¿192?
	jr nz,trafico_sigue		;7da6   ; trafico_sigue: El siguiente
	add a,008h		;7da8
	ld (iy+006h),a		;7daa   ; +0x06 segundo: dibujo
	ld a,(iy+000h)		;7dad   ; +0x00 sprite: Y
	add a,010h		;7db0
	ld (iy+004h),a		;7db2   ; +0x04 segundo: Y
	ld a,(iy+001h)		;7db5   ; +0x01 sprite: X
	ld (iy+005h),a		;7db8   ; +0x05 segundo: X
	ld de,00008h		;7dbb
trafico_sigue:		; El siguiente
	add iy,de		;7dbe
	jp trafico_otro		;7dc0   ; trafico_otro: El siguiente
trafico_equis:		; Donde cae la pista en la fila A
	ld hl,(0d01bh)		;7dc3   ; 0xD01B ventana: filas
	add a,l			;7dc6
	ld l,a			;7dc7
	ld c,(hl)			;7dc8
	ld b,000h		;7dc9
	ld hl,063c9h		;7dcb
	add hl,bc			;7dce
	ld a,(hl)			;7dcf
	and 00fh		;7dd0   ; 0 a 15
	ld b,a			;7dd2
	ld a,(hl)			;7dd3
	rrca			;7dd4
	and 078h		;7dd5
	ld e,a			;7dd7
	ld a,(0d024h)		;7dd8   ; 0xD024 sprites: X de la ventana
	ld c,a			;7ddb
	ld hl,(0d015h)		;7ddc   ; 0xD015 ventana: X de las filas
	ld a,016h		;7ddf
	sub d			;7de1
	add a,l			;7de2
	ld l,a			;7de3
	ld a,(hl)			;7de4
	add a,b			;7de5
	sub c			;7de6
	add a,a			;7de7   ; x2
	add a,a			;7de8   ; x4
	add a,a			;7de9   ; x8
	ex af,af'			;7dea   ; guarda A
	ld a,(0d0a4h)		;7deb   ; 0xD0A4 lado que se prueba
	cp e			;7dee
	jr c,trafico_equis2		;7def   ; trafico_equis2: Suma
	ex af,af'			;7df1   ; guarda A
	add a,e			;7df2
	ret			;7df3
trafico_equis2:		; Suma
	ld b,a			;7df4
	ex af,af'			;7df5   ; guarda A
	add a,b			;7df6
	ret			;7df7
vaiven:		; Los que cambian de carril
	push de			;7df8
	sub 050h		;7df9
	rrca			;7dfb   ; entre 8
	rrca			;7dfc
	rrca			;7dfd
	ld e,a			;7dfe
	ld a,(0d00ah)		;7dff   ; 0xD00A cuenta de cuadros
	rrca			;7e02
	add a,e			;7e03
	and 00fh		;7e04   ; 0 a 15
	ld de,07ce2h		;7e06
	add a,e			;7e09   ; DE + A
	ld e,a			;7e0a
	jr nc,vaiven2		;7e0b   ; vaiven2: Su sitio
	inc d			;7e0d
vaiven2:		; Su sitio
	ld a,(de)			;7e0e
	pop de			;7e0f
	ret			;7e10
pausa_b:		; Una pausa. Nadie la llama
	push bc			;7e11
	ld c,00ah		;7e12
pausa_b_7E14:
	ld b,000h		;7e14
pausa_b_7E16:
	ex (sp),hl			;7e16   ; lo que va pegado a la llamada
	ex (sp),hl			;7e17   ; lo que va pegado a la llamada
	djnz pausa_b_7E16		;7e18   ; pausa_b_7E16
	dec c			;7e1a
	jr nz,pausa_b_7E14		;7e1b   ; pausa_b_7E14
	pop bc			;7e1d
	ret			;7e1e

; ----------------------------------------------------------------------
; ===== CHARCOS =====
; ----------------------------------------------------------------------
charco:		; Busca en la ventana un tramo con un charco en medio, y mira si se pisa
	xor a			;7e1f
	ld (ix+058h),a		;7e20   ; +0x58 charco: dibujo
	ld (ix+059h),a		;7e23   ; +0x59 charco: se pisa
	ld l,(ix+030h)		;7e26   ; +0x30 filas a la vista (bajo)
	ld h,(ix+031h)		;7e29   ; +0x31 filas a la vista (alto)
	ld e,(ix+032h)		;7e2c   ; +0x32 X de las filas (bajo)
	ld a,016h		;7e2f
	add a,e			;7e31
	ld e,a			;7e32
	ld d,h			;7e33
	ld b,017h		;7e34
charco2:		; Fila a fila
	ld a,(hl)			;7e36
	sub 0afh		;7e37
	jr nc,charco3		;7e39   ; charco3: Lo hay
	inc hl			;7e3b
	dec de			;7e3c
	djnz charco2		;7e3d   ; charco2: Fila a fila
	ret			;7e3f
charco3:		; Lo hay: aceite o agua
	push af			;7e40
	add a,a			;7e41   ; x2
	add a,a			;7e42   ; x4
	add a,a			;7e43   ; x8
	add a,0f0h		;7e44
	ld (ix+058h),a		;7e46   ; +0x58 charco: dibujo
	ld a,(ix+011h)		;7e49   ; +0x11 X en la pista
	rrca			;7e4c   ; entre 8
	rrca			;7e4d
	rrca			;7e4e
	and 01fh		;7e4f   ; 0 a 31
	ld c,a			;7e51
	ld a,(de)			;7e52
	add a,007h		;7e53
	add a,006h		;7e55
	sub c			;7e57
	cp 00ch		;7e58
	jr nc,charco_no		;7e5a   ; charco_no: No se ve
	cp 003h		;7e5c
	jr c,charco_no		;7e5e   ; charco_no: No se ve
	cp 00ah		;7e60
	jr nc,charco4		;7e62   ; charco4: Su sitio
	cp 007h		;7e64
	jr c,charco4		;7e66   ; charco4: Su sitio
	ld (ix+059h),d		;7e68   ; +0x59 charco: se pisa
charco4:		; Su sitio
	add a,a			;7e6b   ; x2
	add a,a			;7e6c   ; x4
	add a,a			;7e6d   ; x8
	ld e,a			;7e6e
	ld a,(ix+011h)		;7e6f   ; +0x11 X en la pista
	and 004h		;7e72
	ld d,a			;7e74
	ld a,(0d027h)		;7e75   ; 0xD027 sprites: X base
	add a,e			;7e78
	sub d			;7e79
	ld (ix+057h),a		;7e7a   ; +0x57 charco: X
	ld a,(ix+02ah)		;7e7d   ; +0x2A posicion (bajo)
	and 007h		;7e80   ; 0 a 7
	ld c,a			;7e82
	ld a,017h		;7e83
	sub b			;7e85
	cp 00eh		;7e86
	jr c,charco5		;7e88   ; charco5: No se le toca
	cp 011h		;7e8a
	jr c,charco6		;7e8c   ; charco6: Su Y
charco5:		; No se le toca
	ex af,af'			;7e8e   ; guarda A
	xor a			;7e8f
	ld (ix+059h),a		;7e90   ; +0x59 charco: se pisa
	ex af,af'			;7e93   ; guarda A
charco6:		; Su Y
	add a,a			;7e94   ; x2
	add a,a			;7e95   ; x4
	add a,a			;7e96   ; x8
	add a,c			;7e97
	ld (ix+056h),a		;7e98   ; +0x56 charco: Y
	ld a,(ix+059h)		;7e9b   ; +0x59 charco: se pisa
	or a			;7e9e
	jr z,charco_fin		;7e9f   ; charco_fin: Vuelve
	pop af			;7ea1
	jr z,charco_aparta		;7ea2   ; charco_aparta: El coche se aparta solo
	ld a,(ix+008h)		;7ea4   ; +0x08 velocidad (BCD, alto)
	inc a			;7ea7
	cp 003h		;7ea8
	ret c			;7eaa
	ld (ix+03eh),a		;7eab   ; +0x3E cuadros que le quedan
	ld a,001h		;7eae
	ld (ix+008h),a		;7eb0   ; +0x08 velocidad (BCD, alto)
	ld (ix+03dh),a		;7eb3   ; +0x3D lo que hace solo: 0 nada, 1 se aparta, 2 a 13 boxes
	ld a,028h		;7eb6
	ld (ix+00dh),a		;7eb8   ; +0x0D angulo: 0x28, recto
	ret			;7ebb
charco_no:		; No se ve
	xor a			;7ebc
	ld (ix+058h),a		;7ebd   ; +0x58 charco: dibujo
charco_fin:		; Vuelve
	pop hl			;7ec0
	ret			;7ec1
charco_aparta:		; El coche se aparta solo
	ld a,(ix+00dh)		;7ec2   ; +0x0D angulo: 0x28, recto
	cp 028h		;7ec5   ; ¿recto?
	jr c,aparta_der		;7ec7   ; aparta_der: A la izquierda
	call coche_izq		;7ec9   ; coche_izq: A la izquierda
	ld a,004h		;7ecc
	jr aparta_pon		;7ece   ; aparta_pon: Tantos cuadros como diga la velocidad
aparta:		; Se aparta del volante. Nadie la llama
	call aparta2		;7ed0   ; aparta2: Mira que hace
	ld l,(ix+007h)		;7ed3   ; +0x07 velocidad (BCD, bajo)
	ld h,(ix+008h)		;7ed6   ; +0x08 velocidad (BCD, alto)
	ret			;7ed9
aparta2:		; Mira que hace
	ld a,(ix+03dh)		;7eda   ; +0x3D lo que hace solo: 0 nada, 1 se aparta, 2 a 13 boxes
	or a			;7edd
	ret nz			;7ede
	ld a,(ix+043h)		;7edf   ; +0x43 mando
	cp 004h		;7ee2
	jr z,aparta_der		;7ee4   ; aparta_der: A la izquierda
	cp 001h		;7ee6
	ret nz			;7ee8
	call coche_izq		;7ee9   ; coche_izq: A la izquierda
	ld a,004h		;7eec
	jr aparta_pon		;7eee   ; aparta_pon: Tantos cuadros como diga la velocidad
aparta_der:		; A la izquierda
	call coche_der		;7ef0   ; coche_der: Ruedas a la derecha
	ld a,001h		;7ef3
aparta_pon:		; Tantos cuadros como diga la velocidad
	ld (ix+043h),a		;7ef5   ; +0x43 mando
	ld a,(ix+008h)		;7ef8   ; +0x08 velocidad (BCD, alto)
	inc a			;7efb
	add a,a			;7efc   ; x2
	ld (ix+03eh),a		;7efd   ; +0x3E cuadros que le quedan
	ld a,001h		;7f00
	ld (ix+03dh),a		;7f02   ; +0x3D lo que hace solo: 0 nada, 1 se aparta, 2 a 13 boxes
	ld (ix+05ah),a		;7f05   ; +0x5A dibujo fijo
	ret			;7f08
sprite_suelto:		; Un sprite de los de la ficha
	ld a,(hl)			;7f09
	or a			;7f0a
	ret z			;7f0b   ; nada que hacer
	ld (iy+002h),a		;7f0c   ; +0x02 sprite: dibujo
	dec hl			;7f0f
	ld a,(hl)			;7f10
	ld (iy+001h),a		;7f11   ; +0x01 sprite: X
	dec hl			;7f14
	ld a,(hl)			;7f15
	ld (iy+000h),a		;7f16   ; +0x00 sprite: Y
	add iy,bc		;7f19
	ret			;7f1b
aparta_cuenta:		; 1: un cuadro menos apartandose
	ld a,(ix+05bh)		;7f1c   ; +0x5B ya ha tocado
	or a			;7f1f
	ret nz			;7f20
	ld a,(ix+03eh)		;7f21   ; +0x3E cuadros que le quedan
	or a			;7f24
	jr z,aparta_ya		;7f25   ; aparta_ya: Vuelve a mandar el jugador
	dec a			;7f27
	ld (ix+03eh),a		;7f28   ; +0x3E cuadros que le quedan
	ret nz			;7f2b
aparta_ya:		; Vuelve a mandar el jugador
	ld (ix+03dh),a		;7f2c   ; +0x3D lo que hace solo: 0 nada, 1 se aparta, 2 a 13 boxes
	ld (ix+05ah),a		;7f2f   ; +0x5A dibujo fijo
	ret			;7f32
sale_meta:		; Los que ya han acabado se van por arriba
	ld b,009h		;7f33
	ld hl,097a3h		;7f35   ; 0x97A3 J1: dibujo del sprite
	ld a,(0c84dh)		;7f38   ; 0xC84D J1: ha pasado la meta
	call sale_meta2		;7f3b   ; sale_meta2: Uno
	ld hl,097a7h		;7f3e   ; 0x97A7 J2: dibujo del sprite
	ld a,(0c94dh)		;7f41   ; 0xC94D J2: ha pasado la meta
	ld b,001h		;7f44
sale_meta2:		; Uno
	or a			;7f46
	ret z			;7f47   ; nada que hacer
	cp 04dh		;7f48
	ret nc			;7f4a
	ld c,a			;7f4b
	ld de,00002h		;7f4c
	ld a,(hl)			;7f4f
sale_meta3:		; Lo busca en la lista
	add hl,de			;7f50
	ex af,af'			;7f51   ; guarda A
	ld a,0d8h		;7f52
	cp (hl)			;7f54
	ret z			;7f55
	ex af,af'			;7f56   ; guarda A
	add hl,de			;7f57
	cp (hl)			;7f58
	jr z,sale_meta4		;7f59   ; sale_meta4: Sube
	djnz sale_meta3		;7f5b   ; sale_meta3: Lo busca en la lista
	ret			;7f5d
sale_meta4:		; Sube
	dec hl			;7f5e
	dec hl			;7f5f
	ld a,c			;7f60
	add a,a			;7f61   ; x2
	jr c,sale_meta5		;7f62   ; sale_meta5: Fuera
	add a,a			;7f64   ; x2
	jr c,sale_meta5		;7f65   ; sale_meta5: Fuera
	ld c,a			;7f67
	ld a,(hl)			;7f68
	sub c			;7f69
	jr nc,sale_meta6		;7f6a   ; sale_meta6: Lo guarda
sale_meta5:		; Fuera
	ld a,0c1h		;7f6c
sale_meta6:		; Lo guarda
	ld (hl),a			;7f6e
	ret			;7f6f

; ----------------------------------------------------------------------
; DATOS t_parrilla: Los rotulos de la parrilla, separados por ceros: 1 a 16,
;   "starting grid", "ROUND", "circuito", la raya y "PIT"
;   0x7f70..0x7fb8  (72 bytes)
DATA_t_parrilla:
	defb 031h,000h,032h,000h,033h,000h,034h,000h,035h,000h,036h,000h,037h,000h,038h,000h	; 7f70  1.2.3.4.5.6.7.8.
	defb 039h,000h,031h,030h,000h,031h,031h,000h,031h,032h,000h,031h,033h,000h,031h,034h	; 7f80  9.10.11.12.13.14
	defb 000h,031h,035h,000h,031h,036h,000h,0bdh,0c0h,0b0h,0c3h,0a8h,0ddh,0b8h,0deh,020h	; 7f90  .15.16.........
	defb 0b8h,0deh,0d8h,0afh,0c4h,0deh,000h,052h,04fh,055h,04eh,044h,020h,000h,09ah,0b0h	; 7fa0  .......ROUND ...
	defb 09dh,000h,0b0h,000h,050h,049h,054h,000h	; 7fb0  ....PIT.

; ----------------------------------------------------------------------
; DATOS hueco_7fb8: Ceros
;   0x7fb8..0x8000  (72 bytes)
DATA_hueco_7fb8:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7fb8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7fc8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7fd8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7fe8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 7ff8  ........
