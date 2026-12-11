; ==========================================================================
; Gorby no Pipeline Daisakusen - Compile (1991) - MSX2 - disquete de 720 KB - modulo d02
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; DATOS cabecera: Las 10 palabras para el motor (prog2:17DA): sonidos 0x84DA,
;   envolventes 0x81EC, vibratos 0x812A, duraciones 0 (las de prog2:1D8F),
;   instrumentos PSG 0x80DC y FM 0x8104, ordenes 0xAB y 0xAC 0 (no se usan),
;   instrumentos del chip FM 0x800C, su puesta en marcha 0 (la de prog2)
;   0x8000..0x8014  (20 bytes)

; ----------------------------------------------------------------------
; =====  Bloque 2 (sectores 64-95): LA MUSICA, en el formato del motor de Compile (prog2)  =====
; m01:4BD1 lo lee en 0x8000 y ahi se queda; m01:4A48 se lo da al motor (prog2:1802 con A = 3). El motor es el de Puyo Puyo
; byte a byte, y tools/partitura.py recorre cada sonido, canal y orden como el; lo que no recorre esta dicho aqui.
; ----------------------------------------------------------------------
DATA_cabecera:
	defb 0dah,084h,0ech,081h,02ah,081h,000h,000h,0dch,080h,004h,081h,000h,000h,000h,000h	; 8000  ....*...........
	defb 00ch,080h,000h,000h	; 8010

; ----------------------------------------------------------------------
; DATOS instrumentos_chip: Los instrumentos 1-25 del chip FM (8 bytes; la
;   tabla empieza en 0x800C, el 0 no se lee). No se lee ninguno: los sonidos
;   solo piden los 1-15 (tools/partitura.py) y con ellos el motor toma los de
;   prog2:1CA7 (MSX-AUDIO, prog2:0B83) o los de la ROM del MSX-MUSIC
;   (prog2:1656); esta tabla es para los de 0x10 en adelante
;   0x8014..0x80dc  (200 bytes)
DATA_instrumentos_chip:
	defb 061h,021h,014h,047h,0ffh,051h,024h,016h,003h,041h,05fh,047h,0f4h,0e4h,0d5h,032h	; 8014  a!.G.Q$..A_G...2
	defb 003h,011h,064h,005h,0d3h,0b2h,0e1h,0f6h,071h,071h,024h,005h,05ch,043h,018h,026h	; 8024  ..d.....qq$.\C.&
	defb 022h,021h,01dh,005h,099h,063h,004h,016h,031h,033h,008h,002h,07ah,052h,03fh,01ah	; 8034  "!...c..13..zR?.
	defb 061h,021h,01ch,007h,073h,072h,016h,007h,023h,021h,065h,047h,0fah,061h,008h,006h	; 8044  a!..sr..#!eG.a..
	defb 061h,061h,01ah,046h,065h,072h,010h,009h,061h,061h,04ch,007h,0e5h,094h,030h,016h	; 8054  aa.Fer..aaL...0.
	defb 013h,002h,048h,041h,0f0h,0e4h,0f0h,0c4h,0b9h,0d1h,026h,002h,0ffh,0f1h,030h,0e1h	; 8064  ..HA......&...0.
	defb 051h,050h,04ah,005h,0f7h,0f5h,001h,033h,011h,011h,017h,004h,0c2h,0c1h,0f0h,051h	; 8074  QPJ....3.......Q
	defb 061h,045h,014h,002h,0e3h,0ddh,05ch,013h,030h,030h,00bh,017h,0f0h,0e0h,002h,0ffh	; 8084  aE....\.00......
	defb 000h,000h,005h,002h,0f0h,0e0h,002h,0ffh,020h,00fh,000h,005h,0f7h,0f0h,080h,0ffh	; 8094  ........ .......
	defb 0a1h,000h,000h,005h,0ffh,0f0h,000h,0f1h,0a0h,028h,002h,005h,0ffh,0ffh,000h,00fh	; 80a4  .........(......
	defb 0a0h,023h,000h,007h,0f8h,0f0h,040h,004h,000h,000h,005h,002h,0f0h,0e0h,002h,0ffh	; 80b4  .#....@.........
	defb 061h,02bh,000h,007h,083h,0f2h,030h,007h,020h,021h,01dh,007h,0f0h,0f0h,000h,00fh	; 80c4  a+....0. !......
	defb 020h,020h,03fh,000h,0f0h,0f0h,000h,00fh	; 80d4    ?.....

; ----------------------------------------------------------------------
; DATOS notas_psg: Las notas con instrumento 0xC0-0xC4 de los canales PSG
;   (prog2:122B, 8 bytes): ningun canal las pide
;   0x80dc..0x8104  (40 bytes)
DATA_notas_psg:
	defb 000h,002h,000h,044h,019h,000h,000h,000h,000h,00eh,000h,04fh,000h,000h,000h,000h	; 80dc  ...D.......O....
	defb 000h,00eh,000h,044h,000h,000h,000h,000h,000h,00eh,000h,04fh,000h,000h,000h,000h	; 80ec  ...D.......O....
	defb 000h,00eh,000h,044h,000h,000h,000h,000h	; 80fc  ...D....

; ----------------------------------------------------------------------
; DATOS notas_fm: Las 0xC0-0xC4 de los canales FM: ningun canal las pide
;   0x8104..0x812c  (40 bytes)
DATA_notas_fm:
	defb 005h,000h,000h,041h,019h,000h,000h,000h,005h,000h,000h,040h,019h,000h,000h,000h	; 8104  ...A.......@....
	defb 005h,000h,000h,042h,019h,000h,000h,000h,005h,000h,000h,043h,019h,000h,000h,000h	; 8114  ...B.......C....
	defb 005h,000h,000h,044h,019h,000h,000h,000h	; 8124  ...D....

; ----------------------------------------------------------------------
; DATOS vibrato_puntero_1: El puntero del vibrato 1
;   0x812c..0x812e  (2 bytes)
DATA_vibrato_puntero_1:
	defb 03eh,081h	; 812c

; ----------------------------------------------------------------------
; DATOS vibrato_puntero_2: El puntero del vibrato 2
;   0x812e..0x8130  (2 bytes)
DATA_vibrato_puntero_2:
	defb 047h,081h	; 812e

; ----------------------------------------------------------------------
; DATOS vibrato_puntero_3: El puntero del vibrato 3
;   0x8130..0x8132  (2 bytes)
DATA_vibrato_puntero_3:
	defb 074h,081h	; 8130

; ----------------------------------------------------------------------
; DATOS vibrato_puntero_4: El puntero del vibrato 4: ningun sonido lo pide
;   0x8132..0x8134  (2 bytes)
DATA_vibrato_puntero_4:
	defb 081h,081h	; 8132

; ----------------------------------------------------------------------
; DATOS vibrato_puntero_5: El puntero del vibrato 5
;   0x8134..0x8136  (2 bytes)
DATA_vibrato_puntero_5:
	defb 08dh,081h	; 8134

; ----------------------------------------------------------------------
; DATOS vibrato_puntero_6: El puntero del vibrato 6: ningun sonido lo pide
;   0x8136..0x8138  (2 bytes)
DATA_vibrato_puntero_6:
	defb 091h,081h	; 8136

; ----------------------------------------------------------------------
; DATOS vibrato_puntero_7: El puntero del vibrato 7
;   0x8138..0x813a  (2 bytes)
DATA_vibrato_puntero_7:
	defb 0a2h,081h	; 8138

; ----------------------------------------------------------------------
; DATOS vibrato_puntero_8: El puntero del vibrato 8: ningun sonido lo pide
;   0x813a..0x813c  (2 bytes)
DATA_vibrato_puntero_8:
	defb 0c2h,081h	; 813a

; ----------------------------------------------------------------------
; DATOS vibrato_puntero_9: El puntero del vibrato 9
;   0x813c..0x813e  (2 bytes)
DATA_vibrato_puntero_9:
	defb 0d0h,081h	; 813c

; ----------------------------------------------------------------------
; DATOS vibrato_1: El vibrato 1: desplazamientos por cuadro y la orden final
;   0x813e..0x8147  (9 bytes)
DATA_vibrato_1:
	defb 002h,001h,000h,0ffh,0feh,0ffh,000h,001h,082h	; 813e  .........

; ----------------------------------------------------------------------
; DATOS vibrato_2: El vibrato 2: desplazamientos por cuadro y la orden final
;   0x8147..0x8174  (45 bytes)
DATA_vibrato_2:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8147  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,002h,000h,000h,0ffh	; 8157  ................
	defb 0feh,000h,000h,000h,003h,003h,000h,000h,0fdh,0fdh,000h,081h,00ah	; 8167  .............

; ----------------------------------------------------------------------
; DATOS vibrato_3: El vibrato 3: desplazamientos por cuadro y la orden final
;   0x8174..0x8181  (13 bytes)
DATA_vibrato_3:
	defb 000h,000h,000h,001h,000h,000h,000h,000h,000h,0ffh,000h,000h,082h	; 8174  .............

; ----------------------------------------------------------------------
; DATOS vibrato_4: El vibrato 4: ningun sonido lo pide
;   0x8181..0x818d  (12 bytes)
DATA_vibrato_4:
	defb 000h,003h,001h,000h,0ffh,0fdh,0fdh,0ffh,000h,001h,003h,081h	; 8181  ............

; ----------------------------------------------------------------------
; DATOS vibrato_5: El vibrato 5: desplazamientos por cuadro y la orden final
;   0x818d..0x81a2  (21 bytes)
DATA_vibrato_5:
	defb 007h,0fch,0feh,0ffh,032h,000h,000h,0ceh,000h,000h,032h,000h,000h,0ceh,000h,000h	; 818d  ....2.....2.....
	defb 032h,000h,000h,0ceh,082h	; 819d

; ----------------------------------------------------------------------
; DATOS vibrato_7: El vibrato 7: desplazamientos por cuadro y la orden final
;   0x81a2..0x81c2  (32 bytes)
DATA_vibrato_7:
	defb 006h,0feh,0feh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,002h	; 81a2  ................
	defb 000h,000h,0ffh,0feh,000h,000h,000h,003h,003h,000h,000h,0fdh,0fdh,000h,081h,00ah	; 81b2  ................

; ----------------------------------------------------------------------
; DATOS vibrato_8: El vibrato 8: ningun sonido lo pide
;   0x81c2..0x81d0  (14 bytes)
DATA_vibrato_8:
	defb 001h,000h,000h,000h,0ffh,000h,000h,000h,001h,000h,000h,000h,0ffh,082h	; 81c2  ..............

; ----------------------------------------------------------------------
; DATOS vibrato_9: El vibrato 9: desplazamientos por cuadro y la orden final
;   0x81d0..0x81ee  (30 bytes)
DATA_vibrato_9:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 81d0  ................
	defb 000h,000h,000h,000h,003h,002h,000h,0feh,0fdh,0feh,000h,002h,081h,008h	; 81e0  ..............

; ----------------------------------------------------------------------
; DATOS envolvente_puntero_1: El puntero de la envolvente 1: ningun sonido la
;   pide
;   0x81ee..0x81f0  (2 bytes)
DATA_envolvente_puntero_1:
	defb 01eh,082h	; 81ee

; ----------------------------------------------------------------------
; DATOS envolvente_puntero_2: El puntero de la envolvente 2
;   0x81f0..0x81f2  (2 bytes)
DATA_envolvente_puntero_2:
	defb 04ch,082h	; 81f0

; ----------------------------------------------------------------------
; DATOS envolvente_puntero_3: El puntero de la envolvente 3: ningun sonido la
;   pide
;   0x81f2..0x81f4  (2 bytes)
DATA_envolvente_puntero_3:
	defb 057h,082h	; 81f2

; ----------------------------------------------------------------------
; DATOS envolvente_puntero_4: El puntero de la envolvente 4
;   0x81f4..0x81f6  (2 bytes)
DATA_envolvente_puntero_4:
	defb 060h,082h	; 81f4

; ----------------------------------------------------------------------
; DATOS envolvente_puntero_5_7: Los punteros de las envolventes 5-7: ningun
;   sonido las pide
;   0x81f6..0x81fc  (6 bytes)
DATA_envolvente_puntero_5_7:
	defb 088h,082h,097h,082h,09ah,082h	; 81f6

; ----------------------------------------------------------------------
; DATOS envolvente_puntero_8: El puntero de la envolvente 8
;   0x81fc..0x81fe  (2 bytes)
DATA_envolvente_puntero_8:
	defb 0c5h,082h	; 81fc

; ----------------------------------------------------------------------
; DATOS envolvente_puntero_9: El puntero de la envolvente 9
;   0x81fe..0x8200  (2 bytes)
DATA_envolvente_puntero_9:
	defb 0d3h,082h	; 81fe

; ----------------------------------------------------------------------
; DATOS envolvente_puntero_10: El puntero de la envolvente 10
;   0x8200..0x8202  (2 bytes)
DATA_envolvente_puntero_10:
	defb 00dh,083h	; 8200

; ----------------------------------------------------------------------
; DATOS envolvente_puntero_11: El puntero de la envolvente 11: ningun sonido
;   la pide
;   0x8202..0x8204  (2 bytes)
DATA_envolvente_puntero_11:
	defb 0d2h,082h	; 8202

; ----------------------------------------------------------------------
; DATOS envolvente_puntero_12: El puntero de la envolvente 12
;   0x8204..0x8206  (2 bytes)
DATA_envolvente_puntero_12:
	defb 01ah,083h	; 8204

; ----------------------------------------------------------------------
; DATOS envolvente_puntero_13: El puntero de la envolvente 13
;   0x8206..0x8208  (2 bytes)
DATA_envolvente_puntero_13:
	defb 01eh,083h	; 8206

; ----------------------------------------------------------------------
; DATOS envolvente_puntero_14_20: Los punteros de las envolventes 14-20:
;   ningun sonido las pide
;   0x8208..0x8216  (14 bytes)
DATA_envolvente_puntero_14_20:
	defb 048h,083h,04eh,083h,0a8h,083h,0ceh,083h,0d2h,083h,0d6h,083h,0dah,083h	; 8208  H.N...........

; ----------------------------------------------------------------------
; DATOS envolvente_puntero_21: El puntero de la envolvente 21
;   0x8216..0x8218  (2 bytes)
DATA_envolvente_puntero_21:
	defb 0deh,083h	; 8216

; ----------------------------------------------------------------------
; DATOS envolvente_puntero_22: El puntero de la envolvente 22
;   0x8218..0x821a  (2 bytes)
DATA_envolvente_puntero_22:
	defb 0e5h,083h	; 8218

; ----------------------------------------------------------------------
; DATOS envolvente_puntero_23: El puntero de la envolvente 23
;   0x821a..0x821c  (2 bytes)
DATA_envolvente_puntero_23:
	defb 06eh,084h	; 821a

; ----------------------------------------------------------------------
; DATOS envolvente_puntero_24: El puntero de la envolvente 24
;   0x821c..0x821e  (2 bytes)
DATA_envolvente_puntero_24:
	defb 0a1h,084h	; 821c

; ----------------------------------------------------------------------
; DATOS envolvente_1: La envolvente 1: ningun sonido la pide
;   0x821e..0x824c  (46 bytes)
DATA_envolvente_1:
	defb 000h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 821e  ................
	defb 00fh,00fh,00fh,00fh,00eh,00dh,00bh,00bh,00ah,00ah,009h,009h,009h,008h,008h,008h	; 822e  ................
	defb 008h,007h,007h,007h,007h,006h,006h,006h,006h,005h,004h,003h,000h,080h	; 823e  ..............

; ----------------------------------------------------------------------
; DATOS envolvente_2: La envolvente 2: volumenes por cuadro y la orden final
;   0x824c..0x8257  (11 bytes)
DATA_envolvente_2:
	defb 00fh,00dh,00bh,00ah,009h,008h,007h,006h,004h,000h,080h	; 824c  ...........

; ----------------------------------------------------------------------
; DATOS envolvente_3: La envolvente 3: ningun sonido la pide
;   0x8257..0x8260  (9 bytes)
DATA_envolvente_3:
	defb 00fh,00bh,009h,008h,007h,006h,004h,000h,080h	; 8257  .........

; ----------------------------------------------------------------------
; DATOS envolvente_4: La envolvente 4: volumenes por cuadro y la orden final
;   0x8260..0x8288  (40 bytes)
DATA_envolvente_4:
	defb 00fh,00fh,00eh,00dh,00ch,00bh,00ah,00ah,00ah,009h,009h,009h,009h,009h,009h,009h	; 8260  ................
	defb 009h,008h,008h,008h,007h,007h,007h,006h,006h,006h,006h,005h,005h,005h,004h,004h	; 8270  ................
	defb 004h,003h,003h,003h,002h,002h,000h,080h	; 8280  ........

; ----------------------------------------------------------------------
; DATOS envolventes_5_7: Las envolventes 5, 6 (0x8297) y 7 (0x829A): ningun
;   sonido las pide
;   0x8288..0x82c5  (61 bytes)
DATA_envolventes_5_7:
	defb 00bh,00dh,00fh,00fh,00eh,00dh,00ch,00bh,00ah,00ah,009h,009h,008h,007h,080h,000h	; 8288  ................
	defb 00fh,080h,008h,00ch,00eh,00fh,083h,00eh,00eh,00dh,00dh,00ch,00ch,00bh,00bh,00bh	; 8298  ................
	defb 00ah,00ah,00ah,00ah,00ah,009h,009h,009h,009h,009h,008h,008h,008h,008h,008h,007h	; 82a8  ................
	defb 007h,007h,006h,006h,005h,005h,004h,004h,003h,002h,001h,000h,080h	; 82b8  .............

; ----------------------------------------------------------------------
; DATOS envolvente_8: La envolvente 8: volumenes por cuadro y la orden final
;   0x82c5..0x82d2  (13 bytes)
DATA_envolvente_8:
	defb 008h,00bh,00dh,00eh,00fh,00fh,00fh,00eh,00dh,00ch,00bh,00ah,080h	; 82c5  .............

; ----------------------------------------------------------------------
; DATOS envolvente_11: La envolvente 11: su primer byte; sigue con los de la
;   9. Ningun sonido la pide
;   0x82d2..0x82d3  (1 bytes)
DATA_envolvente_11:
	defb 000h	; 82d2

; ----------------------------------------------------------------------
; DATOS envolvente_9: La envolvente 9: volumenes por cuadro y la orden final
;   0x82d3..0x830d  (58 bytes)
DATA_envolvente_9:
	defb 00fh,00fh,00eh,00dh,00ch,00bh,00ah,00ah,009h,009h,009h,009h,009h,009h,009h,009h	; 82d3  ................
	defb 009h,009h,009h,009h,009h,009h,009h,008h,008h,008h,008h,007h,007h,007h,007h,006h	; 82e3  ................
	defb 006h,006h,006h,006h,005h,005h,005h,005h,005h,004h,004h,004h,004h,003h,003h,003h	; 82f3  ................
	defb 003h,003h,003h,002h,002h,002h,002h,002h,001h,080h	; 8303  ..........

; ----------------------------------------------------------------------
; DATOS envolvente_10: La envolvente 10: volumenes por cuadro y la orden final
;   0x830d..0x831a  (13 bytes)
DATA_envolvente_10:
	defb 008h,00ah,00ch,00eh,00fh,00fh,00eh,00dh,00ch,00bh,00bh,00ah,080h	; 830d  .............

; ----------------------------------------------------------------------
; DATOS envolvente_12: La envolvente 12: volumenes por cuadro y la orden final
;   0x831a..0x831e  (4 bytes)
DATA_envolvente_12:
	defb 00fh,00fh,00ch,080h	; 831a

; ----------------------------------------------------------------------
; DATOS envolvente_13: La envolvente 13: volumenes por cuadro y la orden final
;   0x831e..0x8348  (42 bytes)
DATA_envolvente_13:
	defb 00fh,00fh,00fh,00eh,00eh,00dh,00dh,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch	; 831e  ................
	defb 083h,00bh,00bh,00bh,00bh,00ah,00ah,009h,009h,009h,008h,008h,008h,007h,007h,007h	; 832e  ................
	defb 006h,006h,006h,005h,004h,003h,002h,001h,000h,080h	; 833e  ..........

; ----------------------------------------------------------------------
; DATOS envolventes_14_20: Las envolventes 14 a 20: ningun sonido las pide
;   0x8348..0x83de  (150 bytes)
DATA_envolventes_14_20:
	defb 007h,007h,005h,004h,000h,080h,00fh,00fh,00dh,00ch,00ah,008h,00dh,00eh,008h,008h	; 8348  ................
	defb 00ah,006h,00eh,00fh,00bh,00fh,00eh,00ch,00fh,008h,009h,00ah,00ah,00ah,00bh,00eh	; 8358  ................
	defb 00fh,00ch,00bh,00ah,009h,008h,00fh,00eh,00eh,00eh,00dh,00ch,00bh,008h,006h,009h	; 8368  ................
	defb 007h,009h,007h,009h,009h,007h,007h,007h,009h,009h,009h,009h,007h,007h,00fh,00ah	; 8378  ................
	defb 00eh,00bh,008h,009h,008h,009h,008h,00ah,00dh,00bh,00ah,00eh,006h,006h,008h,009h	; 8388  ................
	defb 008h,00ah,00ah,00fh,00fh,00eh,00eh,00fh,00bh,00ah,00ah,008h,009h,003h,000h,080h	; 8398  ................
	defb 00fh,00eh,00ch,00ah,008h,006h,005h,00eh,00ch,00ah,008h,00ah,006h,005h,00fh,00eh	; 83a8  ................
	defb 00ch,00fh,00eh,00dh,00ch,00bh,008h,006h,009h,007h,009h,007h,00fh,00ah,00eh,008h	; 83b8  ................
	defb 006h,009h,00fh,00ah,000h,080h,00fh,00fh,000h,080h,00dh,00dh,006h,080h,00fh,00ch	; 83c8  ................
	defb 00ah,080h,00fh,00fh,000h,080h	; 83d8

; ----------------------------------------------------------------------
; DATOS envolvente_21: La envolvente 21: volumenes por cuadro y la orden final
;   0x83de..0x83e5  (7 bytes)
DATA_envolvente_21:
	defb 00fh,00fh,00fh,00fh,000h,000h,080h	; 83de

; ----------------------------------------------------------------------
; DATOS envolvente_22: La envolvente 22: volumenes por cuadro y la orden final
;   0x83e5..0x846e  (137 bytes)
DATA_envolvente_22:
	defb 00fh,00fh,00eh,00eh,00eh,00eh,00dh,00dh,00dh,00dh,00ch,00ch,00ch,00ch,00ah,00ah	; 83e5  ................
	defb 00ah,00ah,008h,008h,008h,008h,00dh,00dh,00dh,00ch,00ch,00ch,00bh,00bh,00bh,00bh	; 83f5  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,007h,007h,007h,007h,007h,005h,005h,005h,009h,009h	; 8405  ................
	defb 009h,009h,008h,008h,008h,008h,008h,007h,007h,007h,007h,007h,005h,005h,005h,005h	; 8415  ................
	defb 005h,004h,004h,004h,004h,004h,007h,007h,007h,007h,006h,006h,006h,006h,006h,006h	; 8425  ................
	defb 005h,005h,005h,005h,004h,004h,004h,004h,003h,003h,003h,003h,003h,002h,002h,002h	; 8435  ................
	defb 002h,002h,001h,001h,001h,001h,004h,004h,004h,004h,003h,003h,003h,003h,003h,002h	; 8445  ................
	defb 002h,002h,002h,002h,001h,001h,001h,001h,001h,003h,003h,003h,003h,003h,002h,002h	; 8455  ................
	defb 002h,001h,001h,001h,001h,001h,001h,001h,080h	; 8465  .........

; ----------------------------------------------------------------------
; DATOS envolvente_23: La envolvente 23: volumenes por cuadro y la orden final
;   0x846e..0x84a1  (51 bytes)
DATA_envolvente_23:
	defb 00fh,00fh,00ch,00ch,00ch,00ch,00ch,00ch,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00ah	; 846e  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,009h,009h,009h,009h,009h,009h,009h,008h,008h,008h	; 847e  ................
	defb 008h,008h,008h,008h,007h,007h,007h,007h,007h,007h,007h,007h,006h,006h,006h,006h	; 848e  ................
	defb 006h,005h,080h	; 849e

; ----------------------------------------------------------------------
; DATOS envolvente_24: La envolvente 24: volumenes por cuadro y la orden final
;   0x84a1..0x84da  (57 bytes)
DATA_envolvente_24:
	defb 009h,00fh,00fh,006h,006h,006h,006h,006h,006h,005h,005h,005h,005h,005h,005h,005h	; 84a1  ................
	defb 004h,004h,004h,004h,004h,004h,004h,003h,003h,003h,003h,003h,003h,003h,002h,002h	; 84b1  ................
	defb 002h,002h,002h,002h,002h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 84c1  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,080h	; 84d1  .........

; ----------------------------------------------------------------------
; DATOS tabla_sonidos: Los punteros de los 24 sonidos (0x00-0x17); el 0x0F
;   apunta al mismo que el 0x0E
;   0x84da..0x850a  (48 bytes)
DATA_tabla_sonidos:
	defb 00ah,085h,021h,085h,057h,088h,051h,08ah,038h,08dh,034h,090h,032h,093h,086h,097h	; 84da  ..!.W.Q.8.4.2...
	defb 00ch,099h,075h,09ah,0feh,09ch,0e9h,09eh,0cch,09fh,01ah,0a1h,0e6h,0a1h,0e6h,0a1h	; 84ea  ..u.............
	defb 064h,0a2h,075h,0a2h,085h,0a2h,09ch,0a2h,0aeh,0a2h,0c4h,0a2h,0e5h,0a2h,0fdh,0a2h	; 84fa  d.u.............

; ----------------------------------------------------------------------
; DATOS sonido_00: Sonido 0x00, el silencio (el motor lo toca al callar,
;   prog2:0A31): cabecera y canales
;   0x850a..0x8521  (23 bytes)
DATA_sonido_00:
	defb 001h,00dh,001h,00dh,000h,000h,000h,000h,000h,015h,085h,0a6h,0a3h,00ch,094h,0c3h	; 850a  ................
	defb 038h,0e3h,030h,038h,030h,0e4h,082h	; 851a

; ----------------------------------------------------------------------
; DATOS sonido_01: Sonido 0x01, la musica del titulo (m01:40B5): cabecera y
;   canales
;   0x8521..0x8857  (822 bytes)
DATA_sonido_01:
	defb 086h,06ch,085h,000h,001h,00eh,000h,009h,006h,06ah,000h,08fh,085h,001h,000h,001h	; 8521  .l.......j......
	defb 001h,00eh,000h,009h,006h,06ah,001h,08bh,085h,001h,000h,002h,001h,00eh,000h,001h	; 8531  .....j..........
	defb 006h,06ah,002h,077h,086h,00ch,000h,003h,001h,00ch,000h,001h,006h,06ah,003h,074h	; 8541  .j.w.........j.t
	defb 086h,00ch,000h,004h,001h,00dh,009h,000h,006h,06ah,004h,082h,087h,00eh,000h,005h	; 8551  .........j......
	defb 001h,00ch,004h,000h,006h,06ah,005h,082h,087h,00dh,000h,003h,000h,001h,00ch,002h	; 8561  .....j..........
	defb 002h,006h,06ah,000h,08fh,085h,001h,001h,00bh,002h,007h,006h,06ah,001h,077h,086h	; 8571  ..j.........j.w.
	defb 002h,001h,00ch,015h,000h,006h,06ah,002h,082h,087h,000h,0e1h,097h,004h,029h,0e3h	; 8581  ......j.......).
	defb 02dh,02dh,024h,029h,02dh,02dh,024h,029h,02dh,02dh,024h,029h,02dh,02dh,024h,0a5h	; 8591  --$)--$)--$)--$.
	defb 088h,00ah,029h,0e5h,02dh,0eah,02eh,0e1h,030h,0e7h,030h,0e5h,030h,0eah,031h,0e1h	; 85a1  ..).-...0.0.0.1.
	defb 02eh,0e7h,030h,0e3h,02eh,02dh,02eh,030h,031h,030h,031h,033h,0e5h,031h,0e2h,030h	; 85b1  ..0..-.01013.1.0
	defb 02eh,030h,0e7h,030h,0e5h,035h,0eah,034h,0e1h,035h,0e7h,030h,0e5h,031h,0eah,030h	; 85c1  .0.0.5.4.5.0.1.0
	defb 0e1h,031h,0e7h,030h,0e3h,02eh,02dh,02bh,029h,0e7h,035h,0e5h,034h,0eah,037h,0e1h	; 85d1  .1.0..-+).5.4.7.
	defb 035h,0e7h,0a5h,083h,007h,024h,0e5h,028h,0eah,029h,0e1h,02bh,0e7h,02eh,0e5h,02ch	; 85e1  5....$.(.).+...,
	defb 0e2h,02bh,029h,02bh,0e7h,024h,0e5h,028h,0eah,029h,0e1h,02bh,0e3h,02ch,02bh,02ch	; 85f1  .+)+.$.(.).+.,+,
	defb 02eh,0e5h,02ch,0e2h,02bh,029h,02bh,0e7h,0a5h,083h,002h,029h,0e5h,02dh,0eah,02eh	; 8601  ..,.+)+....).-..
	defb 0e1h,030h,0e7h,030h,0e5h,030h,0eah,031h,0e1h,02eh,0e7h,02dh,0e3h,02bh,029h,02bh	; 8611  .0.0.0.1...-.+)+
	defb 02dh,030h,032h,035h,037h,0ebh,039h,0e3h,037h,0eah,039h,0e1h,037h,0e2h,035h,034h	; 8621  -0257.9.7.9.7.54
	defb 035h,0e5h,02dh,0eah,02eh,0e1h,030h,0e7h,030h,0e5h,030h,0eah,031h,0e1h,02eh,0e7h	; 8631  5.-...0.0.0.1...
	defb 030h,0e3h,02eh,02dh,02eh,030h,031h,030h,031h,033h,0e5h,031h,0e2h,030h,02eh,030h	; 8641  0..-.01013.1.0.0
	defb 0e7h,030h,0e5h,035h,0eah,034h,0e1h,035h,0e7h,030h,0e5h,031h,0eah,030h,0e1h,031h	; 8651  .0.5.4.5.0.1.0.1
	defb 0e7h,030h,0e3h,02eh,02dh,02bh,029h,0e7h,035h,0e5h,034h,0eah,037h,0e1h,035h,0e7h	; 8661  .0..-+).5.4.7.5.
	defb 080h,0a3h,085h,000h,0deh,005h,000h,0e3h,037h,037h,000h,000h,037h,037h,000h,000h	; 8671  ........77..77..
	defb 037h,037h,000h,000h,037h,037h,000h,0a5h,083h,000h,021h,0e3h,024h,029h,024h,021h	; 8681  77..77....!.$)$!
	defb 024h,029h,024h,021h,024h,029h,024h,022h,025h,029h,025h,021h,024h,029h,024h,021h	; 8691  $)$!$)$"%)%!$)$!
	defb 024h,029h,024h,01bh,01eh,021h,01eh,021h,024h,029h,024h,021h,024h,029h,024h,021h	; 86a1  $)$..!.!$)$!$)$!
	defb 024h,029h,024h,021h,024h,029h,024h,022h,025h,029h,025h,021h,024h,029h,024h,021h	; 86b1  $)$!$)$"%)%!$)$!
	defb 024h,029h,024h,021h,024h,028h,024h,021h,024h,029h,024h,0a5h,083h,007h,0a5h,088h	; 86c1  $)$!$($!$)$.....
	defb 00ah,01fh,0e5h,024h,0eah,025h,0e1h,028h,0e3h,0a5h,088h,002h,0a5h,083h,000h,037h	; 86d1  ...$.%.(.......7
	defb 037h,037h,0a5h,088h,00ah,029h,0e5h,027h,0e2h,028h,025h,028h,0e3h,0a5h,088h,002h	; 86e1  77...).'.(%(....
	defb 0a5h,083h,000h,037h,037h,037h,0a5h,088h,00ah,01fh,0e5h,024h,0eah,025h,0e1h,028h	; 86f1  ...777.....$.%.(
	defb 0e3h,0a5h,088h,002h,0a5h,083h,000h,037h,037h,037h,0a5h,088h,00ah,029h,0e5h,027h	; 8701  .......777...).'
	defb 0e2h,028h,025h,028h,0e3h,0a5h,088h,002h,0a5h,083h,000h,037h,037h,037h,021h,024h	; 8711  .(%(.......777!$
	defb 029h,024h,021h,024h,029h,024h,021h,024h,029h,024h,022h,025h,029h,025h,021h,024h	; 8721  )$!$)$!$)$"%)%!$
	defb 029h,024h,021h,024h,029h,024h,023h,028h,02bh,028h,024h,028h,02bh,028h,021h,024h	; 8731  )$!$)$#(+($(+(!$
	defb 029h,024h,021h,024h,029h,024h,021h,024h,029h,024h,022h,025h,029h,025h,021h,024h	; 8741  )$!$)$!$)$"%)%!$
	defb 029h,024h,021h,024h,029h,024h,01bh,01eh,021h,01eh,021h,024h,029h,024h,021h,024h	; 8751  )$!$)$..!.!$)$!$
	defb 029h,024h,021h,024h,029h,024h,021h,024h,029h,024h,022h,025h,029h,025h,021h,024h	; 8761  )$!$)$!$)$"%)%!$
	defb 029h,024h,021h,024h,029h,024h,021h,024h,028h,024h,021h,024h,029h,024h,080h,08bh	; 8771  )$!$)$!$($!$)$..
	defb 086h,01dh,0e3h,021h,024h,021h,01dh,021h,024h,021h,01dh,021h,024h,021h,01dh,021h	; 8781  ...!$!.!$!.!$!.!
	defb 024h,021h,01dh,0e3h,029h,01dh,029h,01dh,029h,01dh,029h,01dh,029h,01dh,029h,016h	; 8791  $!..).).).).).).
	defb 022h,016h,022h,01dh,029h,01dh,029h,01dh,029h,01dh,029h,01bh,027h,01bh,027h,01dh	; 87a1  ".".).).).).'.'.
	defb 029h,01dh,029h,01dh,029h,01dh,029h,01dh,029h,01dh,029h,01dh,029h,01dh,029h,016h	; 87b1  ).).).).).).).).
	defb 022h,016h,022h,01dh,029h,01dh,029h,01dh,029h,01dh,029h,01dh,029h,018h,024h,01dh	; 87c1  ".".).).).).).$.
	defb 029h,01dh,029h,018h,024h,018h,024h,018h,024h,018h,024h,013h,01fh,013h,01fh,018h	; 87d1  ).).$.$.$.$.....
	defb 024h,018h,024h,018h,024h,018h,024h,018h,024h,018h,024h,013h,01fh,013h,01fh,018h	; 87e1  $.$.$.$.$.$.....
	defb 024h,018h,024h,01dh,029h,01dh,029h,01dh,029h,01dh,029h,01dh,029h,01dh,029h,016h	; 87f1  $.$.).).).).).).
	defb 022h,016h,022h,01dh,029h,01dh,029h,01dh,029h,01dh,029h,013h,01fh,013h,01fh,013h	; 8801  ".".).).).).....
	defb 01fh,018h,024h,01dh,029h,01dh,029h,01dh,029h,01dh,029h,01dh,029h,01dh,029h,016h	; 8811  ..$.).).).).).).
	defb 022h,016h,022h,01dh,029h,01dh,029h,01dh,029h,01dh,029h,01bh,027h,01bh,027h,01dh	; 8821  ".".).).).).'.'.
	defb 029h,01dh,029h,01dh,029h,01dh,029h,01dh,029h,01dh,029h,01dh,029h,01dh,029h,016h	; 8831  ).).).).).).).).
	defb 022h,016h,022h,01dh,029h,01dh,029h,01dh,029h,01dh,029h,01dh,029h,018h,024h,01dh	; 8841  ".".).).).).).$.
	defb 029h,01dh,029h,080h,093h,087h	; 8851

; ----------------------------------------------------------------------
; DATOS sonido_02: Sonido 0x02, la musica de la fase 1 (m01:41AE): cabecera y
;   canales
;   0x8857..0x8a51  (506 bytes)
DATA_sonido_02:
	defb 086h,0a2h,088h,000h,001h,00eh,000h,001h,006h,066h,000h,0c5h,088h,004h,000h,001h	; 8857  .........f......
	defb 001h,00eh,000h,009h,006h,066h,001h,0c5h,088h,001h,000h,002h,001h,00eh,000h,009h	; 8867  .....f..........
	defb 006h,066h,002h,0c1h,088h,001h,000h,003h,001h,00ch,000h,001h,006h,066h,003h,04ah	; 8877  .f...........f.J
	defb 089h,005h,000h,004h,001h,00ch,000h,000h,012h,066h,004h,04ah,089h,004h,000h,005h	; 8887  .........f.J....
	defb 001h,00eh,009h,000h,0fah,066h,005h,0c5h,089h,00eh,000h,003h,000h,001h,00ch,00dh	; 8897  .....f..........
	defb 000h,003h,066h,000h,0c5h,088h,001h,001h,00bh,00dh,003h,003h,066h,001h,04ah,089h	; 88a7  ..f.........f.J.
	defb 002h,001h,00ch,015h,000h,003h,066h,002h,0c5h,089h,000h,0e1h,097h,003h,037h,0e7h	; 88b7  ......f.......7.
	defb 030h,0e3h,032h,033h,035h,037h,0ebh,033h,0e3h,037h,0ebh,033h,0e3h,037h,0ebh,030h	; 88c7  0.2357.3.7.3.7.0
	defb 0e3h,033h,030h,02ch,033h,030h,0ech,035h,0e3h,033h,032h,037h,0e7h,030h,0e3h,032h	; 88d7  .30,30.5.327.0.2
	defb 033h,035h,037h,0ebh,033h,0e3h,037h,0ebh,033h,0e3h,037h,0ebh,030h,0e3h,033h,030h	; 88e7  357.3.7.3.7.0.30
	defb 02ch,033h,030h,0edh,030h,0e5h,032h,033h,035h,037h,0e3h,038h,03ah,0ebh,038h,0e3h	; 88f7  ,30.0.2357.8:.8.
	defb 037h,0e5h,038h,0e3h,03ah,03ch,0ebh,03ah,0e3h,038h,0e5h,03ah,0e3h,03ch,03eh,0ebh	; 8907  7.8.:<.:.8.:.<>.
	defb 03ch,0e3h,037h,033h,032h,030h,032h,0e5h,033h,035h,037h,0e3h,038h,03ah,0ebh,038h	; 8917  <.73202.357.8:.8
	defb 0e3h,037h,0e5h,038h,0e3h,03ah,03ch,0ebh,03ah,0e3h,038h,0e5h,03ah,0e3h,03ch,03dh	; 8927  .7.8.:<.:.8.:.<=
	defb 0ebh,038h,0e3h,035h,0e5h,038h,0e3h,03dh,03eh,0ebh,039h,0e3h,03eh,0ebh,037h,0e3h	; 8937  .8.5.8.=>.9.>.7.
	defb 080h,0c5h,088h,000h,0e1h,037h,0e7h,030h,0e3h,032h,033h,035h,037h,0ebh,033h,0e3h	; 8947  .....7.0.2357.3.
	defb 037h,0ebh,033h,0e3h,037h,0ebh,030h,0e3h,033h,030h,02ch,033h,030h,0ech,035h,0e3h	; 8957  7.3.7.0.30,30.5.
	defb 033h,032h,037h,0e7h,030h,0e3h,032h,033h,035h,037h,0ebh,033h,0e3h,037h,0ebh,033h	; 8967  327.0.2357.3.7.3
	defb 0e3h,037h,0ebh,030h,0e3h,033h,030h,02ch,033h,030h,0deh,021h,02bh,0e5h,02eh,0a7h	; 8977  .7.0.30,30.!+...
	defb 004h,08ah,002h,0a7h,004h,0a3h,00ch,02ch,02eh,02bh,02eh,02ch,02bh,02eh,030h,02eh	; 8987  .......,.+.,+.0.
	defb 02ch,030h,032h,030h,02bh,026h,02eh,02ch,02eh,02bh,02eh,02ch,02bh,02eh,030h,02eh	; 8997  ,020+&.,.+.,+.0.
	defb 02ch,030h,038h,0ebh,035h,0e3h,031h,0e5h,035h,0e3h,038h,032h,032h,032h,032h,032h	; 89a7  ,08.5.1.5.822222
	defb 032h,032h,02bh,0a7h,004h,08ah,0feh,0a7h,004h,0a3h,004h,080h,04ah,089h,018h,0e3h	; 89b7  22+.........J...
	defb 024h,018h,024h,018h,024h,018h,024h,018h,024h,018h,024h,018h,024h,018h,024h,018h	; 89c7  $.$.$.$.$.$.$.$.
	defb 024h,018h,024h,014h,020h,011h,020h,018h,024h,018h,024h,018h,01ah,01bh,01dh,018h	; 89d7  $.$. . .$.$.....
	defb 024h,018h,024h,018h,024h,018h,024h,018h,024h,018h,024h,018h,024h,018h,024h,018h	; 89e7  $.$.$.$.$.$.$.$.
	defb 024h,018h,024h,014h,020h,011h,020h,018h,024h,018h,024h,018h,024h,018h,024h,016h	; 89f7  $.$. . .$.$.$.$.
	defb 022h,016h,022h,016h,022h,016h,022h,013h,01fh,013h,01fh,013h,01fh,013h,01fh,011h	; 8a07  ".".".".........
	defb 01dh,011h,01dh,011h,01dh,011h,01dh,00eh,01ah,00eh,01ah,01fh,01bh,01ah,018h,016h	; 8a17  ................
	defb 022h,016h,022h,016h,022h,016h,022h,013h,01fh,013h,01fh,013h,01fh,013h,01fh,011h	; 8a27  ".".".".........
	defb 01dh,011h,01dh,011h,01dh,014h,020h,019h,025h,019h,025h,019h,025h,019h,025h,01ah	; 8a37  ...... .%.%.%.%.
	defb 026h,01ah,026h,01ah,018h,016h,015h,080h,0c5h,089h	; 8a47  &.&.......

; ----------------------------------------------------------------------
; DATOS sonido_03: Sonido 0x03, la musica de la fase 2 (m01:41AE): cabecera y
;   canales
;   0x8a51..0x8d38  (743 bytes)
DATA_sonido_03:
	defb 086h,09ch,08ah,000h,001h,00dh,000h,001h,003h,06eh,000h,0bdh,08ah,007h,000h,001h	; 8a51  .........n......
	defb 001h,00ah,000h,001h,00fh,06eh,001h,0bdh,08ah,007h,000h,002h,001h,00ch,000h,001h	; 8a61  .....n..........
	defb 003h,06eh,002h,0bbh,08ah,00ah,000h,003h,001h,00eh,000h,000h,003h,06eh,003h,0adh	; 8a71  .n...........n..
	defb 08bh,009h,000h,004h,001h,00ch,000h,000h,003h,06eh,004h,0abh,08bh,009h,000h,005h	; 8a81  .........n......
	defb 001h,00eh,009h,000h,0f7h,06eh,005h,070h,08ch,00fh,000h,003h,000h,001h,00ch,00dh	; 8a91  .....n.p........
	defb 002h,001h,06eh,000h,0bdh,08ah,001h,001h,00bh,00dh,001h,001h,06eh,001h,0adh,08bh	; 8aa1  ..n.........n...
	defb 002h,001h,00ch,015h,000h,00dh,06eh,002h,070h,08ch,000h,0e3h,035h,0ebh,033h,0e1h	; 8ab1  ......n.p...5.3.
	defb 032h,030h,0e5h,032h,02eh,029h,030h,0ebh,032h,0e1h,030h,02eh,0e5h,035h,037h,035h	; 8ac1  20.2.)0.2.0..575
	defb 033h,037h,032h,0e7h,035h,0deh,048h,038h,0ebh,036h,0e1h,035h,033h,0e5h,035h,031h	; 8ad1  372.5.H8.6.53.51
	defb 02ch,033h,0ebh,035h,0e1h,033h,031h,0e5h,038h,03ah,038h,036h,03ah,035h,0e9h,029h	; 8ae1  ,3.5.31.8:86:5.)
	defb 0e3h,02ah,029h,0e5h,02ch,0eah,02eh,0e1h,02ch,0e5h,02ch,0eah,02eh,0e1h,02ch,0e2h	; 8af1  .*).,...,.,...,.
	defb 02ah,029h,02ah,0eah,02ch,0e1h,02ah,0e5h,02ah,0eah,02ch,0e1h,02ah,0e5h,029h,0e3h	; 8b01  *)*.,.*.*.,.*.).
	defb 02ah,029h,0e5h,029h,0eah,02ah,0e1h,029h,0e2h,027h,029h,027h,0eah,029h,0e1h,027h	; 8b11  *).).*.).')'.).'
	defb 0e2h,025h,027h,025h,0eah,027h,0e1h,025h,0e5h,025h,0eah,027h,0e1h,025h,0e5h,02eh	; 8b21  .%'%.'.%.%.'.%..
	defb 0e3h,030h,02eh,0e5h,031h,0eah,033h,0e1h,031h,0e2h,030h,02eh,02eh,0eah,030h,0e1h	; 8b31  .0..1.3.1.0...0.
	defb 02eh,0e2h,02ch,02ah,02ch,0eah,02eh,0e1h,02ch,0e5h,02ah,0e3h,02ch,02ah,0e5h,02eh	; 8b41  ..,*,...,.*.,*..
	defb 0eah,030h,0e1h,02eh,0e2h,02ch,02ah,02ah,0eah,02ch,0e1h,02ah,0e2h,029h,027h,029h	; 8b51  .0...,**.,.*.)')
	defb 0eah,02ah,0e1h,029h,0e5h,029h,0eah,02ah,0e1h,029h,0e5h,029h,0e3h,02ah,029h,0e5h	; 8b61  .*.).).*.).).*).
	defb 02ch,0eah,02eh,0e1h,02ch,0e5h,02ch,0eah,02eh,0e1h,02ch,0e2h,02ah,029h,02ah,0eah	; 8b71  ,...,.,...,.*)*.
	defb 02ch,0e1h,02ah,0e5h,029h,0e3h,02ah,029h,0e5h,029h,0eah,02ah,0e1h,029h,0e2h,027h	; 8b81  ,.*.).*).).*.).'
	defb 029h,027h,0eah,029h,0e1h,027h,0e2h,025h,027h,025h,0eah,027h,0e1h,025h,0e5h,025h	; 8b91  )'.).'.%'%.'.%.%
	defb 0eah,027h,0e1h,025h,0e5h,025h,0e7h,080h,0bdh,08ah,000h,0e3h,032h,0ebh,030h,0e1h	; 8ba1  .'.%.%......2.0.
	defb 02eh,029h,0e5h,02eh,029h,026h,029h,0ebh,02eh,0e1h,029h,026h,0e5h,032h,033h,032h	; 8bb1  .)..)&)...)&.232
	defb 030h,033h,02eh,0e7h,032h,0deh,048h,035h,0ebh,033h,0e1h,031h,030h,0e5h,031h,02ch	; 8bc1  03..2.H5.3.10.1,
	defb 025h,030h,0ebh,031h,0e1h,030h,02eh,0e5h,035h,036h,035h,033h,036h,031h,0e9h,000h	; 8bd1  %0.1.0..565361..
	defb 0e7h,029h,0eah,02ah,0e1h,029h,0e5h,000h,029h,0e2h,027h,025h,027h,0eah,029h,0e1h	; 8be1  .).*.)..).'%'.).
	defb 027h,0e5h,000h,0e7h,025h,0eah,027h,0e1h,025h,0e5h,000h,025h,0e2h,024h,025h,024h	; 8bf1  '...%.'.%..%.$%$
	defb 0eah,025h,0e1h,024h,0e2h,022h,024h,000h,0e7h,022h,0eah,024h,0e1h,022h,0e5h,000h	; 8c01  .%.$."$..".$."..
	defb 0e7h,000h,0e5h,02eh,0e2h,02ch,02ah,02ah,0eah,02ch,0e1h,02ah,0e2h,029h,027h,029h	; 8c11  .....,**.,.*.)')
	defb 0eah,02ah,0e1h,029h,0e5h,000h,0e7h,000h,0e5h,02ah,0e2h,029h,027h,027h,0eah,029h	; 8c21  .*.).....*.)''.)
	defb 0e1h,027h,0e2h,025h,024h,000h,0e7h,025h,0eah,027h,0e1h,025h,0e5h,000h,0e7h,029h	; 8c31  .'.%$..%.'.%...)
	defb 0eah,02ah,0e1h,029h,0e5h,000h,029h,0e2h,027h,025h,027h,0eah,029h,0e1h,027h,0e5h	; 8c41  .*.)..).'%'.).'.
	defb 000h,0e7h,000h,0e5h,025h,0e2h,024h,025h,000h,0e5h,024h,0e2h,022h,024h,022h,0eah	; 8c51  ....%.$%..$."$".
	defb 024h,0e1h,022h,0e5h,022h,0eah,024h,0e1h,022h,0e5h,022h,0e7h,080h,0adh,08bh,016h	; 8c61  $.".".$.".".....
	defb 0e3h,022h,016h,022h,016h,022h,016h,022h,016h,022h,016h,022h,011h,01dh,011h,01dh	; 8c71  ."."."."."."....
	defb 016h,022h,016h,022h,01bh,027h,01bh,027h,018h,024h,018h,024h,013h,01fh,013h,01fh	; 8c81  .".".'.'.$.$....
	defb 011h,01dh,011h,01dh,011h,01dh,011h,01dh,011h,01dh,011h,01dh,019h,025h,019h,025h	; 8c91  .............%.%
	defb 019h,025h,019h,025h,019h,025h,019h,025h,014h,020h,014h,020h,019h,025h,019h,025h	; 8ca1  .%.%.%.%. . .%.%
	defb 012h,01eh,012h,01eh,00fh,01bh,00fh,01bh,016h,022h,016h,022h,016h,022h,016h,022h	; 8cb1  ........."."."."
	defb 016h,022h,016h,022h,014h,020h,014h,020h,014h,020h,014h,020h,012h,01eh,012h,01eh	; 8cc1  .".". . . . ....
	defb 012h,01eh,012h,01eh,011h,01dh,011h,01dh,011h,01dh,011h,01dh,00fh,01bh,00fh,01bh	; 8cd1  ................
	defb 016h,022h,016h,022h,016h,022h,016h,022h,012h,01eh,012h,01eh,012h,01eh,012h,01eh	; 8ce1  ."."."."........
	defb 012h,01eh,012h,01eh,019h,025h,019h,025h,014h,020h,014h,020h,012h,01eh,012h,01eh	; 8cf1  .....%.%. . ....
	defb 014h,020h,014h,020h,011h,01dh,011h,01dh,011h,01dh,011h,01dh,016h,022h,016h,022h	; 8d01  . . ........."."
	defb 014h,020h,014h,020h,014h,020h,014h,020h,012h,01eh,012h,01eh,011h,01dh,011h,01dh	; 8d11  . . . . ........
	defb 011h,01dh,011h,01dh,00fh,01bh,00fh,01bh,016h,022h,016h,022h,016h,022h,016h,022h	; 8d21  ........."."."."
	defb 016h,022h,016h,022h,080h,070h,08ch	; 8d31

; ----------------------------------------------------------------------
; DATOS sonido_04: Sonido 0x04, la musica de la fase 3 (m01:41AE): cabecera y
;   canales
;   0x8d38..0x8e9f  (359 bytes)
DATA_sonido_04:
	defb 086h,083h,08dh,000h,001h,00eh,000h,001h,000h,066h,000h,0a6h,08dh,009h,000h,001h	; 8d38  .........f......
	defb 001h,00dh,000h,009h,00ch,066h,001h,0a6h,08dh,001h,000h,002h,001h,00dh,000h,009h	; 8d48  .....f..........
	defb 000h,066h,002h,0a6h,08dh,001h,000h,003h,001h,00dh,000h,009h,00ch,066h,003h,0a2h	; 8d58  .f...........f..
	defb 08dh,001h,000h,004h,001h,00dh,000h,001h,000h,066h,004h,0a1h,08eh,009h,000h,005h	; 8d68  .........f......
	defb 001h,00eh,000h,000h,000h,066h,005h,0a0h,08fh,009h,000h,003h,000h,001h,00ch,008h	; 8d78  .....f..........
	defb 000h,001h,066h,000h,0a6h,08dh,001h,001h,00ch,008h,007h,001h,066h,001h,0a1h,08eh	; 8d88  ..f.........f...
	defb 002h,001h,00dh,008h,000h,001h,066h,002h,0a0h,08fh,000h,0e1h,097h,004h,02ch,0e5h	; 8d98  ......f.......,.
	defb 02ah,02fh,031h,0e3h,036h,033h,0e5h,031h,0e3h,036h,033h,0e5h,02fh,096h,055h,031h	; 8da8  */1.63.1.63./.U1
	defb 096h,04ch,02ch,096h,040h,02ah,096h,066h,02ch,02ah,02fh,031h,0e3h,036h,033h,0e5h	; 8db8  .L,.@*.f,*/1.63.
	defb 031h,0e3h,036h,033h,0e5h,02fh,031h,02ch,02ah,02ah,02ch,027h,02ah,0e3h,02ch,025h	; 8dc8  1.63./1,**,'*.,%
	defb 0e5h,02ch,0e3h,02eh,02ah,0e5h,036h,033h,031h,0e3h,02fh,02ah,0e5h,02ah,02ch,027h	; 8dd8  .,..*.631./*.*,'
	defb 02ah,0e3h,02ch,028h,0e5h,02fh,0e3h,031h,02dh,0e5h,039h,036h,034h,0e3h,032h,02dh	; 8de8  *.,(./.1-.964.2-
	defb 0e5h,02dh,02fh,02dh,02fh,0e3h,031h,034h,02fh,02dh,0e5h,032h,0e3h,034h,036h,039h	; 8df8  .-/-/.14/-.2.469
	defb 037h,036h,034h,037h,036h,032h,034h,0e5h,02dh,02fh,02dh,02fh,0e3h,031h,034h,02fh	; 8e08  7647624.-/-/.14/
	defb 031h,0e5h,033h,031h,033h,0e3h,036h,038h,033h,031h,0e5h,036h,0e3h,038h,03ah,03dh	; 8e18  1.313.6831.6.8:=
	defb 03bh,03ah,038h,03bh,03ah,036h,038h,0e5h,03ah,0e3h,035h,036h,0e5h,03ah,033h,03ah	; 8e28  .:8.:68.:.56.:3:
	defb 033h,036h,0e3h,031h,033h,0e5h,036h,033h,036h,0e3h,031h,033h,0e5h,031h,02eh,02fh	; 8e38  36.13.636.13.1./
	defb 031h,02eh,02fh,0e3h,033h,031h,0e5h,02eh,031h,036h,034h,0e3h,033h,031h,02fh,031h	; 8e48  1./.31..164.31/1
	defb 0e5h,033h,036h,038h,0e3h,03bh,036h,0e5h,038h,036h,034h,0e3h,033h,031h,02fh,031h	; 8e58  .368..6.864.31/1
	defb 0e5h,033h,036h,038h,0e3h,03bh,036h,0e5h,038h,036h,02ch,02ah,038h,0e3h,03bh,036h	; 8e68  .368..6.86,*8..6
	defb 0e5h,038h,036h,02ch,02ah,02fh,031h,0e3h,036h,033h,0e5h,031h,0e3h,036h,033h,0e5h	; 8e78  .86,*/1.63.1.63.
	defb 02fh,031h,02ch,02ah,02ch,02ah,02fh,031h,0e3h,036h,033h,0e5h,02fh,034h,031h,02fh	; 8e88  /1,*,*/1.63./41/
	defb 0deh,00dh,02fh,0e7h,080h,0a6h,08dh	; 8e98

; ----------------------------------------------------------------------
; DATOS restos_04: Dos bytes tras el salto de un canal del sonido 0x04 (0x80 a
;   0x8DA6) que nadie lee
;   0x8e9f..0x8ea1  (2 bytes)
DATA_restos_04:
	defb 000h,0e1h	; 8e9f

; ----------------------------------------------------------------------
; DATOS sonido_04b: Sigue el sonido 0x04: los canales que quedan
;   0x8ea1..0x9034  (403 bytes)
DATA_sonido_04b:
	defb 038h,0e5h,036h,03bh,03dh,0e3h,042h,03fh,0e5h,03dh,0e3h,042h,03fh,0e5h,03bh,096h	; 8ea1  8.6.=.B?.=.B?...
	defb 055h,03dh,096h,04ch,038h,096h,040h,036h,096h,066h,089h,0fbh,083h,000h,02ch,02ah	; 8eb1  U=.L8.@6.f....,*
	defb 02fh,031h,0e3h,036h,033h,0e5h,031h,0e3h,036h,033h,0e5h,02fh,031h,02ch,02ah,02ah	; 8ec1  /1.63.1.63./1,**
	defb 02ch,027h,02ah,0e3h,02ch,025h,0e5h,02ch,0e3h,02eh,02ah,0e5h,036h,033h,031h,0e3h	; 8ed1  ,'*.,%.,..*.631.
	defb 02fh,02ah,0e5h,02ah,02ch,027h,02ah,0e3h,02ch,028h,0e5h,02fh,0e3h,031h,02dh,0e5h	; 8ee1  /*.*,'*.,(./.1-.
	defb 039h,036h,034h,0e3h,032h,02dh,0e5h,02dh,02fh,02dh,02fh,0e3h,031h,034h,02fh,02dh	; 8ef1  964.2-.-/-/.14/-
	defb 0e5h,032h,0e3h,034h,036h,039h,037h,036h,034h,037h,036h,032h,034h,0e5h,02dh,02fh	; 8f01  .2.4697647624.-/
	defb 02dh,02fh,0e3h,031h,034h,02fh,031h,0e5h,033h,031h,033h,0e3h,036h,038h,033h,031h	; 8f11  -/.14/1.313.6831
	defb 0e5h,036h,0e3h,038h,03ah,03dh,03bh,03ah,038h,03bh,03ah,036h,038h,0e5h,03ah,0e3h	; 8f21  .6.8:=.:8.:68.:.
	defb 035h,036h,0e5h,03ah,033h,03ah,033h,036h,0e3h,031h,033h,0e5h,036h,033h,036h,0e3h	; 8f31  56.:3:36.13.636.
	defb 031h,033h,0e5h,031h,02eh,02fh,031h,02eh,02fh,0e3h,033h,031h,0e5h,02eh,031h,036h	; 8f41  13.1./1./.31..16
	defb 034h,0e3h,033h,031h,02fh,031h,0e5h,033h,036h,038h,0e3h,03bh,036h,0e5h,038h,036h	; 8f51  4.31/1.368..6.86
	defb 034h,0e3h,033h,031h,02fh,031h,0e5h,033h,036h,038h,0e3h,03bh,036h,0e5h,038h,036h	; 8f61  4.31/1.368..6.86
	defb 02ch,02ah,038h,0e3h,03bh,036h,0e5h,038h,036h,02ch,02ah,02fh,031h,0e3h,036h,033h	; 8f71  ,*8..6.86,*/1.63
	defb 0e5h,031h,0e3h,036h,033h,0e5h,02fh,031h,02ch,02ah,02ch,02ah,02fh,031h,0e3h,036h	; 8f81  .1.63./1,*,*/1.6
	defb 033h,0e5h,02fh,034h,031h,02fh,0deh,00dh,02fh,0e7h,089h,005h,080h,0a1h,08eh,000h	; 8f91  3./41/../.......
	defb 0e9h,000h,0e5h,000h,0edh,096h,055h,01eh,0e5h,096h,04ch,019h,096h,040h,01eh,096h	; 8fa1  ......U...L..@..
	defb 066h,020h,01eh,020h,01eh,01bh,01eh,017h,020h,019h,020h,01eh,000h,0e9h,000h,0e5h	; 8fb1  f . .... . .....
	defb 000h,0e7h,000h,0e5h,023h,020h,01eh,000h,0e9h,000h,0e5h,000h,0e7h,000h,0e5h,026h	; 8fc1  ....# .........&
	defb 023h,021h,021h,0e7h,01eh,0e5h,021h,0edh,01ah,021h,0e5h,023h,021h,021h,0e7h,01eh	; 8fd1  #!!...!..!.#!!..
	defb 0e5h,01ch,0e7h,025h,022h,0e5h,025h,0edh,01eh,025h,0e5h,027h,025h,022h,023h,01eh	; 8fe1  ...%".%..%.'%"#.
	defb 01dh,01eh,01dh,01bh,020h,01bh,020h,01bh,020h,019h,01eh,020h,019h,01eh,020h,019h	; 8ff1  .... . . .. .. .
	defb 01eh,019h,01eh,01eh,0e7h,01eh,0e5h,023h,01eh,01ch,0edh,01eh,0e5h,01eh,0e7h,01eh	; 9001  .......#........
	defb 0e5h,023h,01eh,01ch,0deh,048h,019h,0e9h,01ch,0e5h,01eh,023h,01eh,023h,01eh,020h	; 9011  .#...H.....#.#.
	defb 0e7h,019h,0e5h,019h,01eh,020h,01eh,020h,01eh,023h,020h,019h,01eh,023h,0deh,025h	; 9021  ..... . .# ..#.%
	defb 080h,0a0h,08fh	; 9031

; ----------------------------------------------------------------------
; DATOS sonido_05: Sonido 0x05, la musica de la fase 4 (m01:41AE): cabecera y
;   canales
;   0x9034..0x9332  (766 bytes)
DATA_sonido_05:
	defb 086h,07fh,090h,000h,001h,00eh,000h,009h,003h,05fh,000h,0a6h,090h,002h,000h,001h	; 9034  ........._......
	defb 001h,00eh,009h,009h,003h,05fh,001h,09eh,090h,002h,000h,002h,001h,00dh,009h,009h	; 9044  ....._..........
	defb 003h,05fh,002h,09eh,090h,002h,000h,003h,001h,00dh,009h,000h,003h,05fh,003h,04ah	; 9054  ._..........._.J
	defb 091h,002h,000h,004h,001h,00eh,004h,000h,003h,05fh,004h,038h,092h,00eh,000h,005h	; 9064  ........._.8....
	defb 001h,00dh,004h,000h,003h,05fh,005h,038h,092h,00fh,000h,003h,000h,001h,00ch,016h	; 9074  ....._.8........
	defb 000h,00dh,066h,000h,0a6h,090h,001h,001h,00bh,002h,000h,001h,066h,001h,04ah,091h	; 9084  ..f.........f.J.
	defb 002h,001h,00ch,015h,000h,001h,066h,002h,038h,092h,0a7h,001h,097h,002h,0a7h,002h	; 9094  ......f.8.......
	defb 000h,0e2h,030h,0e3h,031h,033h,0eah,035h,0e1h,033h,0e3h,030h,0eah,02eh,0e1h,02ch	; 90a4  ..0.13.5.3.0...,
	defb 0e3h,030h,0e7h,030h,0e3h,031h,033h,035h,0e1h,033h,035h,033h,031h,030h,031h,030h	; 90b4  .0.0.135.3531010
	defb 02eh,02ch,030h,0ebh,029h,0e3h,029h,02ch,02eh,0eah,030h,0e1h,02eh,0e3h,02ch,02bh	; 90c4  .,0.).),..0...,+
	defb 02ch,029h,0ebh,02ch,0e5h,02bh,0e3h,029h,02bh,02ch,02eh,02ch,0eah,02bh,0e1h,02ch	; 90d4  ,).,.+.)+,.,.+.,
	defb 0e7h,029h,0e3h,02ch,02eh,0eah,030h,0e1h,02eh,0e3h,02bh,0eah,029h,0e1h,027h,0e3h	; 90e4  .).,..0...+.).'.
	defb 029h,0e7h,029h,0e3h,02ch,02eh,030h,0e1h,02eh,030h,02eh,02ch,02bh,02ch,02bh,029h	; 90f4  ).).,.0..0.,+,+)
	defb 027h,029h,0e7h,02bh,0e3h,02ch,02eh,0eah,030h,0e1h,02eh,0e3h,02ch,02bh,02ch,029h	; 9104  ').+.,..0...,+,)
	defb 0eah,02bh,0e1h,027h,0e3h,027h,029h,027h,025h,024h,027h,025h,027h,025h,024h,023h	; 9114  .+.'.')'%$'%'%$#
	defb 025h,024h,024h,027h,028h,02bh,02ch,02ah,028h,0e1h,02ah,028h,027h,027h,0ebh,025h	; 9124  %$$'(+,*(.*(''.%
	defb 0e5h,024h,0e3h,022h,024h,025h,024h,022h,0eah,020h,0e1h,0a5h,088h,017h,020h,0e7h	; 9134  .$."$%$". .... .
	defb 0a5h,088h,016h,080h,0a6h,090h,000h,0e3h,000h,0a5h,088h,002h,024h,0e1h,027h,02ch	; 9144  ............$.',
	defb 030h,033h,038h,03ch,038h,033h,030h,02ch,027h,024h,027h,02ch,030h,033h,038h,03ch	; 9154  038<830,'$',038<
	defb 038h,033h,030h,02ch,027h,024h,027h,02ch,030h,033h,038h,03ch,038h,033h,030h,02ch	; 9164  830,'$',038<830,
	defb 027h,029h,02ch,030h,035h,030h,02ch,029h,02ch,030h,035h,030h,02ch,02eh,031h,035h	; 9174  '),050,),050,.15
	defb 03ah,035h,031h,02ch,030h,033h,038h,033h,030h,029h,02ch,030h,035h,030h,02ch,030h	; 9184  :51,03830),050,0
	defb 02ch,029h,02ch,029h,024h,02eh,031h,035h,03ah,035h,031h,035h,031h,02eh,031h,02eh	; 9194  ,),)$.15:5151.1.
	defb 029h,02ch,030h,033h,038h,033h,030h,033h,030h,02ch,027h,024h,020h,02bh,02eh,031h	; 91a4  ),0383030,'$ +.1
	defb 035h,031h,02eh,029h,02ch,030h,035h,030h,02ch,025h,029h,02ch,031h,035h,038h,035h	; 91b4  51.),050,%),1585
	defb 031h,02ch,029h,025h,020h,02bh,02eh,031h,035h,031h,02eh,029h,02ch,030h,035h,030h	; 91c4  1,)% +.151.),050
	defb 02ch,025h,029h,02ch,031h,035h,038h,035h,031h,02ch,029h,025h,020h,030h,02eh,02ch	; 91d4  ,%),15851,)% 0.,
	defb 02bh,029h,02bh,02ch,02eh,030h,02eh,02ch,02bh,029h,02ch,030h,035h,030h,02ch,027h	; 91e4  +)+,.0.,+),050,'
	defb 02bh,02eh,033h,02eh,02bh,02bh,02eh,031h,037h,031h,02eh,025h,029h,02ch,031h,02ch	; 91f4  +.3.++.171.%),1,
	defb 029h,029h,02ch,02eh,030h,02eh,02ch,029h,030h,035h,038h,035h,030h,025h,028h,02ch	; 9204  )),.0.,)05850%(,
	defb 031h,02ch,031h,034h,031h,02ch,031h,02ch,028h,027h,02bh,02eh,033h,037h,03ah,037h	; 9214  1,141,1,('+.37:7
	defb 033h,02eh,02bh,027h,022h,0a5h,088h,009h,02bh,0e5h,029h,0e3h,027h,025h,0e5h,027h	; 9224  3.+'"...+.).'%.'
	defb 0edh,080h,04dh,091h,000h,0e5h,020h,0e3h,024h,0e1h,020h,027h,020h,020h,0e3h,027h	; 9234  ..M... .$. '  .'
	defb 0e1h,020h,024h,020h,020h,0e3h,024h,0e1h,020h,027h,020h,020h,020h,027h,020h,024h	; 9244  . $  .$. '   ' $
	defb 020h,020h,0e3h,024h,0e1h,020h,027h,020h,020h,0e3h,024h,0e1h,020h,028h,020h,01dh	; 9254    .$. '  .$. ( .
	defb 0e3h,020h,0e1h,01dh,024h,01dh,01dh,01dh,029h,01dh,024h,020h,022h,0e3h,025h,0e1h	; 9264  . ..$...).$ ".%.
	defb 022h,02ch,022h,021h,0e3h,025h,0e1h,021h,02ch,021h,020h,0e3h,024h,0e1h,020h,029h	; 9274  ","!.%.!,! .$. )
	defb 020h,01dh,0e3h,020h,0e1h,01dh,029h,01dh,022h,0e3h,025h,0e1h,022h,029h,022h,022h	; 9284   .. ..).".%.")""
	defb 0e3h,025h,0e1h,022h,028h,022h,020h,0e3h,024h,0e1h,020h,02ch,027h,020h,020h,02ch	; 9294  .%."(" .$. ,'  ,
	defb 027h,024h,027h,01fh,0eah,01fh,0e1h,022h,0e3h,01bh,01bh,027h,019h,020h,0e1h,01dh	; 92a4  '$'...."...'. ..
	defb 025h,020h,019h,019h,020h,01dh,025h,020h,01fh,0e3h,02bh,0e1h,01fh,022h,0e3h,01bh	; 92b4  % .. .% ..+.."..
	defb 01bh,027h,019h,020h,0e1h,01dh,025h,020h,019h,019h,020h,01dh,025h,020h,024h,0eah	; 92c4  .'. ..% .. .% $.
	defb 024h,0e1h,028h,024h,024h,0e3h,024h,030h,01dh,020h,0e1h,01dh,029h,020h,01bh,01dh	; 92d4  $.($$.$0. ..) ..
	defb 01fh,020h,022h,024h,01fh,0eah,01fh,0e1h,01fh,0e3h,01bh,0e1h,027h,01dh,029h,01fh	; 92e4  . "$........'.).
	defb 02bh,020h,0e3h,020h,0e1h,024h,027h,020h,01dh,01dh,029h,01dh,024h,027h,019h,0e5h	; 92f4  + . .$' ..).$'..
	defb 019h,0e3h,019h,0e1h,01ch,020h,025h,020h,01ch,01bh,01bh,020h,01bh,025h,020h,01bh	; 9304  ..... % ... .% .
	defb 01bh,021h,01bh,024h,027h,01bh,01dh,022h,01dh,025h,01dh,01bh,01fh,022h,025h,028h	; 9314  .!.$'..".%..."%(
	defb 025h,020h,0ebh,020h,0e1h,020h,020h,0e3h,022h,0e1h,024h,080h,03ah,092h	; 9324  % . .  .".$.:.

; ----------------------------------------------------------------------
; DATOS sonido_06: Sonido 0x06, la musica de la fase 5 (m01:41AE): cabecera y
;   canales
;   0x9332..0x9786  (1108 bytes)
DATA_sonido_06:
	defb 086h,07dh,093h,000h,001h,00fh,009h,000h,001h,07bh,000h,0a6h,093h,00ch,000h,001h	; 9332  .}.......{......
	defb 001h,00dh,009h,000h,001h,07bh,001h,09ch,093h,00ch,000h,002h,001h,00eh,000h,009h	; 9342  .....{..........
	defb 00dh,07bh,002h,0a6h,093h,001h,000h,003h,001h,00eh,000h,009h,00dh,07bh,003h,0a2h	; 9352  .{...........{..
	defb 093h,001h,000h,004h,001h,00eh,004h,000h,0feh,07bh,004h,0c8h,094h,00ch,000h,005h	; 9362  .........{......
	defb 001h,00eh,004h,000h,0f5h,07bh,005h,058h,096h,003h,000h,003h,000h,001h,00ch,002h	; 9372  .....{.X........
	defb 000h,001h,07bh,000h,0a6h,093h,001h,001h,00bh,002h,000h,0feh,07bh,001h,0c8h,094h	; 9382  ..{.........{...
	defb 002h,001h,00ch,015h,000h,001h,07bh,002h,058h,096h,000h,0deh,005h,080h,0a6h,093h	; 9392  ......{.X.......
	defb 000h,0e1h,097h,0fch,04dh,0e1h,04ch,04bh,049h,04bh,04ah,049h,048h,049h,048h,047h	; 93a2  ....M.LKIKJIHIHG
	defb 046h,045h,044h,043h,042h,041h,040h,03fh,03eh,03fh,03eh,03dh,03ch,03dh,03ch,03bh	; 93b2  FEDCBA@?>?>=<=<.
	defb 03ah,039h,038h,037h,036h,035h,034h,033h,032h,033h,032h,031h,030h,035h,034h,033h	; 93c2  :987654323210543
	defb 032h,033h,032h,031h,030h,030h,035h,0a5h,088h,017h,039h,0eeh,035h,0e1h,034h,033h	; 93d2  2321005...9.5.43
	defb 032h,031h,036h,035h,034h,035h,034h,033h,032h,031h,032h,033h,034h,035h,034h,033h	; 93e2  2165454321234543
	defb 032h,031h,036h,035h,034h,035h,034h,033h,032h,031h,032h,033h,034h,035h,034h,033h	; 93f2  2165454321234543
	defb 032h,033h,032h,031h,030h,031h,032h,033h,034h,035h,036h,035h,034h,035h,034h,033h	; 9402  2321012345654543
	defb 032h,033h,032h,031h,030h,031h,032h,033h,034h,035h,037h,038h,039h,03ah,039h,038h	; 9412  2321012345789:98
	defb 037h,036h,03bh,03ah,039h,03ah,039h,038h,037h,036h,037h,038h,039h,03ah,039h,038h	; 9422  76.:9:9876789:98
	defb 037h,036h,03bh,03ah,039h,03ah,039h,038h,037h,036h,037h,038h,039h,03ah,039h,038h	; 9432  76.:9:9876789:98
	defb 037h,038h,037h,036h,035h,036h,037h,038h,039h,03ah,03bh,03ah,039h,03ah,039h,038h	; 9442  787656789:.:9:98
	defb 037h,038h,037h,036h,035h,036h,037h,038h,039h,03ah,03bh,03ah,039h,0a5h,083h,007h	; 9452  787656789:.:9...
	defb 03ah,0e3h,000h,03ah,0e5h,03bh,0e7h,03ah,0e5h,03ah,03bh,0e7h,0a5h,083h,000h,03ah	; 9462  :..:...:.:.....:
	defb 0e1h,03bh,03ah,039h,03ah,03bh,03ah,039h,03ah,03bh,03ah,039h,03ah,03bh,03ah,039h	; 9472  ..:9:.:9:.:9:.:9
	defb 03ah,03bh,03ch,03dh,03eh,03dh,03ch,03bh,03ah,03bh,03ch,03dh,03eh,03dh,03ch,03bh	; 9482  :.<=>=<.:.<=>=<.
	defb 0a5h,083h,007h,03ah,0e3h,000h,03fh,0e5h,040h,0e7h,03fh,0e5h,03fh,040h,0e7h,0a5h	; 9492  ...:..?.@.?.?@..
	defb 083h,000h,03fh,0e1h,040h,03fh,03eh,03fh,040h,03fh,03eh,03fh,040h,03fh,03eh,03fh	; 94a2  ..?.@?>?@?>?@?>?
	defb 040h,03fh,03eh,03fh,040h,03fh,03eh,03dh,03ch,03bh,03ah,039h,038h,037h,036h,035h	; 94b2  @?>?@?>=<.:98765
	defb 034h,033h,034h,080h,0deh,093h,04dh,0e1h,04ch,04bh,049h,04bh,04ah,049h,048h,049h	; 94c2  434...M.LKIKJIHI
	defb 048h,047h,046h,045h,044h,043h,042h,041h,040h,03fh,03eh,03fh,03eh,03dh,03ch,03dh	; 94d2  HGFEDCBA@?>?>=<=
	defb 03ch,03bh,03ah,039h,038h,037h,036h,035h,034h,033h,032h,033h,032h,031h,030h,035h	; 94e2  <.:9876543232105
	defb 034h,033h,032h,033h,032h,031h,030h,030h,035h,038h,0dfh,039h,038h,039h,038h,039h	; 94f2  4323210058.98989
	defb 038h,039h,038h,039h,038h,039h,038h,039h,038h,039h,038h,039h,038h,039h,038h,039h	; 9502  8989898989898989
	defb 038h,039h,038h,039h,038h,039h,038h,039h,038h,039h,038h,039h,038h,037h,036h,035h	; 9512  8989898989898765
	defb 034h,033h,032h,031h,0a5h,088h,002h,022h,0e1h,025h,029h,025h,022h,025h,029h,025h	; 9522  4321...".%)%"%)%
	defb 022h,025h,029h,025h,022h,025h,029h,025h,022h,025h,029h,025h,022h,025h,029h,025h	; 9532  "%)%"%)%"%)%"%)%
	defb 022h,025h,029h,025h,022h,025h,029h,025h,022h,025h,029h,025h,022h,025h,029h,025h	; 9542  "%)%"%)%"%)%"%)%
	defb 022h,025h,029h,025h,022h,025h,029h,025h,022h,025h,029h,025h,023h,026h,02ah,026h	; 9552  "%)%"%)%"%)%#&*&
	defb 024h,027h,02bh,027h,025h,029h,02ch,029h,027h,02ah,02eh,02ah,027h,02ah,02eh,02ah	; 9562  $'+'%),)'*.*'*.*
	defb 027h,02ah,02eh,02ah,027h,02ah,02eh,02ah,027h,02ah,02eh,02ah,027h,02ah,02eh,02ah	; 9572  '*.*'*.*'*.*'*.*
	defb 027h,02ah,02eh,02ah,027h,02ah,02eh,02ah,027h,02ah,02eh,02ah,027h,02ah,02eh,02ah	; 9582  '*.*'*.*'*.*'*.*
	defb 027h,02ah,02eh,02ah,027h,02ah,02eh,02ah,027h,02ah,02eh,02ah,026h,029h,02dh,029h	; 9592  '*.*'*.*'*.*&)-)
	defb 025h,028h,02ch,028h,024h,027h,02bh,027h,0a5h,083h,007h,0a5h,088h,017h,089h,0fdh	; 95a2  %(,($'+'........
	defb 03ah,0e3h,000h,03ah,0e5h,089h,003h,0a5h,083h,000h,02eh,0e1h,02fh,032h,033h,035h	; 95b2  :..:......../235
	defb 036h,039h,03ah,089h,0fdh,0a5h,083h,007h,03ah,0e3h,000h,03ah,0e5h,0a5h,083h,000h	; 95c2  69:.....:..:....
	defb 089h,003h,03ah,0e1h,037h,036h,035h,033h,032h,02fh,02eh,0a5h,088h,002h,035h,02fh	; 95d2  ..:.76532/....5/
	defb 029h,023h,029h,02fh,035h,02fh,029h,023h,029h,02fh,035h,02fh,029h,023h,029h,02fh	; 95e2  )#)/5/)#)/5/)#)/
	defb 035h,02fh,029h,023h,029h,02fh,035h,02fh,029h,023h,029h,02fh,035h,02fh,0a5h,083h	; 95f2  5/)#)/5/)#)/5/..
	defb 007h,0a5h,088h,017h,089h,0fdh,03ah,0e3h,000h,03fh,0e5h,0a5h,083h,000h,089h,003h	; 9602  ......:..?......
	defb 02eh,0e1h,02fh,033h,034h,037h,038h,03ah,03bh,0a5h,083h,007h,089h,0fdh,03fh,0e5h	; 9612  ../3478:......?.
	defb 03fh,0a5h,083h,000h,089h,003h,03bh,0e1h,03ah,038h,037h,034h,033h,02fh,02eh,089h	; 9622  ?.......:8743/..
	defb 0fdh,03fh,040h,03fh,03eh,03fh,040h,03fh,03eh,03fh,040h,03fh,03eh,03fh,040h,03fh	; 9632  .?@?>?@?>?@?>?@?
	defb 03eh,03fh,040h,03fh,03eh,03dh,03ch,03bh,03ah,039h,038h,037h,036h,035h,034h,033h	; 9642  >?@?>=<.:9876543
	defb 034h,089h,003h,080h,026h,095h,011h,0e3h,01dh,011h,01dh,011h,01dh,011h,01dh,011h	; 9652  4...&...........
	defb 01dh,011h,01dh,011h,01dh,011h,01dh,011h,01dh,011h,01dh,011h,01dh,011h,01dh,011h	; 9662  ................
	defb 01dh,011h,01dh,01dh,01bh,019h,018h,016h,0e3h,01dh,011h,01dh,016h,01dh,011h,01dh	; 9672  ................
	defb 016h,01dh,011h,01dh,016h,01dh,011h,01dh,016h,01dh,011h,01dh,016h,01dh,011h,01dh	; 9682  ................
	defb 016h,022h,0e1h,022h,017h,0e3h,023h,0e1h,023h,018h,0e3h,024h,0e1h,024h,019h,0e3h	; 9692  ."."..#.#..$.$..
	defb 025h,0e1h,025h,01bh,0e3h,022h,016h,022h,01bh,022h,016h,022h,01bh,022h,016h,022h	; 96a2  %.%.."."."."."."
	defb 01bh,022h,016h,022h,01bh,022h,016h,022h,01bh,022h,016h,022h,01bh,027h,0e1h,027h	; 96b2  .".".".".".".'.'
	defb 01ah,0e3h,026h,0e1h,026h,019h,0e3h,025h,0e1h,025h,018h,0e3h,024h,0e1h,024h,016h	; 96c2  ..&.&..%.%..$.$.
	defb 017h,01ah,01bh,01dh,01bh,01ah,017h,016h,0dfh,017h,016h,017h,016h,017h,016h,017h	; 96d2  ................
	defb 016h,017h,016h,017h,016h,017h,016h,017h,016h,017h,016h,017h,016h,017h,016h,017h	; 96e2  ................
	defb 022h,0e1h,023h,026h,027h,029h,027h,026h,023h,022h,0dfh,023h,022h,023h,022h,023h	; 96f2  ".#&')'&#".#"#"#
	defb 022h,023h,022h,023h,022h,023h,022h,023h,022h,023h,022h,023h,022h,023h,022h,023h	; 9702  "#"#"#"#"#"#"#"#
	defb 022h,023h,023h,0e3h,029h,01dh,029h,023h,029h,01dh,029h,023h,029h,01dh,029h,023h	; 9712  "##.).)#).)#).)#
	defb 029h,01dh,029h,01bh,0e1h,01ch,01fh,020h,022h,020h,01fh,01ch,01bh,0dfh,01ch,01bh	; 9722  ).).... " ......
	defb 01ch,01bh,01ch,01bh,01ch,01bh,01ch,01bh,01ch,01bh,01ch,01bh,01ch,01bh,01ch,01bh	; 9732  ................
	defb 01ch,01bh,01ch,01bh,01ch,027h,0e1h,028h,02bh,02ch,02eh,02ch,02bh,028h,027h,0dfh	; 9742  .....'.(+,.,+('.
	defb 028h,027h,028h,027h,028h,027h,028h,027h,028h,027h,028h,027h,028h,027h,028h,027h	; 9752  ('('('('('('('('
	defb 028h,027h,028h,027h,028h,027h,028h,027h,0e3h,026h,023h,022h,026h,023h,022h,020h	; 9762  ('('('('.&#"&#"
	defb 023h,0e1h,022h,020h,01eh,022h,020h,01eh,01dh,020h,01eh,01dh,01bh,01eh,01dh,01bh	; 9772  #." ." .. ......
	defb 01ah,080h,079h,096h	; 9782

; ----------------------------------------------------------------------
; DATOS sonido_07: Sonido 0x07, la musica de la fase 6 (m01:41AE): cabecera y
;   canales
;   0x9786..0x990c  (390 bytes)
DATA_sonido_07:
	defb 086h,0d1h,097h,000h,001h,00eh,000h,009h,006h,06eh,000h,0f2h,097h,004h,000h,001h	; 9786  .........n......
	defb 001h,00ch,000h,009h,006h,06eh,001h,0f0h,097h,004h,000h,002h,001h,00dh,000h,002h	; 9796  .....n..........
	defb 006h,06eh,002h,04dh,098h,009h,000h,003h,001h,00ch,000h,002h,006h,06eh,003h,04bh	; 97a6  .n.M.........n.K
	defb 098h,009h,000h,004h,001h,00dh,000h,000h,006h,06eh,004h,0a6h,098h,00eh,000h,005h	; 97b6  .........n......
	defb 001h,00bh,000h,000h,01eh,06eh,005h,0a6h,098h,00bh,000h,003h,000h,001h,00ch,017h	; 97c6  .....n..........
	defb 000h,003h,06eh,000h,0f2h,097h,001h,001h,00bh,017h,002h,003h,06eh,001h,04dh,098h	; 97d6  ..n.........n.M.
	defb 002h,001h,00ch,002h,000h,003h,06eh,002h,0a6h,098h,000h,0e3h,02eh,0e5h,033h,0ebh	; 97e6  ......n.......3.
	defb 033h,0e3h,033h,033h,032h,033h,035h,0ebh,032h,0e3h,02eh,0ebh,02eh,0e3h,036h,0e5h	; 97f6  3.33235.2.....6.
	defb 033h,02ah,02ch,0e3h,02ch,02eh,0edh,000h,0e3h,02eh,033h,0ebh,035h,0e3h,036h,035h	; 9806  3*,.,.....3.5.65
	defb 033h,02eh,02ch,0ebh,02fh,0e3h,033h,0e5h,035h,0e3h,033h,02eh,0ebh,02fh,0e3h,02eh	; 9816  3.,./.3.5.3../..
	defb 02ch,02ah,029h,027h,0edh,02eh,0e5h,033h,0ebh,035h,0e3h,036h,035h,033h,02eh,02ch	; 9826  ,*)'...3.5.653.,
	defb 0ebh,02fh,0e3h,033h,0e5h,035h,0e3h,033h,02eh,0ebh,02fh,0e3h,02eh,02ch,02ah,029h	; 9836  ./.3.5.3../..,*)
	defb 027h,0edh,080h,0f2h,097h,000h,0e3h,02ah,0e5h,02ah,0ebh,02ah,0e3h,02ah,02ah,029h	; 9846  '......*.*.*.**)
	defb 02ah,029h,0ebh,029h,0e3h,029h,0ebh,02ch,0e3h,02eh,0e5h,02ah,027h,029h,0e3h,029h	; 9856  *).).).,...*').)
	defb 029h,0edh,000h,0e3h,02ch,02eh,0ebh,02eh,0e3h,02eh,02eh,02bh,02bh,027h,0ebh,02ch	; 9866  )...,......++'.,
	defb 0e3h,02fh,0e5h,02ch,0e3h,02fh,02ah,0ebh,02ch,0e3h,02ah,029h,027h,026h,022h,0edh	; 9876  ./.,./*.,.*)'&".
	defb 02ch,0e5h,02ah,0ebh,02ah,0e3h,02eh,02eh,02bh,02bh,027h,0ebh,02ch,0e3h,02fh,0e5h	; 9886  ,.*.*...++'.,./.
	defb 02ch,0e3h,02fh,02ah,0ebh,02ch,0e3h,02ah,029h,027h,026h,022h,0edh,080h,04dh,098h	; 9896  ,./*.,.*)'&"..M.
	defb 01bh,0e1h,01eh,022h,0e3h,01bh,022h,01eh,022h,01bh,022h,01eh,022h,022h,029h,026h	; 98a6  ...".."."."."")&
	defb 029h,022h,029h,026h,029h,01bh,022h,01eh,022h,01bh,022h,020h,020h,022h,029h,026h	; 98b6  )")&)."."."  ")&
	defb 029h,022h,029h,026h,029h,01bh,022h,01eh,022h,01bh,022h,01eh,022h,020h,027h,023h	; 98c6  )")&)."."."." '#
	defb 027h,020h,027h,023h,027h,01bh,022h,01eh,022h,022h,029h,026h,029h,01bh,022h,01eh	; 98d6  ' '#'."."")&).".
	defb 022h,01bh,022h,01eh,022h,01bh,022h,01eh,022h,01bh,022h,01eh,022h,020h,027h,023h	; 98e6  "."."."."."." '#
	defb 027h,020h,027h,023h,027h,01bh,022h,01eh,022h,022h,029h,026h,029h,01bh,022h,01eh	; 98f6  ' '#'."."")&).".
	defb 022h,01bh,0e5h,080h,0a6h,098h	; 9906

; ----------------------------------------------------------------------
; DATOS sonido_08: Sonido 0x08, la musica de la fase 7 (m01:41AE): cabecera y
;   canales
;   0x990c..0x9a75  (361 bytes)
DATA_sonido_08:
	defb 086h,057h,099h,000h,001h,00dh,000h,001h,012h,06ah,000h,079h,099h,005h,000h,001h	; 990c  .W.......j.y....
	defb 001h,00ch,000h,001h,012h,06ah,001h,076h,099h,005h,000h,002h,001h,00bh,000h,009h	; 991c  .....j.v........
	defb 012h,06ah,002h,0d8h,099h,006h,000h,003h,001h,00dh,000h,009h,01eh,06ah,003h,0d8h	; 992c  .j...........j..
	defb 099h,001h,000h,004h,001h,00dh,000h,009h,01eh,06ah,004h,0d4h,099h,001h,000h,005h	; 993c  .........j......
	defb 001h,00eh,009h,000h,0fah,06ah,005h,031h,09ah,00eh,000h,003h,000h,001h,00ch,004h	; 994c  .....j.1........
	defb 000h,00eh,06ah,000h,079h,099h,001h,001h,00ch,004h,000h,00eh,06ah,001h,0d8h,099h	; 995c  ..j.y.......j...
	defb 002h,001h,00ch,015h,000h,00eh,06ah,002h,031h,09ah,000h,0deh,004h,02dh,0e3h,032h	; 996c  ......j.1....-.2
	defb 0e5h,030h,0eah,02eh,0e1h,02dh,0e5h,029h,0e3h,02bh,02dh,02dh,02dh,0eah,02eh,0e1h	; 997c  .0...-.).+---...
	defb 02dh,0e5h,000h,0e3h,02dh,0e1h,02dh,034h,0e5h,02fh,0eah,02eh,0e1h,02dh,0e3h,02bh	; 998c  -...-.-4./...-.+
	defb 028h,029h,026h,0ebh,029h,0e1h,028h,026h,0e5h,000h,0e3h,02dh,032h,0e5h,02dh,0eah	; 999c  ()&.).(&...-2.-.
	defb 02dh,0e1h,035h,0e5h,034h,0e3h,032h,032h,0e5h,030h,0e3h,02eh,032h,0e5h,000h,0e3h	; 99ac  -.5.4.22.0..2...
	defb 02eh,0e1h,02eh,02dh,0e5h,028h,0e3h,029h,02bh,02bh,028h,029h,026h,0ebh,029h,0e1h	; 99bc  ...-.(.)++()&.).
	defb 028h,026h,0e5h,000h,0e3h,080h,079h,099h,000h,0e1h,097h,0fdh,021h,0e3h,026h,0e5h	; 99cc  (&....y.....!.&.
	defb 024h,0eah,022h,0e1h,021h,0e5h,026h,0e3h,028h,028h,028h,028h,0eah,028h,0e1h,028h	; 99dc  $.".!.&.((((.(.(
	defb 0e5h,000h,0e3h,021h,0e1h,021h,02dh,0e5h,02bh,0eah,02bh,0e1h,029h,0e3h,028h,025h	; 99ec  ...!.!-.+.+.).(%
	defb 026h,021h,0ebh,023h,0e3h,021h,0e5h,000h,0e3h,021h,02dh,0e5h,028h,0eah,028h,0e1h	; 99fc  &!.#.!...!-.(.(.
	defb 02bh,0e5h,02bh,0e3h,029h,029h,0e5h,02ah,0e3h,02bh,02dh,0e5h,000h,0e3h,028h,0e1h	; 9a0c  +.+.)).*.+-...(.
	defb 028h,026h,0e5h,023h,0e3h,022h,026h,026h,026h,026h,01ah,0ebh,023h,0e3h,01ah,0e5h	; 9a1c  (&.#."&&&&..#...
	defb 000h,0e3h,080h,0d8h,099h,000h,0e3h,01ah,021h,01ah,021h,01ah,021h,016h,022h,015h	; 9a2c  ........!.!.!.".
	defb 021h,015h,021h,015h,021h,015h,021h,01ch,028h,01ch,028h,01ch,01ah,017h,016h,01ah	; 9a3c  !.!.!.!.(.(.....
	defb 026h,015h,021h,01ah,026h,01ah,026h,01ah,026h,015h,021h,01ah,026h,01ah,026h,01ah	; 9a4c  &.!.&.&.&.!.&.&.
	defb 026h,018h,022h,01ah,026h,015h,021h,01ah,026h,015h,021h,013h,01fh,013h,01fh,01ah	; 9a5c  &.".&.!.&.!.....
	defb 026h,015h,021h,01ah,026h,01ah,080h,031h,09ah	; 9a6c  &.!.&..1.

; ----------------------------------------------------------------------
; DATOS sonido_09: Sonido 0x09, la musica de la fase 8 (m01:41AE): cabecera y
;   canales
;   0x9a75..0x9cfe  (649 bytes)
DATA_sonido_09:
	defb 086h,0c0h,09ah,000h,001h,00dh,000h,001h,009h,066h,000h,0e2h,09ah,007h,000h,001h	; 9a75  .........f......
	defb 001h,00fh,009h,000h,009h,066h,001h,0e2h,09ah,00ch,000h,002h,001h,00dh,009h,000h	; 9a85  .....f..........
	defb 009h,066h,002h,0dfh,09ah,00ch,000h,003h,001h,00ch,000h,001h,009h,066h,003h,0a0h	; 9a95  .f...........f..
	defb 09bh,007h,000h,004h,001h,00ch,000h,000h,0fdh,066h,004h,075h,09ch,00eh,000h,005h	; 9aa5  .........f.u....
	defb 001h,00bh,000h,000h,02dh,066h,005h,075h,09ch,003h,000h,003h,000h,001h,00ch,017h	; 9ab5  ....-f.u........
	defb 000h,003h,066h,000h,0e2h,09ah,001h,001h,00bh,017h,001h,003h,066h,001h,0a0h,09bh	; 9ac5  ..f.........f...
	defb 002h,001h,00ch,015h,000h,003h,066h,002h,075h,09ch,000h,0deh,005h,02eh,0e3h,02eh	; 9ad5  ......f.u.......
	defb 0e5h,031h,0eah,02fh,0e1h,02eh,0e5h,02ch,0eah,02ah,0e1h,029h,0e5h,02ch,0eah,02eh	; 9ae5  .1./...,.*.).,..
	defb 0e1h,02fh,0e5h,000h,0e3h,02fh,02fh,0e5h,033h,0eah,031h,0e1h,02fh,0e5h,02eh,0eah	; 9af5  ./...//.3.1./...
	defb 02ch,0e1h,02ah,0e5h,02eh,0eah,02fh,0e1h,031h,0e5h,000h,0e3h,02eh,02eh,0e5h,031h	; 9b05  ,.*.../.1......1
	defb 0eah,02fh,0e1h,02eh,0e5h,02ch,0eah,02ah,0e1h,029h,0e5h,02ch,0eah,02eh,0e1h,02fh	; 9b15  ./...,.*.).,.../
	defb 0e5h,000h,0e3h,02fh,02fh,0e5h,033h,0eah,031h,0e1h,02fh,0e5h,02eh,0eah,02ch,0e1h	; 9b25  ...//.3.1./...,.
	defb 02ah,0e5h,02eh,02ah,0e7h,025h,0eah,029h,0e1h,02ch,0ebh,02fh,0e3h,02eh,02ch,02ah	; 9b35  *..*.%.).,./..,*
	defb 0eah,02eh,0e1h,031h,0e7h,031h,0e5h,025h,0eah,029h,0e1h,02ch,0ebh,02fh,0e3h,02eh	; 9b45  ...1.1.%.).,./..
	defb 02ch,036h,0ebh,036h,0e3h,036h,035h,033h,031h,033h,0ebh,033h,0e3h,036h,0e5h,035h	; 9b55  ,6.6.65313.3.6.5
	defb 0e3h,033h,036h,0e5h,031h,0ebh,031h,0e3h,031h,036h,035h,0ebh,035h,0e3h,033h,0e5h	; 9b65  .36.1.1.165.5.3.
	defb 035h,036h,0eah,036h,0e1h,036h,0eah,036h,0e1h,036h,0e3h,035h,033h,031h,033h,0ebh	; 9b75  56.6.6.6.6.5313.
	defb 033h,0e3h,036h,0e5h,035h,0e3h,033h,036h,0e5h,031h,0ebh,031h,0e3h,031h,036h,035h	; 9b85  3.6.5.36.1.1.165
	defb 0ebh,035h,0e3h,033h,0e5h,035h,036h,0e9h,080h,0e4h,09ah,000h,0e1h,02eh,0e3h,02eh	; 9b95  .5.3.56.........
	defb 0e5h,031h,0eah,02fh,0e1h,02eh,0e5h,02ch,0eah,02ah,0e1h,029h,0e5h,02ch,0eah,02eh	; 9ba5  .1./...,.*.).,..
	defb 0e1h,02fh,0e5h,000h,0e3h,02fh,02fh,0e5h,033h,0eah,031h,0e1h,02fh,0e5h,02eh,0eah	; 9bb5  ./...//.3.1./...
	defb 02ch,0e1h,02ah,0e5h,02eh,0eah,02fh,0e1h,031h,0e5h,000h,0e3h,02eh,02eh,0e5h,031h	; 9bc5  ,.*.../.1......1
	defb 0eah,02fh,0e1h,02eh,0e5h,02ch,0eah,02ah,0e1h,029h,0e5h,02ch,0eah,02eh,0e1h,02fh	; 9bd5  ./...,.*.).,.../
	defb 0e5h,000h,0e3h,02fh,02fh,0e5h,033h,0eah,031h,0e1h,02fh,0e5h,02eh,0eah,02ch,0e1h	; 9be5  ...//.3.1./...,.
	defb 02ah,0e5h,02eh,0deh,00fh,0a5h,08ah,001h,0a5h,083h,000h,02ah,0e3h,029h,027h,000h	; 9bf5  *..........*.)'.
	defb 0eah,025h,0e1h,029h,0ebh,02ch,0e3h,02ah,029h,000h,0eah,02ah,0e1h,02eh,0e7h,02eh	; 9c05  .%.).,.*)..*....
	defb 0e5h,000h,0eah,025h,0e1h,029h,0ebh,02ch,0e3h,02ah,000h,02ah,0eah,02eh,0e1h,031h	; 9c15  ...%.).,.*.*...1
	defb 0e5h,02eh,0e3h,031h,02fh,02eh,02fh,0ebh,02fh,0e3h,033h,0e5h,031h,0e3h,02fh,02eh	; 9c25  ...1/././.3.1./.
	defb 0e5h,02eh,0ebh,02eh,0e3h,02eh,02fh,031h,0ebh,031h,0e3h,02fh,0e5h,031h,02eh,0eah	; 9c35  ....../1.1./.1..
	defb 02eh,0e1h,02eh,0eah,02eh,0e1h,02eh,0e3h,031h,02fh,02eh,02fh,0ebh,02fh,0e3h,033h	; 9c45  ........1/././.3
	defb 0e5h,031h,0e3h,02fh,02eh,0e5h,02eh,0ebh,02eh,0e3h,02eh,02fh,031h,0ebh,031h,0e3h	; 9c55  .1./......./1.1.
	defb 02fh,0e5h,02fh,02eh,0e9h,000h,0e1h,0a5h,08ah,0ffh,0a5h,083h,001h,080h,0a4h,09bh	; 9c65  /./.............
	defb 000h,0e3h,01eh,0e5h,01eh,01eh,01eh,019h,019h,019h,019h,019h,019h,019h,019h,01eh	; 9c75  ................
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,019h,019h,019h,019h,019h,019h,019h,019h,01eh	; 9c85  ................
	defb 01eh,01eh,0e3h,01eh,01dh,01bh,019h,020h,01dh,020h,019h,020h,01dh,020h,01eh,025h	; 9c95  ....... . . . .%
	defb 022h,025h,01eh,025h,022h,025h,019h,020h,01dh,020h,019h,020h,01dh,020h,019h,020h	; 9ca5  "%.%"%. . . . .
	defb 01dh,020h,019h,020h,01dh,020h,017h,01eh,01bh,01eh,017h,01eh,01bh,01eh,01eh,025h	; 9cb5  . . . .........%
	defb 022h,025h,01eh,025h,022h,025h,019h,020h,01dh,020h,019h,020h,01dh,020h,01eh,025h	; 9cc5  "%.%"%. . . . .%
	defb 022h,025h,01eh,025h,022h,025h,017h,01eh,01bh,01eh,017h,01eh,01bh,01eh,01eh,025h	; 9cd5  "%.%"%.........%
	defb 022h,025h,01eh,025h,022h,025h,019h,020h,01dh,020h,019h,020h,01dh,020h,01eh,025h	; 9ce5  "%.%"%. . . . .%
	defb 022h,025h,01eh,01dh,01bh,019h,080h,077h,09ch	; 9cf5  "%.....w.

; ----------------------------------------------------------------------
; DATOS sonido_0a: Sonido 0x0A, la musica de la fase 9 (m01:41AE): cabecera y
;   canales
;   0x9cfe..0x9ee9  (491 bytes)
DATA_sonido_0a:
	defb 086h,049h,09dh,000h,001h,00eh,000h,001h,006h,088h,000h,070h,09dh,008h,000h,001h	; 9cfe  .I.........p....
	defb 001h,00eh,000h,001h,006h,088h,001h,06eh,09dh,008h,000h,002h,001h,00dh,000h,001h	; 9d0e  .......n........
	defb 006h,088h,002h,068h,09dh,008h,000h,003h,001h,00eh,000h,009h,006h,088h,003h,0f0h	; 9d1e  ...h............
	defb 09dh,004h,000h,004h,001h,00eh,004h,000h,006h,088h,004h,065h,09eh,00eh,000h,005h	; 9d2e  ...........e....
	defb 001h,00dh,004h,000h,006h,088h,005h,063h,09eh,00eh,000h,003h,000h,001h,00ch,004h	; 9d3e  .......c........
	defb 000h,003h,088h,000h,070h,09dh,001h,001h,00bh,004h,007h,003h,088h,001h,0f0h,09dh	; 9d4e  ....p...........
	defb 002h,001h,00ch,015h,000h,003h,088h,002h,065h,09eh,000h,0deh,005h,080h,070h,09dh	; 9d5e  ........e.....p.
	defb 097h,003h,030h,0ebh,02eh,0e3h,02ch,0e5h,02eh,0e3h,02ch,02bh,0e5h,030h,0eah,02eh	; 9d6e  ..0...,...,+.0..
	defb 0e1h,02ch,0e3h,029h,000h,024h,030h,0ebh,02eh,0e3h,02ch,02ch,02eh,02ch,02bh,0e5h	; 9d7e  .,.).$0...,,.,+.
	defb 030h,029h,0e7h,027h,0e5h,033h,0e3h,033h,030h,0ebh,030h,0e3h,031h,031h,030h,02eh	; 9d8e  0).'.3.30.0.110.
	defb 030h,030h,000h,0e5h,030h,0ebh,02eh,0e3h,02ch,0e5h,02eh,0e3h,02ch,02bh,0e5h,030h	; 9d9e  00..0...,...,+.0
	defb 029h,0e7h,024h,0e5h,028h,0e3h,029h,02bh,0e5h,029h,0e3h,028h,029h,0e5h,02ch,0e3h	; 9dae  ).$.(.)+.).().,.
	defb 02eh,030h,0e5h,02eh,0e3h,02ch,024h,0e5h,028h,0e3h,029h,02bh,0e5h,029h,0e3h,028h	; 9dbe  .0...,$.(.)+.).(
	defb 029h,0e5h,02ch,0e3h,02eh,030h,0e7h,02eh,0e5h,031h,02bh,030h,029h,02ch,02eh,0e3h	; 9dce  ).,..0...1+0),..
	defb 02ch,02bh,029h,028h,0e5h,028h,0e3h,029h,02bh,0e5h,029h,0e3h,028h,029h,0e9h,080h	; 9dde  ,+)(.(.)+.).()..
	defb 070h,09dh,000h,0e7h,000h,000h,000h,02ch,0ebh,02bh,0e3h,029h,029h,02bh,029h,028h	; 9dee  p......,.+.))+)(
	defb 0e5h,024h,024h,0e7h,022h,0e5h,029h,0e3h,02bh,02ch,0ebh,02ch,0e3h,02eh,02eh,02ch	; 9dfe  .$$.".).+,.,...,
	defb 02bh,02ch,02ch,000h,0e5h,02ch,0ebh,02bh,0e3h,029h,0e5h,02bh,0e3h,029h,028h,0e5h	; 9e0e  +,,..,.+.).+.)(.
	defb 024h,024h,0e7h,0a5h,083h,002h,028h,0e3h,029h,02bh,02ch,02eh,030h,034h,035h,02ch	; 9e1e  $$....(.)+,.045,
	defb 02eh,030h,034h,035h,037h,038h,03ah,028h,029h,02bh,02ch,02eh,030h,034h,035h,02ch	; 9e2e  .04578:()+,.045,
	defb 02eh,030h,034h,035h,037h,038h,03ah,03ah,0ebh,038h,0e3h,037h,0e5h,03ch,024h,029h	; 9e3e  .04578::.8.7.<$)
	defb 02bh,0e3h,029h,028h,024h,02bh,02ch,02eh,030h,02eh,02ch,02bh,030h,024h,0e9h,0a5h	; 9e4e  +.)($+,.0.,+0$..
	defb 083h,007h,080h,0f0h,09dh,000h,0e1h,011h,0e3h,01dh,011h,01dh,011h,01dh,011h,01dh	; 9e5e  ................
	defb 018h,024h,018h,024h,011h,01dh,011h,01dh,011h,01dh,011h,01dh,011h,01dh,011h,01dh	; 9e6e  .$.$............
	defb 018h,024h,018h,024h,011h,01dh,011h,01dh,01bh,027h,01bh,027h,020h,02ch,020h,02ch	; 9e7e  .$.$.....'.' , ,
	defb 01bh,027h,01bh,027h,01dh,029h,01dh,029h,011h,01dh,011h,01dh,011h,01dh,011h,01dh	; 9e8e  .'.'.).)........
	defb 018h,024h,018h,024h,011h,01dh,011h,01dh,018h,01ch,018h,01ch,018h,01ch,018h,01ch	; 9e9e  .$.$............
	defb 01dh,020h,01dh,020h,01dh,020h,01dh,020h,018h,01ch,018h,01ch,018h,01ch,018h,01ch	; 9eae  . . . . ........
	defb 01dh,020h,01dh,020h,01dh,020h,01dh,020h,016h,022h,019h,025h,013h,01fh,018h,024h	; 9ebe  . . . . .".%...$
	defb 011h,01dh,014h,020h,016h,022h,013h,01dh,010h,01ch,010h,01ch,010h,01ch,010h,01ch	; 9ece  ... ."..........
	defb 011h,01dh,011h,01dh,01dh,01fh,020h,022h,080h,065h,09eh	; 9ede  ...... ".e.

; ----------------------------------------------------------------------
; DATOS sonido_0b: Sonido 0x0B, el juego no la pide: cabecera y canales
;   0x9ee9..0x9fcc  (227 bytes)
DATA_sonido_0b:
	defb 086h,034h,09fh,000h,001h,00fh,000h,000h,00fh,066h,000h,056h,09fh,003h,000h,001h	; 9ee9  .4.......f.V....
	defb 001h,00ch,000h,001h,00fh,066h,001h,056h,09fh,008h,000h,002h,001h,00dh,009h,000h	; 9ef9  .....f.V........
	defb 00fh,066h,002h,053h,09fh,003h,000h,003h,001h,00eh,009h,000h,00fh,066h,003h,06ch	; 9f09  .f.S.........f.l
	defb 09fh,00bh,000h,004h,001h,00bh,009h,000h,00fh,066h,004h,069h,09fh,00bh,000h,005h	; 9f19  .........f.i....
	defb 001h,00dh,009h,000h,003h,066h,005h,0b0h,09fh,00eh,000h,003h,000h,001h,00ch,018h	; 9f29  .....f..........
	defb 000h,00fh,066h,000h,056h,09fh,001h,001h,00bh,004h,000h,00fh,066h,001h,06ch,09fh	; 9f39  ..f.V.......f.l.
	defb 002h,001h,00ch,015h,000h,00fh,066h,002h,0b0h,09fh,000h,0deh,003h,025h,0e5h,025h	; 9f49  ......f......%.%
	defb 027h,0e7h,025h,0e5h,025h,027h,0e3h,02ch,029h,027h,025h,0e5h,000h,031h,000h,082h	; 9f59  '.%.%'.,)'%..1..
	defb 000h,0deh,005h,025h,0e1h,029h,02ch,029h,02ch,031h,02ch,031h,033h,036h,033h,036h	; 9f69  ...%.),),1,13636
	defb 03ah,036h,03ah,03fh,025h,029h,02ch,029h,02ch,031h,02ch,031h,03fh,03ah,036h,03ah	; 9f79  :6:?%),),1,1?:6:
	defb 036h,033h,036h,033h,020h,0e5h,000h,089h,018h,031h,0dfh,038h,03dh,08ah,0ffh,031h	; 9f89  6363 ....1.8=..1
	defb 038h,03dh,08ah,0feh,031h,038h,03dh,08ah,0feh,031h,038h,03dh,08ah,0feh,031h,038h	; 9f99  8=..18=..18=..18
	defb 03dh,08ah,0feh,031h,038h,03dh,082h,019h,0e3h,01dh,020h,01dh,01bh,020h,01eh,01bh	; 9fa9  =..18=.... .. ..
	defb 019h,01dh,020h,01dh,01bh,020h,01eh,01bh,019h,020h,014h,020h,019h,0e2h,01dh,020h	; 9fb9  .. .. ... . ...
	defb 025h,0e5h,082h	; 9fc9

; ----------------------------------------------------------------------
; DATOS sonido_0c: Sonido 0x0C, la fase hecha (m01:5FD3): cabecera y canales
;   0x9fcc..0xa11a  (334 bytes)
DATA_sonido_0c:
	defb 086h,017h,0a0h,000h,001h,00eh,000h,001h,00ch,066h,000h,038h,0a0h,008h,000h,001h	; 9fcc  .........f.8....
	defb 001h,00ch,000h,001h,018h,066h,001h,038h,0a0h,008h,000h,002h,001h,00eh,000h,001h	; 9fdc  .....f.8........
	defb 00ch,066h,002h,036h,0a0h,008h,000h,003h,001h,00eh,000h,001h,00ch,066h,003h,081h	; 9fec  .f.6.........f..
	defb 0a0h,008h,000h,004h,001h,00eh,009h,000h,000h,066h,004h,0cah,0a0h,00eh,000h,005h	; 9ffc  .........f......
	defb 001h,00eh,009h,000h,000h,066h,005h,0cah,0a0h,00fh,000h,003h,000h,001h,00ch,017h	; a00c  .....f..........
	defb 002h,00ch,066h,000h,038h,0a0h,001h,001h,00bh,017h,002h,00ch,066h,001h,081h,0a0h	; a01c  ..f.8.......f...
	defb 002h,001h,00ch,015h,000h,00ch,066h,002h,0cah,0a0h,097h,0fdh,031h,0dfh,038h,03dh	; a02c  ......f.....1.8=
	defb 000h,0e3h,000h,0e1h,031h,0dfh,038h,03dh,000h,0e3h,000h,0e1h,031h,0dfh,038h,03dh	; a03c  ....1.8=....1.8=
	defb 000h,0e1h,031h,0dfh,038h,03dh,000h,0e1h,031h,0dfh,038h,03dh,000h,0e1h,031h,0dfh	; a04c  ..1.8=..1.8=..1.
	defb 038h,03dh,000h,0e1h,03dh,03bh,038h,03bh,038h,037h,036h,034h,031h,038h,037h,031h	; a05c  8=..=.8.87641871
	defb 036h,034h,033h,031h,031h,034h,036h,038h,037h,036h,034h,03bh,0a5h,088h,00ch,0a5h	; a06c  64311468764.....
	defb 083h,007h,03dh,0e9h,082h,025h,0dfh,020h,019h,000h,0e3h,000h,0e1h,025h,0dfh,020h	; a07c  ..=..%. .....%.
	defb 019h,000h,0e3h,000h,0e1h,025h,0dfh,020h,019h,000h,0e1h,025h,0dfh,020h,019h,000h	; a08c  .....%. ...%. ..
	defb 0e1h,025h,0dfh,020h,019h,000h,0e1h,025h,0dfh,020h,019h,000h,0e1h,025h,028h,02ah	; a09c  .%. ...%. ...%(*
	defb 028h,02ch,02bh,02ah,028h,025h,028h,02ah,028h,02ch,02bh,02ah,028h,031h,02fh,02ch	; a0ac  (,+*(%(*(,+*(1/,
	defb 02fh,02ch,02bh,02ah,028h,0a5h,088h,00ch,0a5h,083h,007h,025h,0e9h,082h,019h,0e1h	; a0bc  /,+*(......%....
	defb 000h,0e3h,000h,0e1h,019h,000h,0e3h,000h,0e1h,019h,000h,019h,000h,019h,000h,019h	; a0cc  ................
	defb 000h,019h,01eh,01ch,019h,020h,01fh,01eh,01ch,019h,01eh,01ch,019h,020h,01fh,01eh	; a0dc  ..... ....... ..
	defb 01ch,019h,01ch,01eh,020h,01fh,01eh,020h,01ch,019h,0dfh,019h,019h,019h,019h,019h	; a0ec  .... .. ........
	defb 019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h	; a0fc  ................
	defb 019h,019h,019h,0e0h,019h,0a5h,088h,00ch,0a5h,083h,007h,019h,0e7h,082h	; a10c  ..............

; ----------------------------------------------------------------------
; DATOS sonido_0d: Sonido 0x0D, GAME OVER (m01:5EBA): cabecera y canales
;   0xa11a..0xa1e6  (204 bytes)
DATA_sonido_0d:
	defb 086h,065h,0a1h,000h,001h,00eh,000h,001h,00ah,066h,000h,088h,0a1h,005h,000h,001h	; a11a  .e.......f......
	defb 001h,00dh,000h,001h,00ah,066h,001h,084h,0a1h,005h,000h,002h,001h,00eh,000h,001h	; a12a  .....f..........
	defb 00ah,066h,002h,0a1h,0a1h,005h,000h,003h,001h,00dh,000h,001h,016h,066h,003h,0a1h	; a13a  .f...........f..
	defb 0a1h,001h,000h,004h,001h,00ch,000h,000h,0feh,066h,004h,0b8h,0a1h,00eh,000h,005h	; a14a  .........f......
	defb 001h,00dh,000h,000h,016h,066h,005h,0b8h,0a1h,00dh,000h,003h,000h,001h,00ch,002h	; a15a  .....f..........
	defb 007h,00ah,066h,000h,088h,0a1h,001h,001h,00ch,002h,007h,00ah,066h,001h,0a1h,0a1h	; a16a  ..f.........f...
	defb 002h,001h,00ch,002h,005h,00ah,066h,002h,0b8h,0a1h,000h,0e1h,097h,0fah,084h,004h	; a17a  ......f.........
	defb 031h,0e3h,030h,0e1h,02eh,0e3h,02ch,0e1h,02ah,0e3h,000h,0e1h,029h,0e3h,000h,0e5h	; a18a  1.0...,.*...)...
	defb 025h,0e3h,000h,0e1h,025h,0e3h,082h,030h,0e3h,02fh,0e1h,02dh,0e3h,02bh,0e1h,029h	; a19a  %...%..0./.-.+.)
	defb 0e3h,000h,0e1h,028h,0e3h,000h,0e5h,024h,0e3h,000h,0e1h,024h,0e3h,082h,022h,0e0h	; a1aa  ...(...$...$..".
	defb 025h,024h,000h,0e1h,021h,0e0h,024h,023h,000h,0e1h,01fh,0e0h,022h,021h,000h,0e1h	; a1ba  %$..!.$#...."!..
	defb 01dh,0e0h,020h,01fh,000h,0e1h,01ch,0e0h,01fh,01eh,000h,0e1h,01ah,0dfh,019h,018h	; a1ca  .. .............
	defb 017h,016h,015h,014h,013h,014h,013h,014h,013h,014h,013h,082h	; a1da  ............

; ----------------------------------------------------------------------
; DATOS sonido_0e: Sonido 0x0E (y 0x0F, que apunta aqui), el juego no los
;   pide: cabecera y canales
;   0xa1e6..0xa264  (126 bytes)
DATA_sonido_0e:
	defb 085h,025h,0a2h,008h,001h,00dh,000h,001h,005h,09bh,000h,042h,0a2h,007h,000h,009h	; a1e6  .%.........B....
	defb 001h,00dh,000h,001h,005h,09bh,001h,040h,0a2h,007h,000h,00ah,001h,00bh,000h,001h	; a1f6  .......@........
	defb 005h,09bh,002h,03ah,0a2h,007h,000h,00bh,001h,00dh,000h,001h,005h,09bh,003h,059h	; a206  ...:...........Y
	defb 0a2h,007h,000h,00ch,001h,00bh,000h,001h,005h,09bh,004h,056h,0a2h,007h,000h,002h	; a216  ...........V....
	defb 008h,061h,00dh,004h,002h,005h,09bh,000h,042h,0a2h,009h,041h,00dh,004h,002h,005h	; a226  .a......B..A....
	defb 09bh,001h,059h,0a2h,000h,0deh,005h,080h,042h,0a2h,097h,003h,084h,009h,099h,038h	; a236  ..Y.....B......8
	defb 0e0h,044h,0e3h,084h,000h,099h,038h,0e2h,03ch,03ah,038h,03ch,041h,03fh,0e9h,082h	; a246  .D....8.<:8<A?..
	defb 000h,0deh,005h,035h,0e4h,0e2h,035h,036h,036h,038h,038h,03ch,0e9h,082h	; a256  ...5..56688<..

; ----------------------------------------------------------------------
; DATOS sonido_10: Sonido 0x10, girar la pareja (m01:538D, 5605): cabecera y
;   canales
;   0xa264..0xa275  (17 bytes)
DATA_sonido_10:
	defb 001h,006h,001h,00dh,000h,000h,009h,000h,001h,06fh,0a2h,025h,0dfh,02ch,031h,038h	; a264  .........o.%.,18
	defb 082h	; a274

; ----------------------------------------------------------------------
; DATOS sonido_11: Sonido 0x11, la pareja se asienta (m01:544C); nombre hecho
;   (m01:61BB): cabecera y canales
;   0xa275..0xa285  (16 bytes)
DATA_sonido_11:
	defb 001h,006h,002h,00fh,004h,000h,000h,000h,001h,080h,0a2h,08eh,006h,025h,0e3h,082h	; a275  .............%..

; ----------------------------------------------------------------------
; DATOS sonido_12: Sonido 0x12, el tablero sube una fila (m01:6A30): cabecera
;   y canales
;   0xa285..0xa29c  (23 bytes)
DATA_sonido_12:
	defb 001h,006h,001h,00dh,004h,000h,000h,000h,001h,090h,0a2h,093h,080h,060h,035h,0dfh	; a285  .............`5.
	defb 03dh,044h,0e3h,095h,093h,0a2h,082h	; a295

; ----------------------------------------------------------------------
; DATOS sonido_13: Sonido 0x13, el agua llena una casilla (m01:5ADF, 6726):
;   cabecera y canales
;   0xa29c..0xa2ae  (18 bytes)
DATA_sonido_13:
	defb 001h,006h,002h,00dh,000h,000h,000h,000h,001h,0a7h,0a2h,08fh,015h,025h,0e9h,080h	; a29c  .............%..
	defb 0a9h,0a2h	; a2ac

; ----------------------------------------------------------------------
; DATOS sonido_14: Sonido 0x14, mover la pareja a un lado (m01:53BE, 53E0,
;   5625, 563A); un tramo del mapa (m01:649C); elegir (m01:42C7, 615F, 6174):
;   cabecera y canales
;   0xa2ae..0xa2c4  (22 bytes)
DATA_sonido_14:
	defb 001h,006h,001h,00ch,004h,000h,00ch,000h,001h,0b9h,0a2h,093h,084h,0a0h,094h,0c7h	; a2ae  ................
	defb 031h,0ebh,095h,0bch,0a2h,082h	; a2be

; ----------------------------------------------------------------------
; DATOS sonido_15: Sonido 0x15, lo de encima cae (m01:5C78): cabecera y
;   canales
;   0xa2c4..0xa2e5  (33 bytes)
DATA_sonido_15:
	defb 001h,006h,002h,00eh,000h,000h,000h,000h,001h,0cfh,0a2h,08dh,010h,004h,025h,0dfh	; a2c4  ..............%.
	defb 08fh,0feh,081h,010h,0d2h,0a2h,08fh,008h,093h,084h,0d0h,025h,0dfh,095h,0dfh,0a2h	; a2d4  ...........%....
	defb 082h	; a2e4

; ----------------------------------------------------------------------
; DATOS sonido_16: Sonido 0x16, sale una especial (m01:56BE): cabecera y
;   canales
;   0xa2e5..0xa2fd  (24 bytes)
DATA_sonido_16:
	defb 001h,006h,001h,00dh,009h,000h,00ch,000h,001h,0f0h,0a2h,093h,084h,040h,03dh,0dfh	; a2e5  .............@=.
	defb 041h,044h,089h,001h,095h,0f3h,0a2h,082h	; a2f5  AD......

; ----------------------------------------------------------------------
; DATOS sonido_17: Sonido 0x17, llega una pareja (m01:52AA), las tres
;   especiales (m01:66B8, 67D0, 68FA), la chica pequena salta y cae al
;   acabarse la partida (m01:5D61, 5DEC), una letra del nombre (m01:619E), los
;   fuegos del final (m01:6637): cabecera y canales
;   0xa2fd..0xa30f  (18 bytes)
DATA_sonido_17:
	defb 001h,006h,001h,00eh,000h,000h,000h,000h,001h,008h,0a3h,094h,002h,025h,0e3h,025h	; a2fd  .............%.%
	defb 0e7h,082h	; a30d

; ----------------------------------------------------------------------
; DATOS relleno_02: Ceros hasta el final del sector: aqui acaba lo que se
;   grabo
;   0xa30f..0xa400  (241 bytes)
DATA_relleno_02:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a30f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a31f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a32f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a33f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a34f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a35f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a36f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a37f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a38f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a39f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a3af  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a3bf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a3cf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a3df  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a3ef  ................
	defb 000h	; a3ff
