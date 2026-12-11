; ==========================================================================
; Gorby no Pipeline Daisakusen - Compile (1991) - MSX2 - disquete de 720 KB - modulo m01
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l5beah:	equ 0x05bea

; ======================================================================
; CODIGO 0x4000..0x41b2  (434 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  El juego: el unico modulo de codigo del disco (bloque 1)  =====
; prog:04A3 lo lee del bloque 1 (sectores 32-63) a 0x8000, lo copia a 0x4000 y salta aqui. Todo el juego vive
; aqui: creditos, titulo, tabla de records, partida, final y nombre. Los demas bloques son datos (graficos
; comprimidos que se vuelcan a la VRAM con m01:4BAE, y la musica del bloque 2, que se queda en 0x8000).
; ----------------------------------------------------------------------
arranque:		; La interrupcion propia en H.KEYI (pop af / jp m01:441A), pila en 0xD800, borra 0xC800-0xD7FF, records de fabrica, VDP, graficos de los creditos y de la partida, musica y creditos
	di			;4000   ; sin interrupciones
	ld hl,0c3f1h		;4001   ; H.KEYI = F1 C3 1A 44: pop af / jp 441Ah (la vuelta de la BIOS la quita la propia rutina)
	ld (0fd9ah),hl		;4004   ; 0xFD9A-0xFD9B
	ld hl,0441ah		;4007   ; su segunda mitad: el destino del jp
	ld (0fd9ch),hl		;400a   ; 0xFD9C-0xFD9D
	ld sp,0d800h		;400d   ; la pila
	ld a,001h		;4010   ; la paleta cambia cada cuadro (0xD406)
	ld (0d406h),a		;4012   ; 0xD406 = 1
	ld hl,0c800h		;4015   ; 0xC800-0xD7FF a cero: variables, bufer de sprites y objetos
	ld de,0c801h		;4018   ; 4 KB
	ld bc,00fffh		;401b
	ld (hl),000h		;401e   ; a cero
	ldir		;4020
	ld hl,043deh		;4022   ; los records de fabrica (m01:43DE) a 0xC81F
	ld de,0c81fh		;4025   ; a la tabla
	ld bc,0003ch		;4028   ; 60 bytes
	ldir		;402b
	call pon_vdp		;402d   ; el VDP en SCREEN 5 (m01:4698)
	ld a,01fh		;4030   ; se ve la pagina 0
	ld (0d4d2h),a		;4032   ; R2
	call borra_vram		;4035   ; borra la VRAM entera (HMMV, m01:471A)
	call teclas_a_cero		;4038   ; nada pulsado
	ld a,002h		;403b   ; la paleta cambia cada 2 cuadros en los fundidos
	ld (0d40dh),a		;403d   ; 0xD40D = 2
	ld a,001h		;4040   ; 0xD406 = 1
	ld (0d406h),a		;4042
	ld a,008h		;4045   ; bloque 9 (A + 1) a la pagina 0: los creditos
	ld d,000h		;4047   ; a la pagina 0
	call grafico_a_pagina		;4049   ; m01:4B4B: A = 8, D = 0
	call sprites_fuera		;404c   ; los sprites fuera
	call paleta_negra		;404f   ; paleta a negro
	call int_si		;4052   ; interrupcion de cuadro encendida
	call pantalla_si		;4055   ; pantalla encendida
	ld hl,04f0ah		;4058   ; fundido a la paleta de los creditos (m01:4F0A)
	call fundido_a		;405b   ; fundido desde negro (m01:47EF)
	ld a,003h		;405e   ; bloque 4 a la pagina 1: el titulo
	ld d,001h		;4060   ; a la pagina 1
	call grafico_a_pagina		;4062   ; m01:4B4B: A = 3, D = 1
	ld a,004h		;4065   ; bloque 5 a la pagina 2: el mapa de Eurasia (la fase hecha y el final)
	ld d,002h		;4067   ; a la pagina 2
	call grafico_a_pagina		;4069   ; A = 4, D = 2
	ld a,005h		;406c   ; bloque 6 a la pagina 3: la tabla de records
	ld d,003h		;406e   ; a la pagina 3
	call grafico_a_pagina		;4070   ; A = 5, D = 3
	ld a,007h		;4073   ; bloque 8 a 0x6000 de la pagina 0 (debajo de lo visible)
	call grafico_a_6000		;4075   ; m01:4B6D
	call bloque7_abajo		;4078   ; bloque 7 a las lineas 192-255 de las paginas 1-3: la chica, las letras, la chica pequena, las piezas y los patrones de los fuegos (m01:4B85)
	call fundido_negro		;407b   ; fundido a negro
	ld a,03fh		;407e   ; se ve la pagina 1 (el titulo)
	ld (0d4d2h),a		;4080   ; R2
	ld hl,04eaah		;4083   ; la paleta del titulo (m01:4EAA)
	call fundido_a		;4086   ; fundido desde negro
	ld a,002h		;4089   ; bloque 3 a la pagina 0: la pantalla de la partida (encima de los creditos)
	ld d,000h		;408b   ; a la pagina 0
	call grafico_a_pagina		;408d   ; A = 2, D = 0
	call lee_musica		;4090   ; el bloque 2 en 0x8000: la musica, que se queda ahi
	call pon_sonido		;4093   ; el sonido: chips y la musica de 0x8000 (m01:4A48)
	ld a,001h		;4096   ; la musica avanza en cada interrupcion
	ld (0d40ch),a		;4098   ; 0xD40C = 1
	jp musica_titulo		;409b   ; y salta a la musica del titulo
titulo:		; Otra vez el titulo (tras la partida o la tabla): sprites fuera, pagina 1 con su paleta
	call sprites_fuera		;409e
	ld a,03fh		;40a1   ; se ve la pagina 1
	ld (0d4d2h),a		;40a3
	call paleta_negra		;40a6   ; paleta a negro
	call int_si		;40a9
	call pantalla_si		;40ac
	ld hl,04eaah		;40af   ; fundido a la paleta del titulo
	call fundido_a		;40b2
musica_titulo:		; La musica 1 y espera a que se pulse espacio o SHIFT (m01:4C99); luego la tabla de records
	ld a,001h		;40b5   ; la musica 1: la del titulo
	call suena		;40b7
	call espera_boton		;40ba   ; espera espacio o SHIFT
	call funde_musica		;40bd   ; funde la musica
	call fundido_negro		;40c0   ; y la pantalla
	call calla		;40c3   ; silencio
	jp tabla_records		;40c6   ; a la tabla de records
partida:		; EMPIEZA LA PARTIDA (desde la tabla, con el nivel elegido en 0xC80B): puntos a 0, primera fase, y el bucle
	ld a,01fh		;40c9   ; se ve la pagina 0
	ld (0d4d2h),a		;40cb
	call puntos_a_cero		;40ce
fase_siguiente:		; (desde m01:6519, tras la fase 9) el nivel siguiente desde la fase 1
	call primera_fase		;40d1
fase:		; (desde m01:64D7) monta la fase 0xC80C y el bucle
	call monta_fase		;40d4
bucle:		; EL BUCLE DE LA PARTIDA: espera el cuadro, la pausa con STOP (m01:4E81), los 32 objetos y los sprites
	ld a,001h		;40d7   ; los sprites se mandan en la interrupcion
	ld (0c863h),a		;40d9
	call espera_cuadro		;40dc   ; un cuadro
	call pausa		;40df   ; STOP: la pausa
	ld hl,0cc00h		;40e2   ; el bufer de sprites desde el principio
	ld (0c800h),hl		;40e5
	call teclas_repite		;40e8   ; las teclas
	call objetos		;40eb   ; y los 32 objetos
	jr bucle		;40ee
puntos_a_cero:		; Puntos, contador de piezas hasta la especial (20) y la cuenta de visitas a 0; la caja del marcador (m01:667F)
	xor a			;40f0   ; el estado de la partida (0xC80A) a 0
	ld (0c80ah),a		;40f1
	ld hl,00000h		;40f4   ; los puntos (BCD, 0xC80E-0xC811) a 0
	ld (0c80eh),hl		;40f7
	ld (0c810h),hl		;40fa
	ld hl,00014h		;40fd   ; 20 parejas hasta la primera especial (0xC818) y la cuenta (0xC81A)
	ld (0c818h),hl		;4100
	ld (0c81ah),hl		;4103
	xor a			;4106   ; la especial que toca (0xC81C) y las visitas (0xC814)
	ld (0c81ch),a		;4107
	ld (0c814h),a		;410a
	jp caja_marcador		;410d
primera_fase:		; Fase 1 y el mapa sin tuberia (m01:65D1)
	ld a,001h		;4110   ; 0xC80C = 1: la fase 1
	ld (0c80ch),a		;4112
	call borra_tramos		;4115
	ret			;4118
monta_fase:		; Los patrones de los sprites de nuevo (m01:65EF), los 32 objetos; pone la pareja (0), la caja de la siguiente (1), el agua (2), la chica pequena (3, tipo 8) y la chica de las banderas (5, tipo 0x0B); velocidad y tuberias de la fase y el nivel (m01:41B2/41D6), el tablero, GET READY, 60 cuadros y la musica de la fase
	call patrones_sprites		;4119   ; los patrones de los sprites como vienen del disco
	call sprites_fuera		;411c   ; sprites fuera
	call objetos_a_cero		;411f   ; los objetos a cero
	xor a			;4122   ; sin baile
	ld (0c815h),a		;4123   ; 0xC815 = 0
	ld a,001h		;4126   ; el objeto 0 (0xD000): la pareja nueva (tipo 1)
	ld (0d000h),a		;4128   ; tipo 1
	ld a,007h		;412b   ; el 1 (0xD020): la caja de la siguiente (tipo 7), con su primera pareja
	ld (0d020h),a		;412d   ; (el objeto 1)
	ld ix,0d020h		;4130   ; su primera pareja
	call saca_pareja		;4134   ; saca la primera
	ld a,006h		;4137   ; el 2 (0xD040): el agua (tipo 6)
	ld (0d040h),a		;4139   ; (el objeto 2)
	ld a,008h		;413c   ; el 3 (0xD060): la chica pequena (tipo 8)
	ld (0d060h),a		;413e   ; (el objeto 3)
	ld a,00bh		;4141   ; el 5 (0xD0A0): la chica de las banderas (tipo 0x0B)
	ld (0d0a0h),a		;4143   ; (el objeto 5)
	ld a,(0c80ch)		;4146   ; 0xC80C: la fase (1-9); cada una 4 bytes en m01:41B2
	dec a			;4149   ; (fase - 1) x 4
	rla			;414a   ; x 4
	rla			;414b
	and 0fch		;414c
	ld l,a			;414e   ; en la tabla de fases
	ld h,000h		;414f
	ld bc,041b2h		;4151   ; la tabla de fases
	add hl,bc			;4154
	ld b,(hl)			;4155   ; B: la velocidad de la fase
	ex de,hl			;4156   ; HL <-> DE: DE apunta a la fase
	ld a,(0c80bh)		;4157   ; 0xC80B: el nivel (1-10); 4 bytes cada uno en m01:41D6
	dec a			;415a   ; (nivel - 1) x 4
	rla			;415b   ; x 4
	rla			;415c
	ld l,a			;415d
	ld h,000h		;415e
	ld a,b			;4160   ; A = la velocidad de la fase
	ld bc,041d6h		;4161   ; en la tabla de niveles
	add hl,bc			;4164   ; en la tabla de niveles
	add a,(hl)			;4165   ; + la del nivel
	ld (0c802h),a		;4166   ; la velocidad de caida: la de la fase mas la del nivel
	inc hl			;4169   ; el byte siguiente del nivel
	ld a,(hl)			;416a   ; las tuberias
	ld (0c80dh),a		;416b   ; las tuberias que hay que hacer en la fase (PIPES)
	ex de,hl			;416e   ; vuelve a la fase
	inc hl			;416f   ; sus dos bytes de bocas (alto primero)
	ld d,(hl)			;4170   ; 0xC812 = (D, E): las salidas de la fase
	inc hl			;4171   ; el byte bajo
	ld e,(hl)			;4172
	ex de,hl			;4173   ; HL = las bocas
	ld (0c812h),hl		;4174   ; las salidas de los dos lados de la fase (16 bits, una por fila)
	call pon_tablero		;4177   ; el tablero (m01:57C1) y su dibujo
	call pinta_tablero		;417a   ; el tablero pintado
	call pinta_derecha		;417d   ; las bocas de la derecha
	call pinta_izquierda		;4180   ; y las de la izquierda
	xor a			;4183   ; la chica en la postura 0
	call chica_postura		;4184   ; la chica en su sitio
	call sprites_si		;4187   ; sprites a la vista
	ld hl,04e1dh		;418a   ; GET READY
	call cartel		;418d   ; el cartel
	call pinta_fase		;4190   ; el marcador: fase, nivel, tuberias y puntos
	call pinta_nivel		;4193   ; LEVEL
	call pinta_tuberias		;4196   ; PIPES
	call pinta_puntos		;4199   ; SCORE
	ld hl,04eeah		;419c   ; fundido a la paleta de la partida
	call fundido_a		;419f   ; fundido
	ld b,03ch		;41a2   ; 60 cuadros
	call espera		;41a4   ; un segundo
	call pinta_tablero		;41a7   ; el tablero otra vez (borra el cartel)
	ld a,(0c80ch)		;41aa   ; la musica de la fase: 0xC80C + 1
	inc a			;41ad   ; + 1: la musica 2-10 (una por fase)
	call suena		;41ae   ; la musica de la fase: la 2 en la fase 1, la 3 en la 2...
	ret			;41b1

; ----------------------------------------------------------------------
; DATOS fases: Las 9 fases, 4 bytes: velocidad base, las salidas de la fase
;   (16 bits: bit 15 la fila de arriba; m01:57C1) y 0
;   0x41b2..0x41d6  (36 bytes)
DATA_fases:
	defb 008h,0ffh,0f0h,000h,00bh,0feh,0f0h,000h,00eh,0eeh,0f0h,000h,011h,0eeh,0d0h,000h	; 41b2  ................
	defb 014h,0eah,0d0h,000h,017h,0aah,0d0h,000h,01ah,0aah,0a0h,000h,01dh,092h,090h,000h	; 41c2  ................
	defb 020h,088h,090h,000h	; 41d2

; ----------------------------------------------------------------------
; DATOS niveles: Los 10 niveles, 4 bytes: lo que se suma a la velocidad, las
;   tuberias que pide cada fase y dos ceros. No hay nivel 11 (m01:6525 no pone
;   tope): leeria el codigo de m01:41FE
;   0x41d6..0x41fe  (40 bytes)
DATA_niveles:
	defb 000h,002h,000h,000h,008h,002h,000h,000h,008h,002h,000h,000h,010h,003h,000h,000h	; 41d6  ................
	defb 010h,003h,000h,000h,018h,003h,000h,000h,020h,004h,000h,000h,028h,004h,000h,000h	; 41e6  ........ ...(...
	defb 028h,004h,000h,000h,030h,005h,000h,000h	; 41f6  (...0...

; ======================================================================
; CODIGO 0x41fe..0x4305  (263 bytes)
; ======================================================================


tabla_records:		; LA TABLA DE RECORDS: puntos, nombres, fase-nivel y nombres de los cinco; elige el nivel de salida (1, 3, 5, 7) y espera 1200 cuadros
	call fundido_negro		;41fe   ; fundido a negro
	ld a,07fh		;4201   ; se ve la pagina 3: la tabla
	ld (0d4d2h),a		;4203
	ld b,005h		;4206   ; cinco filas
	ld de,0c81fh		;4208
	ld hl,00330h		;420b   ; la fila 0x30, columna 0
L_420E:
	push bc			;420e   ; los cinco puntos de 0xC81F (4 bytes BCD), en 0x30 + 16 por fila
	push de			;420f   ; guarda
	push hl			;4210
	ld hl,04305h		;4211   ; la orden de las cifras de los puntos
	ld de,0d411h		;4214   ; a los parametros
	ld bc,0000eh		;4217   ; 14 bytes
	ldir		;421a
	pop hl			;421c
	pop de			;421d
	ld (0d417h),hl		;421e   ; la columna (0x30) y la fila
	push de			;4221   ; guarda
	push hl			;4222
	call L_6315		;4223   ; los 4 bytes BCD (m01:6315)
	pop hl			;4226   ; recupera
	pop de			;4227
	pop bc			;4228   ; B
	ld a,l			;4229   ; la fila siguiente: 16 lineas mas abajo
	add a,010h		;422a   ; 16 lineas mas abajo
	ld l,a			;422c   ; la fila
	inc de			;422d   ; 4 bytes por record
	inc de			;422e   ; el record siguiente
	inc de			;422f
	inc de			;4230
	djnz L_420E		;4231   ; cinco
	ld de,0c833h		;4233   ; los nombres de los puntos
	ld b,005h		;4236   ; cinco
	ld c,030h		;4238   ; la fila 0x30
L_423A:
	push de			;423a   ; los nombres de 0xC833 (3 letras)
	push bc			;423b
	ld b,074h		;423c   ; en la columna 0x74
	call escribe_nombre		;423e
	pop bc			;4241
	pop de			;4242
	ld a,c			;4243
	add a,010h		;4244
	ld c,a			;4246
	inc de			;4247
	inc de			;4248
	inc de			;4249
	djnz L_423A		;424a
	ld b,005h		;424c   ; la fase-nivel
	ld de,0c842h		;424e
	ld hl,00330h		;4251
L_4254:
	push bc			;4254   ; cinco filas
	push de			;4255   ; (DE: los records)
	push hl			;4256
	ld hl,04313h		;4257   ; la orden de las cifras
	ld de,0d411h		;425a   ; a los parametros
	ld bc,0000eh		;425d
	ldir		;4260   ; los 14 bytes
	pop hl			;4262
	pop de			;4263
	ld (0d417h),hl		;4264   ; la columna 0x30, la fila L
	push de			;4267   ; guarda DE y HL
	push hl			;4268
	ld a,(de)			;4269   ; el nivel
	call pinta_2cifras		;426a   ; el nivel (dos cifras, m01:6279)
	pop hl			;426d   ; la fase
	pop de			;426e   ; DE
	inc de			;426f   ; al byte de la fase
	push de			;4270   ; en la columna 0xB8
	push hl			;4271
	ld a,0b8h		;4272   ; la fase, en la columna 0xB8
	ld (0d415h),a		;4274   ; DX
	ld a,(de)			;4277   ; la fase
	call L_62BD		;4278   ; una cifra
	pop hl			;427b   ; recupera
	pop de			;427c
	pop bc			;427d
	ld a,l			;427e   ; la fila siguiente
	add a,010h		;427f   ; 16 lineas
	ld l,a			;4281   ; la fila
	inc de			;4282   ; el siguiente record
	djnz L_4254		;4283   ; los cinco
	ld de,0c84ch		;4285   ; los nombres de la fase
	ld b,005h		;4288   ; cinco
	ld c,030h		;428a   ; columna 0x30
L_428C:
	push de			;428c   ; los nombres de 0xC84C
	push bc			;428d
	ld b,0cch		;428e   ; en la columna 0xCC
	call escribe_nombre		;4290
	pop bc			;4293
	pop de			;4294
	ld a,c			;4295
	add a,010h		;4296
	ld c,a			;4298
	inc de			;4299
	inc de			;429a
	inc de			;429b
	djnz L_428C		;429c
	call pon_marca		;429e   ; la marca en el nivel elegido
	ld hl,04eeah		;42a1   ; fundido a la paleta de la tabla
	call fundido_a		;42a4
	ld bc,004b0h		;42a7   ; 1200 cuadros (20 s a 60 Hz) y vuelve al titulo
L_42AA:
	push bc			;42aa
	call espera_cuadro		;42ab   ; un cuadro
	call teclas_repite		;42ae   ; las teclas
	call tabla_teclas		;42b1   ; cursores o boton
	pop bc			;42b4
	dec bc			;42b5
	ld a,b			;42b6
	or c			;42b7
	jr nz,L_42AA		;42b8
	ld sp,0d800h		;42ba   ; al acabar, el titulo
	jp titulo		;42bd
tabla_teclas:		; Cursores: mueve la marca del nivel (m01:4321); espacio o SHIFT: el nivel 1, 3, 5 o 7 y a la partida
	ld a,(0d402h)		;42c0   ; un cursor (bits 0-3)
	and 00fh		;42c3
	jr z,L_42E9		;42c5
	ld a,014h		;42c7   ; sonido 0x14
	call suena		;42c9
	call borra_marca		;42cc   ; borra la marca
	ld a,(0d403h)		;42cf   ; la direccion / 2 (0-3: arriba, derecha, abajo, izquierda... por m01:4917)
	rra			;42d2
	and 007h		;42d3
	ld l,a			;42d5
	ld h,000h		;42d6
	ld bc,04321h		;42d8
	add hl,bc			;42db
	ld b,(hl)			;42dc
	ld a,(0c85bh)		;42dd   ; lo que se mueve la marca (0-3: nivel 1, 3, 5, 7)
	add a,b			;42e0
	and 003h		;42e1
	ld (0c85bh),a		;42e3
	jp pon_marca		;42e6   ; y la pinta
L_42E9:
	ld a,(0d402h)		;42e9   ; espacio o SHIFT
	and 030h		;42ec
	ret z			;42ee
	call borra_marca		;42ef   ; borra la marca
	ld a,(0c85bh)		;42f2   ; el nivel: marca x 2 + 1 (1, 3, 5, 7)
	rla			;42f5
	and 006h		;42f6
	inc a			;42f8
	ld (0c80bh),a		;42f9
	call fundido_negro		;42fc   ; fundido a negro
	ld sp,0d800h		;42ff
	jp partida		;4302   ; y la partida

; ----------------------------------------------------------------------
; DATOS orden_puntos: Orden HMMM del VDP para las cifras de los puntos (14
;   bytes de R32-R45)
;   0x4305..0x4313  (14 bytes)
DATA_orden_puntos:
	defb 000h,000h,0d0h,002h,020h,000h,030h,003h,008h,000h,010h,000h,000h,000h	; 4305  .... .0.......

; ----------------------------------------------------------------------
; DATOS orden_fase: Lo mismo para las cifras de fase y nivel
;   0x4313..0x4321  (14 bytes)
DATA_4313:
	defb 000h,000h,0d0h,002h,0a0h,000h,030h,003h,008h,000h,010h,000h,000h,000h	; 4313  ......0.......

; ----------------------------------------------------------------------
; DATOS mueve_marca: Lo que suma cada direccion (0xD403 / 2) a la marca del
;   nivel (0-3)
;   0x4321..0x4329  (8 bytes)
DATA_mueve_marca:
	defb 001h,001h,002h,0ffh,0ffh,0ffh,002h,001h	; 4321  ........

; ======================================================================
; CODIGO 0x4329..0x4360  (55 bytes)
; ======================================================================


escribe_nombre:		; Las 3 letras de DE en la fila C, columna B (HMMM desde la fuente de la pagina 3, linea 0x2C0)
	push de			;4329   ; la orden de una letra
	push bc			;432a
	ld hl,04360h		;432b
	ld de,0d411h		;432e
	ld bc,0000eh		;4331
	ldir		;4334
	pop bc			;4336
	ld a,b			;4337   ; en la columna B
	ld (0d415h),a		;4338
	ld a,c			;433b   ; y la fila C
	ld (0d417h),a		;433c
	pop de			;433f
	ld b,003h		;4340   ; tres letras
L_4342:
	push bc			;4342
	ld a,(de)			;4343   ; la letra x 8: su columna en la fuente
	inc de			;4344
	push de			;4345
	rla			;4346
	rla			;4347
	rla			;4348
	and 0f8h		;4349
	ld (0d411h),a		;434b
	ld a,0d0h		;434e   ; HMMM
	call orden_vdp		;4350
	pop de			;4353
	pop bc			;4354
	ld a,(0d415h)		;4355   ; la siguiente, 8 puntos a la derecha
	add a,008h		;4358
	ld (0d415h),a		;435a
	djnz L_4342		;435d
	ret			;435f

; ----------------------------------------------------------------------
; DATOS orden_letra: La orden HMMM de una letra (8 x 16)
;   0x4360..0x436e  (14 bytes)
DATA_orden_letra:
	defb 000h,000h,0c0h,002h,000h,000h,030h,003h,008h,000h,010h,000h,000h,000h	; 4360  ......0.......

; ======================================================================
; CODIGO 0x436e..0x4394  (38 bytes)
; ======================================================================


pon_marca:		; La marca del nivel elegido (rombo) en su sitio (m01:43A2)
	ld hl,04394h		;436e   ; la orden de la marca
	ld de,0d411h		;4371
	ld bc,0000eh		;4374
	ldir		;4377
	ld a,(0c85bh)		;4379   ; la marca elegida (0-3) x 2: su sitio en m01:43A2
	rla			;437c
	and 006h		;437d
	ld l,a			;437f
	ld h,000h		;4380
	ld bc,043a2h		;4382
	add hl,bc			;4385
	ld a,(hl)			;4386
	ld (0d415h),a		;4387
	inc hl			;438a
	ld a,(hl)			;438b
	ld (0d417h),a		;438c
	ld a,0d0h		;438f   ; HMMM
	jp orden_vdp		;4391

; ----------------------------------------------------------------------
; DATOS orden_marca: HMMM de la marca
;   0x4394..0x43a2  (14 bytes)
DATA_orden_marca:
	defb 0a0h,000h,0d0h,002h,000h,000h,000h,003h,008h,000h,008h,000h,000h,000h	; 4394  ..............

; ----------------------------------------------------------------------
; DATOS sitios_marca: Los cuatro sitios (x, y) de la marca: nivel 1, 3, 5 y 7
;   0x43a2..0x43aa  (8 bytes)
DATA_sitios_marca:
	defb 030h,09ch,088h,09ch,030h,0ach,088h,0ach	; 43a2  0...0...

; ======================================================================
; CODIGO 0x43aa..0x43d0  (38 bytes)
; ======================================================================


borra_marca:		; Borra la marca (HMMV con el color 0)
	ld hl,043d0h		;43aa   ; la orden HMMV de borrar
	ld de,0d411h		;43ad   ; a los parametros
	ld bc,0000eh		;43b0
	ldir		;43b3
	ld a,(0c85bh)		;43b5   ; la marca
	rla			;43b8
	and 006h		;43b9
	ld l,a			;43bb
	ld h,000h		;43bc
	ld bc,043a2h		;43be   ; los sitios
	add hl,bc			;43c1
	ld a,(hl)			;43c2
	ld (0d415h),a		;43c3   ; DX
	inc hl			;43c6
	ld a,(hl)			;43c7
	ld (0d417h),a		;43c8   ; DY
	ld a,0c0h		;43cb   ; HMMV
	jp orden_vdp		;43cd

; ----------------------------------------------------------------------
; DATOS orden_borra: HMMV de 8 x 8
;   0x43d0..0x43de  (14 bytes)
DATA_orden_borra:
	defb 000h,000h,000h,000h,000h,000h,000h,003h,008h,000h,008h,000h,0ffh,000h	; 43d0  ..............

; ----------------------------------------------------------------------
; DATOS records_fabrica: Los records de fabrica (60 bytes a 0xC81F): 500000,
;   400000, 300000, 200000, 100000; sus nombres, fase-nivel y nombres
;   0x43de..0x441a  (60 bytes)
DATA_records_fabrica:
	defb 000h,005h,000h,000h,000h,004h,000h,000h,000h,003h,000h,000h,000h,002h,000h,000h	; 43de  ................
	defb 000h,001h,000h,000h,000h,00ah,001h,013h,000h,00ah,00ch,014h,014h,00ch,00eh,00eh	; 43ee  ................
	defb 00dh,00eh,00fh,005h,005h,005h,001h,003h,005h,003h,001h,001h,005h,00dh,00eh,00fh	; 43fe  ................
	defb 00ch,00eh,00eh,00ch,014h,014h,013h,000h,00ah,000h,00ah,001h	; 440e  ............

; ======================================================================
; CODIGO 0x441a..0x46db  (705 bytes)
; ======================================================================


interrupcion:		; LA INTERRUPCION (H.KEYI): si es la de linea no hace nada; en la de cuadro pone la pagina de 0xD4D2, cuenta cuadros (0xD404, 0xD405), R5, paleta, sprites y un paso de la musica
	di			;441a   ; di; S#0 por defecto
	ld bc,(00007h)		;441b
	inc c			;441f
	in a,(c)		;4420   ; bit 7 (F): interrupcion de cuadro
	or a			;4422
	jp m,L_444D		;4423
	ld a,001h		;4426
	ld de,08f00h		;4428
	out (c),a		;442b
	out (c),d		;442d
	in a,(c)		;442f
	out (c),e		;4431
	out (c),d		;4433
	and 001h		;4435
	jp nz,L_444A		;4437
L_443A:
	pop ix		;443a   ; desapila lo que apilo la BIOS y vuelve con ei: la BIOS no sigue
	pop iy		;443c   ; iy
	pop af			;443e   ; af, bc, de y hl
	pop bc			;443f
	pop de			;4440
	pop hl			;4441
	ex af,af'			;4442   ; y los alternativos
	exx			;4443
	pop af			;4444
	pop bc			;4445
	pop de			;4446
	pop hl			;4447
	ei			;4448   ; vuelve al programa
	ret			;4449
L_444A:
	jp L_443A		;444a
L_444D:
	xor a			;444d   ; R15 = 0
	out (c),a		;444e   ; R15 = 0 (a S#0)
	ld a,08fh		;4450   ; (R15)
	out (c),a		;4452   ; R2: la pagina que se ve (0xD4D2)
	ld a,(0d4d2h)		;4454   ; la pagina
	out (c),a		;4457   ; al R2
	ld a,082h		;4459
	out (c),a		;445b
	ld hl,0d404h		;445d   ; los dos contadores de cuadros
	inc (hl)			;4460   ; 0xD404 + 1
	ld hl,0d405h		;4461   ; 0xD405 + 1
	inc (hl)			;4464   ; R5: la tabla de atributos de sprites en 0x7A00 o 0x7E00 segun 0xD409
	ld a,(0d409h)		;4465
	rla			;4468   ; el bit 2 al 3
	and 008h		;4469
	xor 008h		;446b   ; la paleta nueva si la hay (m01:449B)
	or 0f7h		;446d   ; 0xF7 o 0xFF
	out (c),a		;446f   ; al R5
	ld a,085h		;4471   ; los sprites del bufer de 0xCC00 (m01:4C0A)
	out (c),a		;4473
	call paleta_si_hay		;4475
	ld a,(0c863h)		;4478   ; los sprites
	and a			;447b   ; la musica (m01:4A83)
	call nz,sprites_al_vdp		;447c   ; si hay
	ld a,(0d40ch)		;447f   ; la musica
	or a			;4482
	call nz,sonido_cuadro		;4483   ; si suena
	jp L_443A		;4486   ; desapila y vuelve
espera_cuadro:		; Espera a la interrupcion siguiente (cambia 0xD405)
	push af			;4489
	push hl			;448a
	ld hl,0d405h		;448b   ; 0xD405 lo sube la interrupcion
	ld a,(hl)			;448e
L_448F:
	cp (hl)			;448f
	jr z,L_448F		;4490
	pop hl			;4492
	pop af			;4493
	ret			;4494
espera:		; B cuadros
	call espera_cuadro		;4495
	djnz espera		;4498
	ret			;449a
paleta_si_hay:		; Si 0xD40E: los 16 colores de 0xD422 al VDP (R16 y puerto 2)
	ld a,(0d40eh)		;449b
	or a			;449e   ; nada nuevo
	ret z			;449f
	xor a			;44a0
	ld (0d40eh),a		;44a1
	xor a			;44a4   ; R16 = 0: la paleta desde el color 0
	out (c),a		;44a5
	ld a,090h		;44a7
	out (c),a		;44a9
	inc c			;44ab
	ld hl,0d422h		;44ac   ; 32 bytes al puerto 2
	ld b,020h		;44af
	otir		;44b1
	dec c			;44b3
	ret			;44b4
pantalla_si:		; Pantalla encendida (R1 bit 6)
	call pantalla_enciende		;44b5
	jr sprites_si		;44b8
sin_uso_apaga_y_sprites:		; Nadie la llama: pantalla apagada y sprites encendidos
	call pantalla_apaga		;44ba
	jr sprites_no		;44bd
pantalla_enciende:		; R1 con el bit 6 (BL)
	ld a,(0f3e0h)		;44bf   ; la copia de R1 de la BIOS (RG1SAV)
	or 040h		;44c2
	jr pon_r1		;44c4
pantalla_apaga:		; R1 sin el bit 6; solo la llama m01:44BA, que nadie llama
	ld a,(0f3e0h)		;44c6
	and 0bfh		;44c9
	jr pon_r1		;44cb
sprites_si:		; R8 sin el bit 1 (SPD): se ven los sprites
	ld a,(0ffe7h)		;44cd   ; la copia de R8 (RG8SAV)
	and 0fdh		;44d0
	jr pon_r8		;44d2
sprites_no:		; R8 con el bit 1: no se ven los sprites
	ld a,(0ffe7h)		;44d4
	or 002h		;44d7
	jr pon_r8		;44d9
int_no:		; R1 sin el bit 5 (IE0): sin interrupcion de cuadro (mientras se habla con el programa residente)
	jp L_44E1		;44db   ; (dos jp seguidos: el de ahora y el que pone bien la bandera de abajo)
int_si:		; R1 con el bit 5
	jp L_44E8		;44de
L_44E1:
	ld a,(0f3e0h)		;44e1   ; R1 sin IE0
	and 0dfh		;44e4
	jr pon_r1		;44e6
L_44E8:
	ld a,(0f3e0h)		;44e8   ; R1 con IE0
	or 020h		;44eb
	jr pon_r1		;44ed
sin_uso_r0_menos:		; Nadie la llama: R0 sin el bit 4 (IE1)
	ld a,(0f3dfh)		;44ef   ; RG0SAV
	and 0efh		;44f2
	jr L_44FF		;44f4
sin_uso_r0_mas:		; Nadie la llama: R0 con el bit 4
	ld a,(0f3dfh)		;44f6
	or 010h		;44f9
	ld c,000h		;44fb
	jr L_44FF		;44fd
L_44FF:
	ld (0f3dfh),a		;44ff   ; la copia de R0 (RG0SAV)
	ld bc,(00007h)		;4502   ; el puerto de registros
	inc c			;4506
	ld b,080h		;4507   ; al R0
	di			;4509
	out (c),a		;450a   ; valor y registro
	out (c),b		;450c
	ei			;450e
	ret			;450f
pon_r1:		; A a R1 y a su copia (0xF3E0)
	ld (0f3e0h),a		;4510   ; la copia
	ld bc,(00007h)		;4513   ; el puerto del VDP de la BIOS (0x0007) + 1: el de registros
	inc c			;4517
	ld b,081h		;4518   ; al R1
	di			;451a
	out (c),a		;451b
	out (c),b		;451d
	ei			;451f
	ret			;4520
pon_r8:		; A a R8 y a su copia (0xFFE7)
	ld (0ffe7h),a		;4521
	ld bc,(00007h)		;4524
	inc c			;4528
	ld b,088h		;4529   ; al R8
	di			;452b
	out (c),a		;452c
	out (c),b		;452e
	ei			;4530
	ret			;4531
sin_uso_pon_registro:		; Nadie la llama: A al registro C del VDP, sin interrupciones
	di			;4532
	call pon_registro_vdp		;4533
	ei			;4536
	ret			;4537
pon_registro_vdp:		; (solo desde m01:4532) A al registro C
	ld a,b			;4538
	set 7,c		;4539   ; 0x80 + el numero de registro
	ld b,c			;453b
	push af			;453c
	ld a,(00007h)		;453d   ; el puerto de la BIOS + 1
	ld c,a			;4540
	pop af			;4541
	inc c			;4542
	out (c),a		;4543   ; el valor
L_4545:
	out (c),b		;4545
	ret			;4547
sin_uso_vpoke:		; Nadie la llama: A a la VRAM en HL
	push bc			;4548
	ld b,a			;4549   ; B = el byte
	call vram_escribe		;454a   ; la direccion
	out (c),b		;454d   ; el byte a la VRAM
	ld a,b			;454f
	pop bc			;4550
	ret			;4551
vram_escribe:		; La direccion HL de la VRAM (con el bit 16 de 0xD4D7) para escribir, sin interrupciones
	di			;4552
	call vram_escribe_di		;4553
	ei			;4556
	ret			;4557
vram_escribe_di:		; Lo mismo, con las interrupciones como esten; C queda en el puerto de datos
	ld a,(00007h)		;4558   ; el puerto de registros
	ld c,a			;455b
	inc c			;455c
	ld a,h			;455d   ; los bits 14-15 de HL
	rlca			;455e
	rlca			;455f
	and 003h		;4560
	exx			;4562
	ld hl,0d4d7h		;4563   ; con el bit 16 (0xD4D7 = 4 la mitad de arriba)
	or (hl)			;4566
	exx			;4567
	out (c),a		;4568   ; a R14
	ld a,08eh		;456a
	out (c),a		;456c
	out (c),l		;456e   ; los 8 de abajo
	ld a,h			;4570
	and 03fh		;4571   ; los bits 8-13 con 0x40: escribir
	or 040h		;4573
	out (c),a		;4575
	dec c			;4577   ; C = el puerto de datos
	ret			;4578
vram_llena:		; A en BC bytes de la VRAM desde HL
	push de			;4579
	ld e,a			;457a   ; E = el byte, D = las vueltas de 256
	ld d,b			;457b
	ld b,c			;457c
	inc b			;457d
	dec b			;457e   ; con C = 0, una vuelta menos
	jr z,L_4582		;457f
	inc d			;4581
L_4582:
	call vram_escribe		;4582
L_4585:
	out (c),e		;4585   ; escribe B veces
	djnz L_4585		;4587
	dec d			;4589
	jr nz,L_4585		;458a
	pop de			;458c
	ret			;458d
sin_uso_a_vram_bajo:		; Nadie la llama: m01:459A en los 64 KB de abajo
	xor a			;458e
	ld (0d4d7h),a		;458f
	jp a_vram		;4592
sin_uso_a_vram_alto:		; Nadie la llama: m01:459A en los 64 KB de arriba
	ld a,004h		;4595
	ld (0d4d7h),a		;4597
a_vram:		; BC bytes de HL a la VRAM en DE
	push bc			;459a
	ex de,hl			;459b   ; la direccion de la VRAM en DE
	call vram_escribe		;459c
	ex de,hl			;459f
	pop de			;45a0
	ld b,e			;45a1   ; B = las de abajo; D = las vueltas de 256
	inc b			;45a2
	dec b			;45a3
	jr z,L_45A7		;45a4
	inc d			;45a6
L_45A7:
	otir		;45a7   ; otir: B bytes de HL
	dec d			;45a9
	jr nz,L_45A7		;45aa
	ret			;45ac
sin_uso_de_vram_bajo:		; Nadie la llama: lee de la VRAM (64 KB de abajo)
	xor a			;45ad
	ld (0d4d7h),a		;45ae
	jp de_vram		;45b1
sin_uso_de_vram_alto:		; Nadie la llama: lee de la VRAM (64 KB de arriba)
	ld a,004h		;45b4
	ld (0d4d7h),a		;45b6
de_vram:		; (solo desde m01:45AD/45B4) BC bytes de la VRAM en HL a DE
	di			;45b9
	push bc			;45ba
	call vram_lee		;45bb
	ex de,hl			;45be   ; HL = el destino, DE = cuantos
	pop de			;45bf
	dec c			;45c0
L_45C1:
	ini		;45c1   ; un byte de la VRAM a (HL)
	dec de			;45c3
	ld a,d			;45c4
	or e			;45c5
	jr nz,L_45C1		;45c6
	ei			;45c8
	ret			;45c9
sin_uso_vram_lee:		; Nadie la llama: pone la direccion de lectura HL
	di			;45ca
	push bc			;45cb
	call vram_lee		;45cc   ; la direccion de lectura
	pop bc			;45cf
	ei			;45d0   ; (ei; el puerto queda en C)
	ret			;45d1
vram_lee:		; (solo desde la biblioteca sin uso) la direccion HL de la VRAM para leer
	ld a,(00007h)		;45d2   ; el puerto de la BIOS
	inc a			;45d5
	ld c,a			;45d6   ; + 1: registros
	ld a,h			;45d7
	rlca			;45d8   ; bits 14-15
	rlca			;45d9
	and 003h		;45da
	exx			;45dc
	ld hl,0d4d7h		;45dd
	or (hl)			;45e0   ; con el bit 16
	exx			;45e1
	out (c),a		;45e2   ; a R14
	ld a,08eh		;45e4
	out (c),a		;45e6   ; R14
	out (c),l		;45e8   ; los 8 de abajo
	ld a,h			;45ea   ; los bits 8-13 sin 0x40: leer
	and 03fh		;45eb
	out (c),a		;45ed   ; los 6 del medio
	ret			;45ef
espera_vdp:		; Espera a que el VDP acabe la orden en curso (S#2 bit 0)
	ld a,(00007h)		;45f0
	ld c,a			;45f3
	inc c			;45f4
L_45F5:
	di			;45f5
	ld b,002h		;45f6   ; R15 = 2: lee S#2
	out (c),b		;45f8
	ld b,08fh		;45fa
	out (c),b		;45fc
	in a,(c)		;45fe
	ld b,000h		;4600   ; y vuelve a S#0
	out (c),b		;4602
	ld b,08fh		;4604
	out (c),b		;4606
	rrca			;4608   ; bit 0 (CE): el VDP aun trabaja
	ei			;4609
	ret nc			;460a
	jr L_45F5		;460b
orden_vdp_hl:		; Copia la orden de 15 bytes de HL a 0xD411 y la lanza
	ld de,0d411h		;460d   ; 15 bytes: SX, SY, DX, DY, NX, NY, color, argumento y la orden
	ld bc,0000fh		;4610
	ldir		;4613
	jr L_461A		;4615
orden_vdp:		; Lanza la orden A con los parametros de 0xD411 (R32-R46)
	ld (0d41fh),a		;4617   ; la orden
L_461A:
	call espera_vdp		;461a
orden_vdp_ya:		; Los 15 bytes de 0xD411 a R32-R46 (sin esperar)
	di			;461d   ; (C: el puerto de registros)
	ld a,020h		;461e   ; R17 = 32, con autoincremento: de R32 en adelante
	out (c),a		;4620   ; R17 = 32
	ld a,091h		;4622
	out (c),a		;4624   ; a R17
	ei			;4626   ; interrupciones otra vez
	inc c			;4627   ; el puerto 3: los registros indirectos
	inc c			;4628   ; C + 2
	ld hl,0d411h		;4629   ; los parametros
	outi		;462c   ; R32-R46: la ultima, la orden, la pone en marcha
	outi		;462e   ; R33-R46
	outi		;4630
	outi		;4632
	outi		;4634
	outi		;4636
	outi		;4638
	outi		;463a
	outi		;463c
	outi		;463e
	outi		;4640
	outi		;4642
	outi		;4644
	outi		;4646
	outi		;4648
	ret			;464a
sin_uso_hmmc:		; Nadie la llama: HMMC (la CPU llena un rectangulo) con los bytes de HL
	ld a,0f0h		;464b   ; HMMC (0xF0)
	ld (0d41fh),a		;464d   ; HMMC
	xor a			;4650   ; ARG = 0
	ld (0d41eh),a		;4651
	ld a,(hl)			;4654   ; el primer byte, en el color (R44)
	inc hl			;4655   ; el siguiente
	ld (0d41dh),a		;4656   ; el color: el primer byte
	call espera_vdp		;4659   ; espera al VDP
	ex de,hl			;465c   ; DE = los datos
	call orden_vdp_ya		;465d   ; los 14 primeros parametros
	ex de,hl			;4660   ; HL = los datos
	dec c			;4661   ; el puerto de registros
	dec c			;4662
	ld a,0ach		;4663   ; R17 = 44 sin autoincremento: los bytes van todos a R44
	di			;4665
	out (c),a		;4666   ; R17 = 44 (0xAC: sin autoincremento)
	ld a,091h		;4668
	out (c),a		;466a
	ei			;466c
	inc c			;466d
	inc c			;466e   ; el puerto 3
	ld de,(0d420h)		;466f   ; el puerto 3
	srl d		;4673   ; / 8
	rr e		;4675
	srl d		;4677
	rr e		;4679
	srl d		;467b
	rr e		;467d
	jr L_4683		;467f   ; por 8
L_4681:
	outi		;4681   ; el primero de cada grupo (se entra por el segundo)
L_4683:
	outi		;4683   ; de 8 en 8 bytes al R44
	outi		;4685
	outi		;4687
	outi		;4689
	outi		;468b
	outi		;468d
	outi		;468f
	dec de			;4691   ; cuantos grupos quedan
	ld a,d			;4692
	or e			;4693
	jr nz,L_4681		;4694
	ei			;4696   ; acabado
	ret			;4697
pon_vdp:		; SCREEN 5 a mano: R0, R1, R8, R9 (192 lineas, 60 Hz) y los registros de m01:46DB
	di			;4698
	ld bc,(00007h)		;4699   ; el puerto
	inc c			;469d
	ld a,006h		;469e   ; R0 = 6: SCREEN 5 (M4 M3)
	ld (0f3dfh),a		;46a0   ; RG0SAV
	out (c),a		;46a3   ; valor y registro
	ld a,080h		;46a5   ; R0
	out (c),a		;46a7
	ld a,002h		;46a9   ; R1 = 2: sprites de 16 x 16, pantalla apagada, sin interrupcion
	ld (0f3e0h),a		;46ab   ; RG1SAV
	out (c),a		;46ae   ; valor y registro
	ld a,081h		;46b0   ; R1
	out (c),a		;46b2
	ld a,(0ffe7h)		;46b4   ; R8: color 0 opaco no, sprites a la vista (bit 1 a 0) y lo demas de la BIOS
	and 018h		;46b7
	or 002h		;46b9
	ld (0ffe7h),a		;46bb   ; RG8SAV
	out (c),a		;46be   ; valor y registro
	ld a,088h		;46c0   ; R8
	out (c),a		;46c2
	ld a,(0ffe8h)		;46c4   ; R9: 192 lineas y 60 Hz (bits 7 y 1 a cero)
	and 077h		;46c7
	ld (0ffe8h),a		;46c9   ; RG9SAV
	out (c),a		;46cc   ; valor y registro
	ld a,089h		;46ce   ; R9
	out (c),a		;46d0
	ld hl,046dbh		;46d2   ; y los de la tabla
	ld b,(hl)			;46d5   ; cuantos bytes
	inc hl			;46d6
	otir		;46d7   ; los pares (valor, registro)
	ei			;46d9   ; interrupciones
	ret			;46da

; ----------------------------------------------------------------------
; DATOS regs_vdp: 16 bytes (valor, 0x80 + registro): R2 = 0x1F, R5 = 0xF7, R11
;   = 0, R6 = 0x0E, R7 = 0, R23 = 0, R19 = 0x60, R46 = 0 (para la orden en
;   curso)
;   0x46db..0x46ec  (17 bytes)
DATA_regs_vdp:
	defb 010h,01fh,082h,0f7h,085h,000h,08bh,00eh,086h,000h,087h,000h,097h,060h,093h,000h	; 46db  .............`..
	defb 0aeh	; 46eb

; ======================================================================
; CODIGO 0x46ec..0x471a  (46 bytes)
; ======================================================================


sprites_fuera:		; Las dos tablas de atributos (0x7A00 y 0x7E00) con la Y 216 y el bufer de colores a 0xFF
	xor a			;46ec
	ld (0d4d7h),a		;46ed
	ld hl,07a00h		;46f0   ; la tabla de atributos de 0x7A00
	ld bc,00080h		;46f3
	ld a,0d8h		;46f6   ; todo a 216: con la Y 216 no sale ningun sprite
	call vram_llena		;46f8
	ld hl,07e00h		;46fb   ; y la de 0x7E00
	ld bc,00080h		;46fe
	ld a,0d8h		;4701
	call vram_llena		;4703
	ld hl,0d442h		;4706   ; los colores de los sprites en RAM (0xD442) a 0xFF
	ld de,0d443h		;4709
	ld bc,0007fh		;470c
	ld (hl),0ffh		;470f
	ldir		;4711
	ret			;4713
borra_vram:		; Toda la VRAM a 0 (HMMV de 256 x 1024)
	ld hl,0471ah		;4714
	jp orden_vdp_hl		;4717

; ----------------------------------------------------------------------
; DATOS orden_borra_vram: La orden de m01:4714
;   0x471a..0x4729  (15 bytes)
DATA_orden_borra_vram:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,004h,000h,000h,0c0h	; 471a  ...............

; ======================================================================
; CODIGO 0x4729..0x473f  (22 bytes)
; ======================================================================


sin_uso_borra_pagina0:		; Nadie llama a estas cuatro: borran la pagina A (HMMV de 256 x 256, la Y se escribe en la propia orden)
	xor a			;4729
	jr borra_pagina		;472a
sin_uso_borra_pagina1:		; (m01:4729)
	ld a,001h		;472c
	jr borra_pagina		;472e
sin_uso_borra_pagina2:		; (m01:4729)
	ld a,002h		;4730
	jr borra_pagina		;4732
sin_uso_borra_pagina3:		; (m01:4729)
	ld a,003h		;4734
borra_pagina:		; La pagina A a cero (escribe A en la Y de la orden, m01:4746)
	ld (04746h),a		;4736   ; escribe A en la orden (su DY alto, la pagina)
	ld hl,0473fh		;4739
	jp orden_vdp_hl		;473c

; ----------------------------------------------------------------------
; DATOS orden_borra_pagina: La orden de m01:4736
;   0x473f..0x474e  (15 bytes)
DATA_orden_borra_pagina:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,001h,000h,000h,0c0h	; 473f  ...............

; ======================================================================
; CODIGO 0x474e..0x4917  (457 bytes)
; ======================================================================


sin_uso_ve_pagina0:		; Nadie la llama: R2 = 0x1F
	ld bc,(00007h)		;474e
	inc c			;4752
	ld a,01fh		;4753   ; R2 = 0x1F: la pagina 0
	jr L_475E		;4755
sin_uso_ve_pagina1:		; Nadie la llama: R2 = 0x3F
	ld bc,(00007h)		;4757
	inc c			;475b
	ld a,03fh		;475c   ; 0x3F: la pagina 1
L_475E:
	ld b,082h		;475e   ; al R2
	di			;4760
	out (c),a		;4761   ; valor y registro
	out (c),b		;4763
	ei			;4765
	ret			;4766
sin_uso_paleta_de:		; Nadie la llama: 32 bytes de HL a la paleta y al VDP
	ld de,0d422h		;4767
	ld bc,00020h		;476a
	ldir		;476d
paleta_al_vdp:		; Los 16 colores de 0xD422 al VDP
	di			;476f
	ld bc,(00007h)		;4770   ; R16 = 0
	inc c			;4774
	xor a			;4775
	out (c),a		;4776
	ld a,090h		;4778
	out (c),a		;477a
	inc c			;477c
	ld hl,0d422h		;477d   ; los 32 bytes de 0xD422 al puerto 2
	ld b,020h		;4780
	otir		;4782
	ei			;4784
	ret			;4785
paleta_negra:		; Todos los colores a negro, ya
	ld hl,0d422h		;4786   ; los 32 bytes a cero
	ld de,0d423h		;4789
	ld bc,0001fh		;478c
	ld (hl),000h		;478f
	ldir		;4791
	jp paleta_al_vdp		;4793
fundido_negro:		; 7 pasos de 0xD40D cuadros: cada color baja 1 en R, G y B
	ld b,007h		;4796   ; 7 pasos
L_4798:
	ld c,000h		;4798   ; rojo
	call baja_un_color		;479a
	ld c,001h		;479d   ; verde
	call baja_un_color		;479f
	ld c,002h		;47a2   ; azul
	call baja_un_color		;47a4
	djnz L_4798		;47a7
	ret			;47a9
baja_un_color:		; Una componente (C: 0 rojo, 1 verde, 2 azul) de los 16 colores un paso hacia 0; espera 0xD40D cuadros
	push bc			;47aa
	ld hl,0d422h		;47ab   ; los 16 colores
	ld b,010h		;47ae
L_47B0:
	ld e,(hl)			;47b0   ; E = 0RRR0BBB, D = 00000GGG
	inc hl			;47b1
	ld d,(hl)			;47b2
	dec hl			;47b3
	ld a,c			;47b4
	dec a			;47b5
	jr z,L_47C6		;47b6
	dec a			;47b8
	jr z,L_47CE		;47b9
	ld a,e			;47bb   ; rojo: los bits 4-6 de E
	and 070h		;47bc
	jr z,L_47D4		;47be
	ld a,e			;47c0
	sub 010h		;47c1
	ld e,a			;47c3
	jr L_47D4		;47c4
L_47C6:
	ld a,d			;47c6   ; verde: D
	and 007h		;47c7
	jr z,L_47D4		;47c9
	dec d			;47cb
	jr L_47D4		;47cc
L_47CE:
	ld a,e			;47ce   ; azul: los bits 0-2 de E
	and 007h		;47cf
	jr z,L_47D4		;47d1
	dec e			;47d3
L_47D4:
	ld (hl),e			;47d4
	inc hl			;47d5
	ld (hl),d			;47d6
	inc hl			;47d7
	djnz L_47B0		;47d8
	ld a,001h		;47da   ; la paleta nueva para la interrupcion
	ld (0d40eh),a		;47dc
	ld a,(0d40dh)		;47df   ; y espera 0xD40D cuadros (al menos 1)
	ld b,a			;47e2
	or a			;47e3
	jr nz,L_47E8		;47e4
	ld b,001h		;47e6
L_47E8:
	call espera_cuadro		;47e8
	djnz L_47E8		;47eb
	pop bc			;47ed
	ret			;47ee
fundido_a:		; Desde negro a la paleta de HL en 21 pasos (cada componente sube hacia la suya)
	push hl			;47ef
	ld hl,0d422h		;47f0   ; empieza desde negro
	ld de,0d423h		;47f3
	ld bc,0001fh		;47f6
	ld (hl),000h		;47f9
	ldir		;47fb
	pop hl			;47fd
	ld b,015h		;47fe   ; 21 pasos
L_4800:
	push bc			;4800
	push hl			;4801
	ld de,0d422h		;4802   ; la paleta de ahora; B = 16 colores, C = 7 (la mascara de una componente)
	ld bc,01007h		;4805
L_4808:
	ld a,(de)			;4808   ; D' = el azul de ahora
	and c			;4809   ; el azul (bits 0-2)
	exx			;480a   ; al lado
	ld d,a			;480b   ; a D'
	exx			;480c
	ld a,(de)			;480d   ; B' = el rojo de ahora
	rrca			;480e   ; los bits 4-6
	rrca			;480f   ; (bits 4-6 abajo)
	rrca			;4810
	rrca			;4811
	and c			;4812   ; el rojo
	exx			;4813
	ld b,a			;4814   ; a B'
	exx			;4815
	inc de			;4816   ; C' = el verde de ahora
	ld a,(de)			;4817   ; el segundo byte del color
	dec de			;4818   ; (DE vuelve al primero)
	and c			;4819   ; el verde
	exx			;481a
	ld c,a			;481b   ; a C'
	exx			;481c
	ld a,(hl)			;481d   ; L' = azul de destino - azul de ahora
	and c			;481e   ; el azul de destino
	exx			;481f
	sub d			;4820   ; menos el de ahora
	ld l,a			;4821   ; a L'
	exx			;4822
	ld a,(hl)			;4823   ; E' = rojo de destino - rojo
	rrca			;4824   ; el rojo de destino
	rrca			;4825
	rrca			;4826
	rrca			;4827
	and c			;4828   ; el rojo de destino
	exx			;4829
	sub b			;482a   ; menos el de ahora
	ld e,a			;482b   ; a E'
	exx			;482c
	inc hl			;482d   ; H' = verde de destino - verde
	ld a,(hl)			;482e   ; el verde de destino
	inc hl			;482f   ; HL al color siguiente de destino
	and c			;4830   ; el verde de destino
	exx			;4831
	sub c			;4832   ; menos el de ahora
	ld h,a			;4833   ; a H'
	ld a,e			;4834   ; sube una componente: la que mas lejos esta (rojo, verde o azul)
	cp h			;4835   ; el rojo mas lejos que el verde?
	jr c,L_4841		;4836   ; si no, el verde
	cp l			;4838   ; que el azul?
	jr c,L_484B		;4839   ; si no, el azul
	or a			;483b   ; ya esta: nada
	jr z,L_484C		;483c   ; todo igual
	inc b			;483e   ; sube el rojo
	jr L_484C		;483f
L_4841:
	ld a,h			;4841   ; el verde mas lejos que el azul?
	cp l			;4842
	jr c,L_484B		;4843
	or a			;4845
	jr z,L_484C		;4846
	inc c			;4848   ; sube el verde
	jr L_484C		;4849
L_484B:
	inc d			;484b   ; sube el azul
L_484C:
	ld a,b			;484c   ; el color nuevo: 0RRR0BBB
	rrca			;484d   ; (a los bits 4-6)
	rrca			;484e
	rrca			;484f
	rrca			;4850
	or d			;4851   ; + el azul
	exx			;4852
	ld (de),a			;4853   ; al color
	inc de			;4854
	exx			;4855
	ld a,c			;4856   ; y 00000GGG
	exx			;4857
	ld (de),a			;4858   ; el verde
	inc de			;4859   ; el siguiente
	dec b			;485a   ; el color siguiente
	jp nz,L_4808		;485b
	ld a,001h		;485e   ; la paleta nueva para la interrupcion y la espera
	ld (0d40eh),a		;4860   ; la paleta nueva
	ld a,(0d40dh)		;4863   ; la espera
	ld b,a			;4866
	or a			;4867
	jr nz,L_486C		;4868
	ld b,001h		;486a
L_486C:
	call espera_cuadro		;486c   ; 0xD40D cuadros por paso
	djnz L_486C		;486f
	pop hl			;4871   ; el paso siguiente
	pop bc			;4872
	dec b			;4873
	jp nz,L_4800		;4874
	ret			;4877
teclas_a_cero:		; Nada pulsado; repite cada 16 cuadros
	xor a			;4878
	ld (0d402h),a		;4879   ; lo nuevo, nada
	cpl			;487c   ; lo pulsado, nada (a 1 es suelto)
	ld (0d401h),a		;487d
	ld a,010h		;4880   ; sin direccion
	ld (0d403h),a		;4882
	ret			;4885
lee_teclas:		; Joystick 1 (PSG 14) y teclado: cursores, espacio (bit 4), SHIFT (bit 5), F1 (bit 6), STOP (bit 7); 0xD401 lo pulsado, 0xD402 lo nuevo, 0xD403 la direccion (m01:4917); y una vuelta al azar
	ld a,007h		;4886   ; PSG R7: A y B como entradas/salidas de la BIOS (bits 6-7)
	call 00096h		;4888   ; BIOS RDPSG - Reads value from PSG-register
	and 03fh		;488b
	or 080h		;488d
	ld e,a			;488f
	ld a,007h		;4890
	call 00093h		;4892   ; BIOS WRTPSG - Writes data to PSG-register | PSG R15: el joystick 1
	ld a,00fh		;4895   ; PSG R15: el bit 6 a 0, el joystick 1; los 4 de abajo a 1
	call 00096h		;4897   ; BIOS RDPSG - Reads value from PSG-register
	and 0bfh		;489a
	or 00fh		;489c
	ld e,a			;489e
	ld a,00fh		;489f
	call 00093h		;48a1   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,00eh		;48a4   ; PSG R14: el joystick 1 (bits 0-3 cursores, 4-5 botones; 0 = pulsado)
	call 00096h		;48a6   ; BIOS RDPSG - Reads value from PSG-register
	or 0c0h		;48a9   ; los bits 6-7 a 1 (F1 y STOP: del teclado)
	ld b,a			;48ab
	ld a,008h		;48ac   ; fila 8 del teclado
	call 00141h		;48ae   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 0,a		;48b1   ; espacio: el boton 1 (bit 4)
	jr nz,L_48B7		;48b3
	res 4,b		;48b5
L_48B7:
	rlca			;48b7   ; derecha (bit 7): bit 3
	jr c,L_48BC		;48b8
	res 3,b		;48ba
L_48BC:
	rlca			;48bc   ; abajo (bit 6): bit 1
	jr c,L_48C1		;48bd
	res 1,b		;48bf
L_48C1:
	rlca			;48c1   ; arriba (bit 5): bit 0
	jr c,L_48C6		;48c2
	res 0,b		;48c4
L_48C6:
	rlca			;48c6   ; izquierda (bit 4): bit 2
	jr c,L_48CB		;48c7
	res 2,b		;48c9
L_48CB:
	ld a,006h		;48cb   ; fila 6
	call 00141h		;48cd   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 5,a		;48d0   ; F1 (bit 5): bit 6. Nadie lo mira: 0xD401, 0xD402 y 0xC804 se leen con las mascaras 0x0F, 0x30, 0x80, 0x02 y 0x0C; F1 solo entra en el azar de m01:4935, como las demas teclas
	jr nz,L_48D6		;48d2
	res 6,b		;48d4
L_48D6:
	rrca			;48d6   ; SHIFT (bit 0): el boton 2, bit 5
	jr c,L_48DB		;48d7
	res 5,b		;48d9
L_48DB:
	ld a,007h		;48db   ; fila 7
	call 00141h		;48dd   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 4,a		;48e0   ; STOP (bit 4): bit 7
	jr nz,L_48E6		;48e2
	res 7,b		;48e4
L_48E6:
	ld a,b			;48e6   ; arriba y abajo a la vez, o izquierda y derecha a la vez: ninguno
	ld hl,0030ch		;48e7   ; arriba y abajo a la vez: ninguno
	ld c,a			;48ea
	and h			;48eb
	jr nz,L_48F1		;48ec
	ld a,c			;48ee
	or h			;48ef
	ld c,a			;48f0
L_48F1:
	ld a,c			;48f1   ; izquierda y derecha a la vez: ninguno
	and l			;48f2
	jr nz,L_48F8		;48f3
	ld a,c			;48f5
	or l			;48f6
	ld c,a			;48f7
L_48F8:
	ld a,c			;48f8   ; C = lo pulsado (1 = pulsado)
	cpl			;48f9
	ld c,a			;48fa
	ld hl,0d401h		;48fb
	ld a,(hl)			;48fe   ; lo que antes no estaba
	cpl			;48ff
	and c			;4900
	ld (0d402h),a		;4901
	ld (hl),c			;4904   ; lo pulsado se guarda en 0xD401 (1 = pulsado)
	ld a,c			;4905   ; la direccion por la tabla
	and 00fh		;4906
	ld c,a			;4908
	ld b,000h		;4909
	ld hl,04917h		;490b
	add hl,bc			;490e
	ld a,(hl)			;490f
	ld (0d403h),a		;4910
	call azar		;4913   ; y mezcla el azar
	ret			;4916

; ----------------------------------------------------------------------
; DATOS direcciones: Las 16 combinaciones de cursores (bits 0-3) a la
;   direccion 0-8 en pares (0x10 ninguna)
;   0x4917..0x4927  (16 bytes)
DATA_direcciones:
	defb 010h,00ch,004h,010h,008h,00ah,006h,010h,000h,00eh,002h,010h,010h,010h,010h,010h	; 4917  ................

; ======================================================================
; CODIGO 0x4927..0x49d4  (173 bytes)
; ======================================================================


azar:		; 0xD407-0xD408: el numero al azar, mezclado con los cuadros y las teclas
	push hl			;4927
	ld hl,(0d407h)		;4928   ; 0xD407: L la semilla, H el puntero
	inc h			;492b
	ld a,(hl)			;492c   ; un byte cualquiera de la memoria (H sube cada vez)
	xor l			;492d
	xor h			;492e
	push de			;492f
	ld de,(0d404h)		;4930   ; con los contadores de cuadros
	adc a,e			;4934
	ld de,(0d401h)		;4935   ; y las teclas
	adc a,e			;4939
	pop de			;493a
	ld l,a			;493b
	ld (0d407h),hl		;493c
	pop hl			;493f
	ret			;4940
detecta_fm:		; A con los chips para el motor: 0xA0 si hay MSX-AUDIO (m01:49DC), 0x80 si hay MSX-MUSIC (m01:4957), 0 solo el PSG
	push af			;4941
	call busca_msxaudio		;4942   ; MSX-AUDIO?
	jr c,L_494B		;4945
	pop af			;4947
	or 0a0h		;4948   ; si: 0xA0
	ret			;494a
L_494B:
	call busca_msxmusic		;494b   ; MSX-MUSIC?
	jr c,L_4954		;494e
	pop af			;4950
	or 080h		;4951   ; si: 0x80
	ret			;4953
L_4954:
	pop af			;4954
	sub a			;4955   ; solo el PSG: 0
	ret			;4956
busca_msxmusic:		; "APRLOPLL" en 0x4018 de algun slot (la ROM del FM-PAC), o "OPLL" en 0x401C (el MSX-MUSIC interno): lo enciende (0x7FF6 = 1)
	ld ix,049d4h		;4957   ; "APRLOPLL" en 0x4018: la ROM del FM-PAC
	ld hl,04018h		;495b   ; en 0x4018
	ld b,008h		;495e
	call busca_firma		;4960   ; 8 bytes
	scf			;4963   ; encontrado: NC
	ccf			;4964   ; NC: esta
	ei			;4965
	ret z			;4966
	ld ix,049d8h		;4967   ; "OPLL" en 0x401C: el MSX-MUSIC de la maquina
	ld hl,0401ch		;496b   ; en 0x401C
	ld b,004h		;496e
	call busca_firma		;4970
	scf			;4973
	ei			;4974
	ret nz			;4975
	ld hl,07ff6h		;4976   ; el del FM-PAC hay que encenderlo: 1 en 0x7FF6 (WRSLT)
	ld e,001h		;4979   ; 1
	call 00014h		;497b   ; BIOS WRSLT - Writes a value to an address in another slot
	or 0ffh		;497e   ; NZ
	ei			;4980
	ret			;4981
busca_firma:		; B bytes de IX en HL de cada slot y subslot (RDSLT); Z si esta
	ld de,0fcc1h		;4982   ; la tabla EXPTBL: cada slot, expandido o no
	ld c,000h		;4985
L_4987:
	ld a,(de)			;4987
	and a			;4988
	jp m,L_4993		;4989   ; sin expandir: el slot C
	ld a,c			;498c
	call compara_slot		;498d
	ret z			;4990
	jr L_49AF		;4991
L_4993:
	ld a,c			;4993   ; expandido: los cuatro subslots
	or 080h		;4994   ; subslot 0
	call compara_slot		;4996
	ret z			;4999
	ld a,c			;499a
	or 084h		;499b   ; subslot 1
	call compara_slot		;499d
	ret z			;49a0
	ld a,c			;49a1
	or 088h		;49a2   ; subslot 2
	call compara_slot		;49a4
	ret z			;49a7
	ld a,c			;49a8
	or 08ch		;49a9   ; subslot 3
	call compara_slot		;49ab
	ret z			;49ae
L_49AF:
	inc de			;49af   ; el siguiente slot
	inc c			;49b0
	ld a,c			;49b1
	cp 004h		;49b2
	jr nz,L_4987		;49b4
	and a			;49b6   ; NZ: no esta
	ret			;49b7
compara_slot:		; Compara en el slot A
	push bc			;49b8
	push de			;49b9
	push hl			;49ba
	push ix		;49bb
L_49BD:
	ld c,a			;49bd
	push bc			;49be
	call 0000ch		;49bf   ; BIOS RDSLT - Reads the value of an address in another slot | RDSLT: un byte de HL en el slot A
	pop bc			;49c2
	cp (ix+000h)		;49c3
	jr nz,L_49CE		;49c6
	inc hl			;49c8
	inc ix		;49c9
	ld a,c			;49cb
	djnz L_49BD		;49cc
L_49CE:
	pop ix		;49ce
	pop hl			;49d0
	pop de			;49d1
	pop bc			;49d2
	ret			;49d3

; ----------------------------------------------------------------------
; DATOS firmas: "APRLOPLL"
;   0x49d4..0x49dc  (8 bytes)
DATA_firmas:
	defb 041h,050h,052h,04ch,04fh,050h,04ch,04ch	; 49d4  APRLOPLL

; ======================================================================
; CODIGO 0x49dc..0x4b49  (365 bytes)
; ======================================================================


busca_msxaudio:		; Por EXTBIO (0xFFCA) con D = 10: el MSX-AUDIO; con los ganchos de la interrupcion quitados mientras
	ld a,(0fb20h)		;49dc   ; 0xFB20 (HOKVLD) bit 0: hay BIOS extendida
	and 001h		;49df   ; bit 0
	scf			;49e1
	ret z			;49e2   ; sin BIOS extendida: no hay
	ld hl,(0fd9ah)		;49e3   ; los ganchos de la interrupcion fuera mientras (con ret)
	ld a,(0fd9fh)		;49e6
	ld h,a			;49e9   ; los dos ganchos
	ld a,0c9h		;49ea
	ld (0fd9ah),a		;49ec   ; ret
	ld (0fd9fh),a		;49ef
	push hl			;49f2   ; guarda y deja sitio
	push hl			;49f3
	push hl			;49f4
	ld hl,00000h		;49f5   ; el sitio de la pila para la respuesta
	add hl,sp			;49f8   ; la pila
	push hl			;49f9
	ld a,h			;49fa   ; el slot de la pagina de la pila (RSLREG)
	rlca			;49fb   ; los bits 14-15
	rlca			;49fc
	and 003h		;49fd
	ld d,a			;49ff   ; la pagina
	ld e,a			;4a00
	call 00138h		;4a01   ; BIOS RSLREG - Reads the primary slot register | RSLREG
L_4A04:
	dec d			;4a04
	jp m,L_4A0C		;4a05
	rrca			;4a08
	rrca			;4a09
	jr L_4A04		;4a0a
L_4A0C:
	and 003h		;4a0c   ; el slot primario de esa pagina
	ld c,a			;4a0e
	ld b,000h		;4a0f
	ld hl,0fcc1h		;4a11
	add hl,bc			;4a14
	ld a,(hl)			;4a15   ; si es expandido, con el subslot (0xFCC5...)
	and 080h		;4a16
	or c			;4a18
	ld c,a			;4a19
	inc hl			;4a1a
	inc hl			;4a1b
	inc hl			;4a1c
	inc hl			;4a1d
	ld a,(hl)			;4a1e
L_4A1F:
	dec e			;4a1f
	jp m,L_4A27		;4a20
	rrca			;4a23
	rrca			;4a24
	jr L_4A1F		;4a25
L_4A27:
	rlca			;4a27   ; el subslot a los bits 2-3
	rlca			;4a28
	and 00ch		;4a29
	or c			;4a2b
	ld b,a			;4a2c   ; B = el slot de la pila
	pop hl			;4a2d
	push hl			;4a2e   ; HL = el sitio de la pila
	ld d,00ah		;4a2f   ; EXTBIO, D = 10: el MSX-AUDIO (Panasonic) deja su tabla en la pila
	ld e,000h		;4a31
	call 0ffcah		;4a33   ; EXTBIO
	pop de			;4a36
	ex de,hl			;4a37   ; si escribio algo en la pila, esta
	and a			;4a38
	sbc hl,de		;4a39   ; HL distinto: escribio
	pop hl			;4a3b   ; quita lo apilado
	pop hl			;4a3c
	pop hl			;4a3d
	ld a,l			;4a3e   ; los ganchos de antes
	ld (0fd9ah),a		;4a3f   ; H.KEYI
	ld a,h			;4a42
	ld (0fd9fh),a		;4a43   ; H.TIMI
	ccf			;4a46   ; C: no hay
	ret			;4a47
pon_sonido:		; Detecta los chips, arranca el motor de sonido con ellos (prog2:1802) y le da la musica del bloque 2 en 0x8000 (A = 3)
	call int_no		;4a48   ; sin interrupcion de cuadro mientras
	xor a			;4a4b   ; A = 0: con percusion
	call detecta_fm		;4a4c
	push af			;4a4f
	call 0c00ch		;4a50   ; la RAM del programa a la pagina 0 (ram:C00C) para su API
	pop af			;4a53
	call 0012ah		;4a54   ; prog2:1802 con los chips
	ld a,003h		;4a57   ; A = 3: las tablas de la musica de HL
	ld hl,08000h		;4a59
	call 0012ah		;4a5c
	call 00115h		;4a5f   ; la BIOS a la pagina 0 (prog:0115)
	jp int_si		;4a62   ; interrupcion otra vez
sin_uso_pon_sonido_sin_percusion:		; Nadie la llama: lo mismo con el bit 6 (sin percusion) y la musica de m01:4B49
	call int_no		;4a65
	ld a,040h		;4a68   ; bit 6: sin percusion
	call detecta_fm		;4a6a
	push af			;4a6d   ; los chips
	call 0c00ch		;4a6e
	pop af			;4a71
	call 0012ah		;4a72
	ld a,003h		;4a75
	ld hl,(04b49h)		;4a77   ; la musica de m01:4B49 (0x8000)
	call 0012ah		;4a7a
	call 00115h		;4a7d   ; la BIOS a la pagina 0
	jp int_si		;4a80
sonido_cuadro:		; Desde la interrupcion: un cuadro del motor de sonido (prog2:0A1B)
	call 0c00ch		;4a83   ; la RAM del programa a la pagina 0
	call 00121h		;4a86   ; prog2:0A1B
	call 00115h		;4a89   ; la BIOS
	jp int_si		;4a8c   ; interrupcion
suena:		; El sonido A (musica o efecto) por prog2:1948
	push ix		;4a8f
	push af			;4a91
	call int_no		;4a92   ; sin interrupcion
	call 0c00ch		;4a95   ; el programa
	pop af			;4a98
	call 0012dh		;4a99   ; prog2:1948
	call 00115h		;4a9c   ; la BIOS
	call int_si		;4a9f   ; interrupcion
	pop ix		;4aa2
	ret			;4aa4
calla:		; Para todos los canales (prog2:190C)
	push ix		;4aa5
	call int_no		;4aa7   ; sin interrupcion
	call 0c00ch		;4aaa   ; el programa
	call 00124h		;4aad   ; prog2:190C
	call 00115h		;4ab0   ; la BIOS
	call int_si		;4ab3   ; interrupcion
	pop ix		;4ab6
	ret			;4ab8
funde_musica:		; Fundido de 10 canales hasta el silencio (prog2:1958, C = 0x80)
	push ix		;4ab9
	call int_no		;4abb   ; sin interrupcion
	call 0c00ch		;4abe   ; el programa
	ld a,00ah		;4ac1   ; 10 canales, velocidad 0x0E, hacia 0x80 (abajo, hasta 0)
	ld bc,00e80h		;4ac3
	call 00127h		;4ac6   ; prog2:1958
	call 00115h		;4ac9   ; la BIOS
	call int_si		;4acc   ; interrupcion
	pop ix		;4acf
	ret			;4ad1
sin_uso_pausa:		; Nadie la llama: prog2:19AF con A = 0 (pausa)
	push ix		;4ad2
	call int_no		;4ad4   ; sin interrupcion de cuadro mientras
	call 0c00ch		;4ad7   ; la RAM del programa a la pagina 0
	xor a			;4ada
	call 00130h		;4adb   ; prog2:19AF
	call 00115h		;4ade   ; la BIOS a la pagina 0
	call int_si		;4ae1   ; interrupcion otra vez
	pop ix		;4ae4
	ret			;4ae6
sin_uso_sigue:		; Nadie la llama: prog2:19AF con A = 1 (sigue)
	push ix		;4ae7
	call int_no		;4ae9   ; sin interrupcion
	call 0c00ch		;4aec   ; el programa
	ld a,001h		;4aef
	call 00130h		;4af1   ; prog2:19AF
	call 00115h		;4af4   ; la BIOS
	call int_si		;4af7   ; interrupcion
	pop ix		;4afa
	ret			;4afc
sin_uso_sube_musica:		; Nadie la llama: fundido hacia el volumen 15
	push ix		;4afd
	call int_no		;4aff   ; sin interrupcion
	call 0c00ch		;4b02   ; el programa
	ld a,00ah		;4b05   ; hacia 0x0F (arriba)
	ld bc,00e0fh		;4b07
	call 00127h		;4b0a   ; prog2:1958
	call 00115h		;4b0d   ; la BIOS
	call int_si		;4b10   ; interrupcion
	pop ix		;4b13
	ret			;4b15
sin_uso_borra_aviso:		; Nadie la llama: prog2:19AF con A = 2
	push ix		;4b16
	call int_no		;4b18   ; sin interrupcion
	call 0c00ch		;4b1b   ; el programa
	ld a,002h		;4b1e
	call 00130h		;4b20   ; prog2:19AF
	call 00115h		;4b23   ; la BIOS
	call int_si		;4b26   ; interrupcion
	pop ix		;4b29
	ret			;4b2b
sin_uso_aviso:		; Nadie la llama: prog2:19AF con A = 3 y luego 2
	push ix		;4b2c
	call int_no		;4b2e   ; sin interrupcion
	call 0c00ch		;4b31   ; el programa
	ld a,003h		;4b34
	call 00130h		;4b36   ; prog2:19AF: el aviso
	push af			;4b39
	ld a,002h		;4b3a
	call 00130h		;4b3c   ; y lo borra
	call 00115h		;4b3f   ; la BIOS
	call int_si		;4b42   ; interrupcion
	pop af			;4b45   ; A = el aviso
	pop ix		;4b46
	ret			;4b48

; ----------------------------------------------------------------------
; DATOS musica_en: 0x8000: donde esta la musica (para m01:4A65)
;   0x4b49..0x4b4b  (2 bytes)
DATA_musica_en:
	defb 000h,080h	; 4b49

; ======================================================================
; CODIGO 0x4b4b..0x4cf8  (429 bytes)
; ======================================================================


grafico_a_pagina:		; Lee el bloque A + 1 en 0x8000 (ram:C009) y lo descomprime (m01:4BAE) a la pagina D de la VRAM
	push de			;4b4b
	push af			;4b4c
	call int_no		;4b4d   ; sin interrupcion
	pop af			;4b50
	call 0c009h		;4b51   ; ram:C009: el bloque A (relativo al 1) a 0x8000
	pop de			;4b54
	call int_si		;4b55   ; interrupcion
	ld a,d			;4b58   ; D = 2 o 3: la mitad de arriba de la VRAM (bit 16)
	rla			;4b59
	and 004h		;4b5a
	ld (0d4d7h),a		;4b5c   ; 0xD4D7
	ld hl,08000h		;4b5f   ; desde 0x8000
	ld a,d			;4b62   ; D impar: 0x8000 dentro de la mitad
	rra			;4b63
	rra			;4b64
	and 080h		;4b65
	ld d,a			;4b67   ; DE = la direccion en la VRAM
	ld e,000h		;4b68
	jp descomprime		;4b6a
grafico_a_6000:		; Lee el bloque A + 1 y lo descomprime en 0x6000 de la VRAM (pagina 0, lineas 192-223: la reserva de los patrones de los sprites)
	push af			;4b6d
	call int_no		;4b6e
	pop af			;4b71
	call 0c009h		;4b72
	call int_si		;4b75
	xor a			;4b78   ; la mitad de abajo
	ld (0d4d7h),a		;4b79
	ld hl,08000h		;4b7c
	ld de,06000h		;4b7f
	jp descomprime		;4b82
bloque7_abajo:		; Bloque 7: tres trozos seguidos a 0xE000, 0x16000 y 0x1E000 (las lineas 192-255 de las paginas 1, 2 y 3): la chica y sus caras; las letras, las cifras y los patrones de los fuegos; los tramos del mapa, la chica pequena y las piezas del tablero
	call int_no		;4b85
	ld a,006h		;4b88   ; A = 6: el bloque 7
	call 0c009h		;4b8a
	call int_si		;4b8d
	xor a			;4b90
	ld (0d4d7h),a		;4b91
	ld hl,08000h		;4b94   ; el primer trozo a 0x0E000 (pagina 1, lineas 192-255)
	ld de,0e000h		;4b97
	call descomprime		;4b9a
	ld a,004h		;4b9d   ; el segundo a 0x16000
	ld (0d4d7h),a		;4b9f
	ld de,06000h		;4ba2
	call descomprime		;4ba5
	ld de,0e000h		;4ba8   ; el tercero a 0x1E000
	jp descomprime		;4bab
descomprime:		; EL COMPRIMIDO DE LOS GRAFICOS: a la VRAM en DE desde HL; 0 acaba; con el bit 7, (n & 0x7F) veces el byte siguiente; si no, n bytes tal cual
	ex de,hl			;4bae
	call vram_escribe_di		;4baf   ; la direccion de la VRAM (DE) para escribir; C el puerto
	ex de,hl			;4bb2
L_4BB3:
	ld a,(hl)			;4bb3   ; el byte de control
	or a			;4bb4
	jp z,L_4BCF		;4bb5   ; 0: acaba
	jp p,L_4BC8		;4bb8   ; bit 7 a 0: tal cual
	and 07fh		;4bbb   ; bit 7: repite
	ld b,a			;4bbd
	inc hl			;4bbe
	ld a,(hl)			;4bbf
L_4BC0:
	out (c),a		;4bc0   ; B veces el byte siguiente
	djnz L_4BC0		;4bc2
	inc hl			;4bc4
	jp L_4BB3		;4bc5
L_4BC8:
	ld b,a			;4bc8   ; B bytes tal cual
	inc hl			;4bc9
	otir		;4bca
	jp L_4BB3		;4bcc
L_4BCF:
	inc hl			;4bcf   ; HL tras el 0: donde empieza el trozo siguiente
	ret			;4bd0
lee_musica:		; El bloque 2 en 0x8000: la musica
	call int_no		;4bd1
	ld a,001h		;4bd4
	call 0c009h		;4bd6
	call int_si		;4bd9
	ret			;4bdc
pon_sprite:		; El dibujo de sprites A (m01:4F2A) en (B = Y, C = X) al bufer de 0xC800: cada sprite (dy, dx, dibujo, color) hasta 0x80
	ld l,a			;4bdd   ; el puntero del dibujo A
	ld h,000h		;4bde
	add hl,hl			;4be0
	ld de,04f2ah		;4be1
	add hl,de			;4be4
	ld a,(hl)			;4be5
	inc hl			;4be6
	ld h,(hl)			;4be7
	ld l,a			;4be8
	ld de,(0c800h)		;4be9   ; donde va en el bufer (0xC800 apunta a la primera libre)
	ex de,hl			;4bed
L_4BEE:
	ld a,(de)			;4bee   ; 0x80: se acabo el dibujo
	cp 080h		;4bef
	jr z,L_4C06		;4bf1
	add a,b			;4bf3   ; Y = dy + B
	ld (hl),a			;4bf4   ; Y
	inc hl			;4bf5
	inc de			;4bf6
	ld a,(de)			;4bf7   ; X = dx + C
	add a,c			;4bf8
	ld (hl),a			;4bf9   ; X
	inc hl			;4bfa
	inc de			;4bfb
	ld a,(de)			;4bfc   ; el numero de sprite (dibujo)
	ld (hl),a			;4bfd   ; el dibujo
	inc hl			;4bfe
	inc de			;4bff
	ld a,(de)			;4c00   ; y el color (con CC)
	ld (hl),a			;4c01   ; el color
	inc hl			;4c02
	inc de			;4c03
	jr L_4BEE		;4c04
L_4C06:
	ld (0c800h),hl		;4c06   ; la siguiente libre
	ret			;4c09
sprites_al_vdp:		; El bufer de 0xCC00 a la tabla de atributos (0x7E00) con la Y 216 al final, y el color de cada sprite 16 veces en 0x7C00
	ld a,000h		;4c0a
	ld (0c863h),a		;4c0c   ; ya no hace falta mandarlo
	ld (0d4d7h),a		;4c0f
	ld hl,(0c800h)		;4c12   ; detras del ultimo, la Y 216: se acabo
	ld (hl),0d8h		;4c15
	push hl			;4c17
	ld hl,0cc00h		;4c18   ; los 32 sprites (128 bytes) a 0x7E00
	ld de,07e00h		;4c1b
	ld bc,00080h		;4c1e
	call a_vram		;4c21
	ld hl,07c00h		;4c24   ; los colores en 0x7C00 (16 por sprite)
	call vram_escribe		;4c27
	pop hl			;4c2a
	ld a,l			;4c2b   ; cuantos sprites hay
	rra			;4c2c
	rra			;4c2d
	and 03fh		;4c2e
	ret z			;4c30
	ld b,a			;4c31
	ld hl,0cc03h		;4c32   ; el cuarto byte de cada uno: su color
	ld de,00004h		;4c35
L_4C38:
	ld a,(hl)			;4c38   ; las 16 lineas del mismo color
	out (c),a		;4c39
	out (c),a		;4c3b   ; 16 veces: una por linea del sprite
	out (c),a		;4c3d   ; (16 veces)
	out (c),a		;4c3f
	out (c),a		;4c41
	out (c),a		;4c43
	out (c),a		;4c45
	out (c),a		;4c47
	out (c),a		;4c49
	out (c),a		;4c4b
	out (c),a		;4c4d
	out (c),a		;4c4f
	out (c),a		;4c51
	out (c),a		;4c53
	out (c),a		;4c55
	out (c),a		;4c57
	add hl,de			;4c59   ; el siguiente sprite (4 bytes)
	djnz L_4C38		;4c5a   ; todos
	ret			;4c5c
teclas_repite:		; Lee las teclas y en 0xC804 deja lo nuevo y, con un cursor izquierda/derecha mantenido, lo repite cada 3 cuadros tras 8
	call lee_teclas		;4c5d
	ld a,(0d402h)		;4c60   ; lo nuevo
	ld b,a			;4c63   ; B = lo nuevo
	and 0f0h		;4c64   ; D = los botones nuevos
	ld d,a			;4c66   ; D = los botones
	ld a,b			;4c67   ; izquierda o derecha nueva: vale ya
	and 00ch		;4c68   ; izquierda o derecha nuevas
	jr nz,L_4C8C		;4c6a
	ld a,(0d401h)		;4c6c   ; izquierda o derecha mantenida
	ld c,a			;4c6f   ; C = lo pulsado
	and 00ch		;4c70   ; mantenidas
	jr z,L_4C8C		;4c72
	ld a,(0c803h)		;4c74   ; cada 3 cuadros (tras los 8 primeros) vale otra vez
	dec a			;4c77   ; cuenta
	ld (0c803h),a		;4c78
	jr nz,L_4C87		;4c7b
	ld a,003h		;4c7d   ; 3 cuadros
	ld (0c803h),a		;4c7f
	ld a,c			;4c82   ; vale otra vez
	and 00ch		;4c83
	or d			;4c85
	ld d,a			;4c86
L_4C87:
	ld a,d			;4c87   ; 0xC804: las teclas para mover la pareja
	ld (0c804h),a		;4c88
	ret			;4c8b
L_4C8C:
	ld a,008h		;4c8c   ; nueva: 8 cuadros hasta repetir
	ld (0c803h),a		;4c8e
	ld a,b			;4c91
	and 00ch		;4c92
	or d			;4c94
	ld d,a			;4c95
	jp L_4C87		;4c96
espera_boton:		; Espera a que se pulse espacio o SHIFT
	call espera_cuadro		;4c99
	call lee_teclas		;4c9c
	ld a,(0d402h)		;4c9f
	and 030h		;4ca2   ; espacio o SHIFT
	jr z,espera_boton		;4ca4
	ret			;4ca6
objetos_a_cero:		; Los 32 objetos de 0xD000 (32 bytes cada uno) a cero
	ld hl,0d000h		;4ca7   ; 0xD000-0xD3FF
	ld de,0d001h		;4caa
	ld bc,003ffh		;4cad
	ld (hl),000h		;4cb0   ; a cero
	ldir		;4cb2
	ret			;4cb4
objetos:		; Mueve los 32 objetos: cada uno salta a la rutina de su tipo (byte 0) por la tabla de m01:51B9 con IX en el
	ld ix,0d000h		;4cb5
	ld b,020h		;4cb9   ; 32 objetos de 32 bytes
L_4CBB:
	push bc			;4cbb
	ld a,(ix+000h)		;4cbc   ; el tipo (byte 0)
	ld l,a			;4cbf
	ld h,000h		;4cc0
	add hl,hl			;4cc2
	ld bc,051b9h		;4cc3   ; su rutina en la tabla
	add hl,bc			;4cc6
	ld a,(hl)			;4cc7
	inc hl			;4cc8
	ld h,(hl)			;4cc9
	ld l,a			;4cca
	ld bc,objeto_siguiente		;4ccb   ; la vuelta, al siguiente
	push bc			;4cce
	jp (hl)			;4ccf
objeto_siguiente:		; La vuelta de cada objeto (apilada por m01:4CB5)
	ld bc,00020h		;4cd0   ; IX al siguiente
	add ix,bc		;4cd3
	pop bc			;4cd5
	djnz L_4CBB		;4cd6
	ret			;4cd8
borra_cartel:		; Repone el fondo del centro del tablero (cinco HMMM desde la pagina 1) donde va un cartel
	ld hl,04cf8h		;4cd9   ; cinco trozos de fondo de la pagina 1 al centro del tablero
	call orden_vdp_hl		;4cdc
	ld hl,04d07h		;4cdf   ; el segundo
	call orden_vdp_hl		;4ce2
	ld hl,04d16h		;4ce5   ; el tercero
	call orden_vdp_hl		;4ce8
	ld hl,04d25h		;4ceb   ; el cuarto
	call orden_vdp_hl		;4cee
	ld hl,04d34h		;4cf1   ; el quinto
	call orden_vdp_hl		;4cf4
	ret			;4cf7

; ----------------------------------------------------------------------
; DATOS ordenes_cartel: Las cinco ordenes HMMM de m01:4CD9
;   0x4cf8..0x4d43  (75 bytes)
DATA_ordenes_cartel:
	defb 0a0h,000h,0d8h,001h,07ch,000h,038h,000h,060h,000h,008h,000h,000h,000h,0d0h,0a0h	; 4cf8  ....|.8.`.......
	defb 000h,0e0h,001h,07ch,000h,040h,000h,060h,000h,010h,000h,000h,000h,0d0h,0a0h,000h	; 4d08  ...|.@.`........
	defb 0e0h,001h,07ch,000h,050h,000h,060h,000h,010h,000h,000h,000h,0d0h,0a0h,000h,0e0h	; 4d18  ..|.P.`.........
	defb 001h,07ch,000h,060h,000h,060h,000h,010h,000h,000h,000h,0d0h,0a0h,000h,0f0h,001h	; 4d28  .|.`.`..........
	defb 07ch,000h,070h,000h,060h,000h,008h,000h,000h,000h,0d0h	; 4d38  |.p.`......

; ======================================================================
; CODIGO 0x4d43..0x4d99  (86 bytes)
; ======================================================================


cartel:		; Un cartel de 2 lineas de 10 letras (HL: m01:4E1D...) en el centro del tablero, con su fondo
	push hl			;4d43
	call borra_cartel		;4d44   ; el fondo bajo el cartel
	ld hl,04d99h		;4d47   ; la orden de una letra
	ld de,0d411h		;4d4a
	ld bc,0000eh		;4d4d
	ldir		;4d50
	pop hl			;4d52
L_4D53:
	ld a,(hl)			;4d53   ; el codigo ASCII
	push hl			;4d54   ; guarda
	ld l,a			;4d55
	ld h,000h		;4d56
	ld bc,04da7h		;4d58   ; su letra en la fuente (0xFF: espacio, no se pinta)
	add hl,bc			;4d5b
	ld a,(hl)			;4d5c   ; su letra
	cp 0ffh		;4d5d   ; espacio
	jr z,L_4D78		;4d5f
	ld b,a			;4d61   ; la columna: (letra & 0x1F) x 8
	rla			;4d62   ; x 8
	rla			;4d63
	rla			;4d64
	and 0f8h		;4d65
	ld (0d411h),a		;4d67   ; SX
	ld a,b			;4d6a   ; la fila: 0x2C0 + (letra / 32) x 16 de la pagina 3... (bits 5-6 a 4-5)
	rra			;4d6b   ; (la fila)
	and 030h		;4d6c
	or 0c0h		;4d6e   ; + 0x2C0
	ld (0d413h),a		;4d70   ; SY
	ld a,0d0h		;4d73   ; HMMM
	call orden_vdp		;4d75   ; HMMM
L_4D78:
	pop hl			;4d78
	inc hl			;4d79
	ld a,(0d415h)		;4d7a   ; 8 puntos a la derecha hasta la columna 0xD4
	add a,008h		;4d7d
	ld (0d415h),a		;4d7f
	cp 0d4h		;4d82
	jr nz,L_4D53		;4d84
	ld a,(0d417h)		;4d86   ; la segunda linea, 0x1C mas abajo
	cp 042h		;4d89
	ret nz			;4d8b
	ld a,05eh		;4d8c
	ld (0d417h),a		;4d8e
	ld a,084h		;4d91
	ld (0d415h),a		;4d93
	jp L_4D53		;4d96

; ----------------------------------------------------------------------
; DATOS orden_cartel: HMMM de una letra del cartel
;   0x4d99..0x4da7  (14 bytes)
DATA_orden_cartel:
	defb 000h,000h,0c0h,002h,084h,000h,042h,000h,008h,000h,010h,000h,000h,000h	; 4d99  ......B.......

; ----------------------------------------------------------------------
; DATOS letras_cartel: Cada codigo ASCII (desde 0) a su letra de la fuente
;   (pagina 2, linea 192; 0xFF: espacio). La Z esta dibujada (letra 0x19) pero
;   aqui va a 0xFF: un cartel con Z la dejaria en blanco (ninguno la lleva)
;   0x4da7..0x4e1d  (118 bytes)
DATA_letras_cartel:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4da7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4db7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4dc7  ................
	defb 02ah,02bh,02ch,02dh,02eh,02fh,030h,031h,032h,033h,034h,0ffh,0ffh,0ffh,0ffh,0ffh	; 4dd7  *+,-./01234.....
	defb 0ffh,000h,001h,002h,003h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh	; 4de7  ................
	defb 00fh,010h,011h,012h,013h,014h,015h,016h,017h,018h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4df7  ................
	defb 0ffh,0ffh,022h,0ffh,0ffh,024h,0ffh,023h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4e07  .."..$.#........
	defb 0ffh,0ffh,0ffh,0ffh,020h,021h	; 4e17

; ----------------------------------------------------------------------
; DATOS txt_get_ready: "  GET        READY  "
;   0x4e1d..0x4e31  (20 bytes)
DATA_txt_get_ready:
	defb 020h,020h,047h,045h,054h,020h,020h,020h,020h,020h,020h,020h,020h,052h,045h,041h	; 4e1d    GET        REA
	defb 044h,059h,020h,020h	; 4e2d

; ----------------------------------------------------------------------
; DATOS txt_coffee_break: " COFFEE       BREAK " (la pausa)
;   0x4e31..0x4e45  (20 bytes)
DATA_txt_coffee_break:
	defb 020h,043h,04fh,046h,046h,045h,045h,020h,020h,020h,020h,020h,020h,020h,042h,052h	; 4e31   COFFEE       BR
	defb 045h,041h,04bh,020h	; 4e41

; ----------------------------------------------------------------------
; DATOS txt_game_over: "  GAME        OVER  "
;   0x4e45..0x4e59  (20 bytes)
DATA_txt_game_over:
	defb 020h,020h,047h,041h,04dh,045h,020h,020h,020h,020h,020h,020h,020h,020h,04fh,056h	; 4e45    GAME        OV
	defb 045h,052h,020h,020h	; 4e55

; ----------------------------------------------------------------------
; DATOS txt_stage_clear: " STAGE        CLEAR "
;   0x4e59..0x4e6d  (20 bytes)
DATA_txt_stage_clear:
	defb 020h,053h,054h,041h,047h,045h,020h,020h,020h,020h,020h,020h,020h,020h,043h,04ch	; 4e59   STAGE        CL
	defb 045h,041h,052h,020h	; 4e69

; ----------------------------------------------------------------------
; DATOS txt_name_entry: "NAME ENTRY          "
;   0x4e6d..0x4e81  (20 bytes)
DATA_txt_name_entry:
	defb 04eh,041h,04dh,045h,020h,045h,04eh,054h,052h,059h,020h,020h,020h,020h,020h,020h	; 4e6d  NAME ENTRY
	defb 020h,020h,020h,020h	; 4e7d

; ======================================================================
; CODIGO 0x4e81..0x4eaa  (41 bytes)
; ======================================================================


pausa:		; STOP: sin sprites, COFFEE BREAK hasta otro STOP; luego el tablero de nuevo
	ld a,(0d402h)		;4e81   ; STOP recien pulsado?
	and 080h		;4e84
	ret z			;4e86
	call sprites_no		;4e87   ; sin sprites
	ld hl,059d7h		;4e8a   ; el fondo del tablero (m01:59D7)
	call orden_vdp_hl		;4e8d
	ld hl,04e31h		;4e90   ; COFFEE BREAK
	call cartel		;4e93
L_4E96:
	call espera_cuadro		;4e96   ; espera otro STOP
	call lee_teclas		;4e99
	ld a,(0d402h)		;4e9c
	and 080h		;4e9f
	jr z,L_4E96		;4ea1
	call sprites_si		;4ea3   ; los sprites otra vez
	call pinta_tablero		;4ea6   ; y el tablero
	ret			;4ea9

; ----------------------------------------------------------------------
; DATOS paleta_titulo: La paleta del titulo (16 x 2 bytes: 0RRR0BBB, 00000GGG)
;   0x4eaa..0x4eca  (32 bytes)
DATA_paleta_titulo:
	defb 000h,000h,000h,000h,070h,000h,070h,005h,007h,003h,075h,006h,074h,005h,030h,000h	; 4eaa  ....p.p...u.t.0.
	defb 060h,003h,050h,006h,030h,004h,057h,006h,050h,000h,044h,004h,066h,006h,077h,007h	; 4eba  `.P.0.W.P.D.f.w.

; ----------------------------------------------------------------------
; DATOS paleta_final: La paleta del final (m01:6461)
;   0x4eca..0x4eea  (32 bytes)
DATA_paleta_final:
	defb 000h,000h,001h,003h,007h,003h,070h,000h,004h,003h,007h,002h,007h,000h,006h,000h	; 4eca  ......p.........
	defb 005h,000h,000h,004h,000h,004h,077h,000h,060h,003h,033h,003h,000h,000h,077h,007h	; 4eda  ......w.`.3...w.

; ----------------------------------------------------------------------
; DATOS paleta_partida: La paleta de la partida y de la tabla
;   0x4eea..0x4f0a  (32 bytes)
DATA_paleta_partida:
	defb 000h,000h,000h,000h,070h,004h,070h,006h,077h,000h,075h,006h,007h,004h,070h,003h	; 4eea  ....p.p.w.u...p.
	defb 050h,000h,073h,004h,072h,005h,070h,000h,043h,004h,055h,005h,007h,006h,077h,007h	; 4efa  P.s.r.p.C.U...w.

; ----------------------------------------------------------------------
; DATOS paleta_creditos: La paleta de los creditos
;   0x4f0a..0x4f2a  (32 bytes)
DATA_paleta_creditos:
	defb 000h,000h,077h,007h,077h,004h,077h,007h,077h,000h,077h,000h,077h,000h,077h,000h	; 4f0a  ..w.w.w.w.w.w.w.
	defb 077h,000h,077h,000h,077h,007h,077h,000h,077h,000h,077h,000h,077h,000h,077h,007h	; 4f1a  w.w.w.w.w.w.w.w.

; ----------------------------------------------------------------------
; DATOS dibujos_sprites: Los 55 dibujos hechos de sprites: puntero a su lista
;   (m01:4BDD)
;   0x4f2a..0x4f98  (110 bytes)
DATA_dibujos_sprites:
	defb 098h,04fh,099h,04fh,0a2h,04fh,0abh,04fh,0b4h,04fh,0bdh,04fh,0c6h,04fh,0cfh,04fh	; 4f2a  .O.O.O.O.O.O.O.O
	defb 0d8h,04fh,0e1h,04fh,0eah,04fh,0f3h,04fh,0fch,04fh,005h,050h,00eh,050h,017h,050h	; 4f3a  .O.O.O.O.O.P.P.P
	defb 020h,050h,029h,050h,032h,050h,03bh,050h,044h,050h,04dh,050h,056h,050h,05fh,050h	; 4f4a   P)P2P.PDPMPVP_P
	defb 068h,050h,029h,050h,032h,050h,03bh,050h,044h,050h,04dh,050h,056h,050h,05fh,050h	; 4f5a  hP)P2P.PDPMPVP_P
	defb 068h,050h,071h,050h,07ah,050h,083h,050h,08ch,050h,083h,050h,08ch,050h,095h,050h	; 4f6a  hPqPzP.P.P.P.P.P
	defb 09eh,050h,0a7h,050h,0b8h,050h,0c9h,050h,0dah,050h,0ebh,050h,0fch,050h,00dh,051h	; 4f7a  .P.P.P.P.P.P.P.Q
	defb 016h,051h,030h,051h,039h,051h,01fh,051h,042h,051h,083h,051h,0a8h,051h	; 4f8a  .Q0Q9Q.QBQ.Q.Q

; ----------------------------------------------------------------------
; DATOS listas_sprites: Las listas: (dy, dx, dibujo, color) por sprite, 0x80
;   acaba; el color con 0x40 (CC) se suma al del sprite anterior. FALLO: el
;   globo (0x2B, 0x2C, en 0x50D5 y 0x50E6) pide para la cesta el sprite 0xEA,
;   que en 16 x 16 es el 0xE8 otra vez (el VDP no mira los 2 bits bajos): la
;   cesta sale toda del color 0x0F (6 OR 0x0F) y el patron 0xEC / 0xFC (13
;   puntos) no se ve nunca; el 0x2D si pide el 0xEC. El cohete (0x29, 0x2A)
;   tambien pide 0xEA / 0xFA, pero con el color 0 y su 0xEC esta vacio
;   0x4f98..0x51b9  (545 bytes)
DATA_listas_sprites:
	defb 080h,0fdh,0feh,000h,007h,0fdh,0feh,004h,04ah,080h,0fdh,0feh,080h,007h,0fdh,0feh	; 4f98  ........J.......
	defb 084h,04ah,080h,0fdh,0feh,030h,007h,0fdh,0feh,034h,04ah,080h,0fdh,0feh,0b0h,007h	; 4fa8  .J...0...4J.....
	defb 0fdh,0feh,0b4h,04ah,080h,0fdh,0feh,008h,007h,0fdh,0feh,00ch,04ah,080h,0fdh,0feh	; 4fb8  ...J........J...
	defb 088h,007h,0fdh,0feh,08ch,04ah,080h,0fdh,0feh,038h,007h,0fdh,0feh,03ch,04ah,080h	; 4fc8  .....J...8...<J.
	defb 0fdh,0feh,0b8h,007h,0fdh,0feh,0bch,04ah,080h,0fdh,0feh,010h,007h,0fdh,0feh,014h	; 4fd8  .......J........
	defb 04ah,080h,0fdh,0feh,090h,007h,0fdh,0feh,094h,04ah,080h,0fdh,0feh,040h,007h,0fdh	; 4fe8  J........J...@..
	defb 0feh,044h,04ah,080h,0fdh,0feh,0c0h,007h,0fdh,0feh,0c4h,04ah,080h,0fdh,0feh,018h	; 4ff8  .DJ........J....
	defb 007h,0fdh,0feh,01ch,04ah,080h,0fdh,0feh,098h,007h,0fdh,0feh,09ch,04ah,080h,0fdh	; 5008  ....J........J..
	defb 0feh,048h,007h,0fdh,0feh,04ch,04ah,080h,0fdh,0feh,0c8h,007h,0fdh,0feh,0cch,04ah	; 5018  .H...LJ........J
	defb 080h,0fdh,0feh,020h,007h,0fdh,0feh,024h,04ah,080h,0fdh,0feh,0a0h,007h,0fdh,0feh	; 5028  ... ...$J.......
	defb 0a4h,04ah,080h,0fdh,0feh,050h,007h,0fdh,0feh,054h,04ah,080h,0fdh,0feh,0d0h,007h	; 5038  .J...P...TJ.....
	defb 0fdh,0feh,0d4h,04ah,080h,0fdh,0feh,028h,007h,0fdh,0feh,02ch,04ah,080h,0fdh,0feh	; 5048  ...J...(...,J...
	defb 0a8h,007h,0fdh,0feh,0ach,04ah,080h,0fdh,0feh,058h,007h,0fdh,0feh,05ch,04ah,080h	; 5058  .....J...X...\J.
	defb 0fdh,0feh,0d8h,007h,0fdh,0feh,0dch,04ah,080h,000h,000h,060h,006h,000h,000h,064h	; 5068  .......J...`...d
	defb 04eh,080h,000h,000h,068h,006h,000h,000h,06ch,04eh,080h,000h,0fch,060h,006h,000h	; 5078  N...h...lN...`..
	defb 0fch,064h,04eh,080h,000h,0fch,068h,006h,000h,0fch,06ch,04eh,080h,000h,000h,060h	; 5088  .dN...h...lN...`
	defb 006h,000h,000h,064h,04eh,080h,000h,000h,068h,006h,000h,000h,06ch,04eh,080h,000h	; 5098  ...dN...h...lN..
	defb 000h,0e0h,002h,000h,000h,0e4h,04fh,010h,000h,0e8h,00bh,010h,000h,0eah,040h,080h	; 50a8  ......O.......@.
	defb 000h,000h,0f0h,002h,000h,000h,0f4h,04fh,010h,000h,0f8h,00bh,010h,000h,0fah,040h	; 50b8  .......O.......@
	defb 080h,000h,000h,0e0h,002h,000h,000h,0e4h,04fh,010h,000h,0e8h,006h,010h,000h,0eah	; 50c8  ........O.......
	defb 04fh,080h,000h,000h,0f0h,002h,000h,000h,0f4h,04fh,010h,000h,0f8h,006h,010h,000h	; 50d8  O........O......
	defb 0fah,04fh,080h,000h,000h,0e0h,006h,000h,000h,0e4h,04fh,010h,000h,0e8h,006h,010h	; 50e8  .O........O.....
	defb 000h,0ech,04fh,080h,000h,000h,0f0h,006h,000h,000h,0f4h,04fh,010h,000h,0f8h,006h	; 50f8  ..O........O....
	defb 010h,000h,0fch,04fh,080h,0fch,0feh,070h,006h,0fch,0feh,074h,04dh,080h,0feh,0feh	; 5108  ...O...p...tM...
	defb 078h,00dh,0feh,0feh,07ch,04fh,080h,0feh,0feh,078h,00dh,0feh,0feh,07ch,04fh,0f0h	; 5118  x...|O...x...|O.
	defb 0feh,078h,00dh,0f0h,0feh,07ch,04fh,080h,0fch,0feh,070h,006h,0fch,0feh,074h,04eh	; 5128  .x...|O...p...tN
	defb 080h,0fch,0feh,078h,006h,0fch,0feh,07ch,04eh,080h,0e0h,0e0h,068h,00bh,0f0h,0e0h	; 5138  ...x...|N...h...
	defb 070h,00bh,000h,0e0h,078h,00bh,010h,0e0h,080h,00bh,0e0h,0f0h,088h,00bh,0f0h,0f0h	; 5148  p...x...........
	defb 090h,00bh,000h,0f0h,098h,00bh,010h,0f0h,0a0h,00bh,0e0h,000h,0a8h,00bh,0f0h,000h	; 5158  ................
	defb 0b0h,00bh,000h,000h,0b8h,00bh,010h,000h,0c0h,00bh,0e0h,010h,0c8h,00bh,0f0h,010h	; 5168  ................
	defb 0d0h,00bh,000h,010h,0d8h,00bh,010h,010h,0e0h,00bh,080h,0e8h,0e8h,020h,00bh,0f8h	; 5178  ............. ..
	defb 0e8h,028h,00bh,008h,0e8h,030h,00bh,0e8h,0f8h,038h,00bh,0f8h,0f8h,040h,00bh,008h	; 5188  .(...0...8...@..
	defb 0f8h,048h,00bh,0e8h,008h,050h,00bh,0f8h,008h,058h,00bh,008h,008h,060h,00bh,080h	; 5198  .H...P...X...`..
	defb 0f0h,0f0h,000h,00bh,000h,0f0h,008h,00bh,0f0h,000h,010h,00bh,000h,000h,018h,00bh	; 51a8  ................
	defb 080h	; 51b8

; ----------------------------------------------------------------------
; DATOS tipos_objeto: La rutina de cada uno de los 24 tipos de objeto
;   0x51b9..0x51e9  (48 bytes)
DATA_tipos_objeto:
	defb 0e9h,051h,061h,052h,0d7h,052h,0b8h,054h,0b2h,055h,051h,056h,0e6h,059h,076h,057h	; 51b9  .QaR.R.T.UQV.YvW
	defb 016h,05dh,0ach,05eh,03ah,05fh,07dh,05fh,0ech,068h,05dh,069h,076h,069h,0c1h,067h	; 51c9  .].^:_}_.h]ivi.g
	defb 00ah,068h,048h,068h,09ah,068h,0a9h,066h,05dh,069h,0f2h,066h,04dh,067h,00dh,066h	; 51d9  .hHh.h.f]i.fMg.f

; ======================================================================
; CODIGO 0x51e9..0x525e  (117 bytes)
; ======================================================================


obj_nada:		; Tipo 0: el objeto libre
	ret			;51e9
cae_rapido:		; Mueve la Y: con abajo pulsado a 0x80 (4 puntos por cuadro), si no a su velocidad (IX+6)
	ld a,(0d401h)		;51ea
	and 002h		;51ed   ; abajo
	jr z,L_521E		;51ef
	ld a,080h		;51f1   ; 4 puntos por cuadro
	jp L_5221		;51f3
mueve_y:		; Suma la velocidad (IX+6 con signo, en 1/32 de punto) a la Y (IX+2 entera, IX+3 fraccion)
	ld a,(ix+006h)		;51f6
	and a			;51f9
	jp p,L_521E		;51fa   ; hacia arriba (negativa)
	jp L_5200		;51fd
L_5200:
	ld a,(ix+006h)		;5200   ; velocidad x 8 con signo: B C = la parte entera y la fraccion
	rlca			;5203
	rlca			;5204
	rlca			;5205
	ld b,a			;5206
	and 0f8h		;5207
	ld c,a			;5209
	ld a,b			;520a
	and 007h		;520b
	or 0f8h		;520d
	ld b,a			;520f
	ld h,(ix+002h)		;5210   ; la Y en 8.8
	ld l,(ix+003h)		;5213
	add hl,bc			;5216
	ld (ix+002h),h		;5217
	ld (ix+003h),l		;521a
	ret			;521d
L_521E:
	ld a,(ix+006h)		;521e   ; hacia abajo
L_5221:
	rlca			;5221   ; hacia abajo: velocidad x 8
	rlca			;5222
	rlca			;5223
	ld b,a			;5224
	and 0f8h		;5225   ; C = la fraccion
	ld c,a			;5227
	ld a,b			;5228   ; B = la parte entera
	and 007h		;5229
	ld b,a			;522b
	ld h,(ix+002h)		;522c   ; la Y en 8.8
	ld l,(ix+003h)		;522f
	add hl,bc			;5232   ; mas la velocidad
	ld (ix+002h),h		;5233   ; guardada
	ld (ix+003h),l		;5236
	ret			;5239
mueve:		; X (IX+4) + IX+7, la Y con su velocidad, y la velocidad + IX+8 (frena o acelera)
	ld a,(ix+007h)		;523a
	add a,(ix+004h)		;523d   ; la X
	ld (ix+004h),a		;5240
	call mueve_y		;5243
	ld a,(ix+006h)		;5246   ; la velocidad cambia
	add a,(ix+008h)		;5249
	ld (ix+006h),a		;524c
	ret			;524f
especial_tipo:		; (desde m01:5276, jr z) la pareja de la caja es una especial: el objeto pasa al tipo de m01:525E segun cual (0x0C, 0x0F o 0x13)
	ld l,(ix+02dh)		;5250   ; cual especial (0-2)
	ld h,000h		;5253
	ld bc,0525eh		;5255   ; su tipo en m01:525E
	add hl,bc			;5258
	ld a,(hl)			;5259
	ld (ix+000h),a		;525a   ; el objeto cambia de tipo
	ret			;525d

; ----------------------------------------------------------------------
; DATOS tipos_especial: El tipo del objeto para cada especial (0xC81C = 0, 1,
;   2): 0x0C sube el tablero, 0x0F taladra, 0x13 borra una fila
;   0x525e..0x5261  (3 bytes)
DATA_tipos_especial:
	defb 00ch,00fh,013h	; 525e

; ======================================================================
; CODIGO 0x5261..0x534a  (233 bytes)
; ======================================================================


obj_pareja_llega:		; Tipo 1: LA PAREJA DE PIEZAS NUEVA: toma la de la caja (IX+2C, 2D, la del objeto 7); si la columna de entrada esta ocupada (0xC716) es el final (m01:5E91); entra por arriba frenando 60 cuadros y pasa al tipo 2
	ld a,(ix+001h)		;5261   ; ya entrando?
	and a			;5264   ; ya entrando
	jr nz,L_52B3		;5265   ; si: sigue entrando
	ld hl,0c716h		;5267   ; la casilla de entrada (fila 1, columna 6) ocupada: se acabo
	ld a,(hl)			;526a   ; la casilla de entrada
	and a			;526b
	jp nz,se_acabo		;526c   ; ocupada: se acabo
	ld a,(ix+02ch)		;526f   ; la pareja de la caja (el objeto 1: IX + 0x20 + 0x0C)
	ld (ix+00ch),a		;5272   ; la primera
	inc a			;5275   ; 0xFF: una especial (m01:5250)
	jr z,$-38		;5276   ; especial: su tipo
	ld a,(ix+02dh)		;5278   ; la segunda
	ld (ix+00dh),a		;527b
	ld a,00ch		;527e   ; Y = 12, X = 0xE8: arriba a la derecha (la tuberia de entrada)
	ld (ix+002h),a		;5280   ; Y
	ld a,0e8h		;5283   ; X
	ld (ix+004h),a		;5285
	xor a			;5288   ; sin giro
	ld (ix+003h),a		;5289   ; fraccion de la Y
	ld (ix+005h),a		;528c   ; el giro
	ld (ix+00bh),a		;528f   ; el paso del giro
	inc a			;5292
	ld (ix+001h),a		;5293   ; en marcha
	ld a,001h		;5296   ; frena 1 por cuadro
	ld (ix+008h),a		;5298   ; IX+8
	ld a,0e4h		;529b   ; empieza subiendo a 0xE4 (-28)
	ld (ix+006h),a		;529d   ; IX+6
	ld a,0ffh		;52a0   ; y hacia la izquierda 1 punto por cuadro
	ld (ix+007h),a		;52a2   ; IX+7
	ld a,03ch		;52a5   ; 60 cuadros asi
	ld (ix+009h),a		;52a7   ; IX+9
	ld a,017h		;52aa   ; el sonido 0x17
	call suena		;52ac   ; el sonido 0x17
	xor a			;52af
	ld (ix+021h),a		;52b0   ; el objeto 1 (la caja) a 0: saca la siguiente
L_52B3:
	ld a,(0d080h)		;52b3   ; con la visita en pantalla, quieta
	and a			;52b6   ; con alguien cruzando no se mueve, solo se pinta
	jp nz,pinta_pareja		;52b7
	call mueve		;52ba
	ld a,(ix+009h)		;52bd   ; al acabar los 60 cuadros, tipo 2
	dec a			;52c0
	ld (ix+009h),a		;52c1
	jp nz,pinta_pareja		;52c4   ; aun no
	ld a,(ix+000h)		;52c7   ; tipo siguiente (2)
	inc a			;52ca
	ld (ix+000h),a		;52cb
	ld a,(0c802h)		;52ce   ; con la velocidad de caida de la fase
	ld (ix+006h),a		;52d1
	jp pinta_pareja		;52d4
obj_pareja:		; Tipo 2: LA PAREJA CAYENDO: si toca abajo, tipo 3; si no, abajo rapido, izquierda/derecha, girar y se pinta
	call toca		;52d7   ; algo debajo?
	and a			;52da
	jp nz,pareja_toca		;52db
	call cae_rapido		;52de   ; baja
	call lado		;52e1   ; izquierda o derecha
	call gira		;52e4   ; gira
	call pinta_pareja		;52e7
	ret			;52ea
pinta_pareja:		; Las dos piezas (IX+0C y IX+0D) en su sitio, la segunda al lado segun el giro (IX+5) con el giro a medias de IX+0B (m01:534A)
	ld a,(ix+00bh)		;52eb   ; IX+0B: el paso del giro en curso (0-15); IX+5 el giro (0-3)
	ld b,a			;52ee
	and 003h		;52ef
	jr nz,L_52FD		;52f1
	ld a,b			;52f3   ; con el giro acabado (paso = giro x 4) no se mueve
	rra			;52f4
	rra			;52f5
	and 003h		;52f6
	sub (ix+005h)		;52f8
	jr z,L_5305		;52fb
L_52FD:
	ld a,b			;52fd   ; un paso mas
	inc a			;52fe
	and 00fh		;52ff
	ld (ix+00bh),a		;5301
	ld b,a			;5304
L_5305:
	push bc			;5305   ; B = el paso
	ld a,(ix+00ch)		;5306   ; la primera pieza: su dibujo (tipo x 4 con el paso, de 1 a 0x20)
	rla			;5309   ; tipo x 4
	rla			;530a
	and 01ch		;530b   ; tipo x 4 (0-0x1C)
	ld c,a			;530d
	add a,b			;530e   ; mas el paso del giro (0-15)
	and 00fh		;530f   ; el paso, en los 4 bits de abajo
	ld b,a			;5311
	ld a,c			;5312   ; con el bit 4 del tipo
	and 010h		;5313   ; (los tipos 4 y mas)
	or b			;5315
	inc a			;5316   ; los dibujos empiezan en 1
	ld b,(ix+002h)		;5317   ; en su Y y X
	ld c,(ix+004h)		;531a   ; X
	call pon_sprite		;531d   ; al bufer
	pop bc			;5320
	ld l,b			;5321   ; la segunda va donde dice m01:534A para el paso
	ld h,000h		;5322   ; el paso x 2
	ld d,b			;5324   ; D = el paso
	add hl,hl			;5325   ; 2 bytes por paso
	ld bc,0534ah		;5326
	add hl,bc			;5329
	ld a,(hl)			;532a   ; dy
	add a,(ix+002h)		;532b   ; Y de la segunda
	ld b,a			;532e   ; Y
	inc hl			;532f
	ld a,(hl)			;5330   ; dx
	add a,(ix+004h)		;5331   ; X de la segunda
	ld c,a			;5334   ; X
	ld a,(ix+00dh)		;5335   ; su dibujo
	rla			;5338   ; tipo x 4
	rla			;5339
	and 01ch		;533a   ; tipo x 4
	ld e,a			;533c
	add a,d			;533d   ; mas el paso
	and 00fh		;533e   ; 4 bits
	ld d,a			;5340
	ld a,e			;5341
	and 010h		;5342   ; los tipos 4 y mas
	or d			;5344
	inc a			;5345   ; desde 1
	call pon_sprite		;5346   ; al bufer
	ret			;5349

; ----------------------------------------------------------------------
; DATOS giro: Donde va la segunda pieza en cada uno de los 16 pasos del giro
;   (dy, dx)
;   0x534a..0x536a  (32 bytes)
DATA_giro:
	defb 0f4h,000h,0f6h,005h,0f8h,008h,0fbh,00ah,000h,00ch,005h,00ah,008h,008h,00ah,005h	; 534a  ................
	defb 00ch,000h,00ah,0fbh,008h,0f8h,005h,0f6h,000h,0f4h,0fbh,0f6h,0f8h,0f8h,0f6h,0fbh	; 535a  ................

; ======================================================================
; CODIGO 0x536a..0x5393  (41 bytes)
; ======================================================================


gira:		; Espacio o SHIFT: gira 90 grados si hay sitio (m01:5393) y el sonido 0x10
	ld a,(0d402h)		;536a
	and 030h		;536d   ; espacio o SHIFT
	ret z			;536f   ; nada
	call casilla_arriba		;5370   ; la casilla a la que iria la segunda pieza
	ex de,hl			;5373   ; DE = la casilla
	ld a,(ix+005h)		;5374   ; el giro
	ld l,a			;5377
	ld h,000h		;5378
	ld bc,05393h		;537a   ; la tabla (m01:5393)
	add hl,bc			;537d
	ld a,(hl)			;537e
	add a,e			;537f   ; la casilla a mirar
	ld e,a			;5380
	ld a,(de)			;5381   ; ocupada: no gira
	and a			;5382   ; ocupada?
	ret nz			;5383
	ld a,(ix+005h)		;5384   ; el giro siguiente (a la derecha)
	inc a			;5387   ; + 1
	and 003h		;5388
	ld (ix+005h),a		;538a   ; el giro
	ld a,010h		;538d   ; el sonido 0x10
	call suena		;538f   ; suena
	ret			;5392

; ----------------------------------------------------------------------
; DATOS giro_mira: La casilla que mira cada giro
;   0x5393..0x5397  (4 bytes)
DATA_giro_mira:
	defb 001h,010h,0ffh,0f0h	; 5393

; ======================================================================
; CODIGO 0x5397..0x53e6  (79 bytes)
; ======================================================================


lado:		; Izquierda o derecha (con repeticion): 12 puntos si las dos casillas de ese lado estan libres; sonido 0x14
	ld a,(0c804h)		;5397
	and 00ch		;539a   ; izquierda o derecha (con la repeticion de m01:4C5D)
	ret z			;539c   ; nada
	and 008h		;539d   ; derecha
	jp nz,L_53C4		;539f   ; derecha
	call casilla_arriba		;53a2   ; izquierda: mira las casillas de la izquierda segun el giro
	ex de,hl			;53a5   ; DE = la casilla
	ld a,(ix+005h)		;53a6   ; el giro
	ld l,a			;53a9
	ld h,000h		;53aa
	ld bc,053eah		;53ac   ; la tabla de la izquierda (m01:53EA)
	add hl,bc			;53af
	ld a,(hl)			;53b0
	add a,e			;53b1   ; la casilla a mirar
	ld e,a			;53b2
	ld a,(de)			;53b3   ; lo que hay
	and a			;53b4
	ret nz			;53b5   ; ocupada
	ld a,(ix+004h)		;53b6   ; 12 puntos a la izquierda (una casilla)
	sub 00ch		;53b9
	ld (ix+004h),a		;53bb   ; X
	ld a,014h		;53be   ; el sonido 0x14
	call suena		;53c0   ; suena
	ret			;53c3
L_53C4:
	call casilla_arriba		;53c4   ; derecha
	ex de,hl			;53c7   ; DE = la casilla
	ld a,(ix+005h)		;53c8   ; el giro
	ld l,a			;53cb
	ld h,000h		;53cc
	ld bc,053e6h		;53ce   ; la tabla de la derecha (m01:53E6)
	add hl,bc			;53d1
	ld a,(hl)			;53d2
	add a,e			;53d3   ; la casilla a mirar
	ld e,a			;53d4
	ld a,(de)			;53d5   ; lo que hay
	and a			;53d6
	ret nz			;53d7   ; ocupada
	ld a,(ix+004h)		;53d8   ; 12 puntos a la derecha
	add a,00ch		;53db
	ld (ix+004h),a		;53dd   ; X
	ld a,014h		;53e0
	call suena		;53e2   ; suena
	ret			;53e5

; ----------------------------------------------------------------------
; DATOS lado_mira: Las casillas que miran a cada lado, por giro
;   0x53e6..0x53ee  (8 bytes)
DATA_lado_mira:
	defb 001h,002h,011h,001h,0ffh,0ffh,00fh,0feh	; 53e6  ........

; ======================================================================
; CODIGO 0x53ee..0x541c  (46 bytes)
; ======================================================================


toca:		; IX+0A: que piezas de la pareja tienen algo debajo (bit 0 la primera, bit 1 la segunda)
	call casilla		;53ee
	ex de,hl			;53f1   ; DE = la casilla de la primera
	ld a,(ix+005h)		;53f2   ; por el giro, las dos casillas de debajo (m01:541C)
	ld l,a			;53f5   ; el giro
	ld h,000h		;53f6
	add hl,hl			;53f8   ; 2 bytes por giro
	ld bc,0541ch		;53f9
	add hl,bc			;53fc   ; en la tabla
	ld c,(hl)			;53fd   ; la de la primera
	ld b,000h		;53fe   ; B = 0
	inc hl			;5400   ; el de la segunda
	push hl			;5401
	ld h,d			;5402   ; desde la casilla de la pieza
	ld l,e			;5403   ; HL = DE
	add hl,bc			;5404   ; la casilla de debajo
	ld a,(hl)			;5405   ; la de la primera: 1 si hay algo
	add a,0ffh		;5406   ; C si no es 0
	rla			;5408   ; a B
	pop hl			;5409
	push af			;540a
	ld l,(hl)			;540b   ; la de la segunda
	ld h,000h		;540c   ; 0
	add hl,de			;540e   ; la casilla
	ld a,(hl)			;540f   ; lo que hay
	pop bc			;5410   ; B
	add a,0ffh		;5411   ; C si no es 0
	rl b		;5413   ; con el anterior
	ld a,b			;5415   ; IX+0A: bit 0 la segunda, bit 1 la primera
	and 003h		;5416   ; dos bits
	ld (ix+00ah),a		;5418   ; IX+0A
	ret			;541b

; ----------------------------------------------------------------------
; DATOS debajo: La casilla de debajo de cada pieza, por giro
;   0x541c..0x5424  (8 bytes)
DATA_debajo:
	defb 010h,010h,010h,011h,020h,020h,010h,00fh	; 541c  ....  ..

; ======================================================================
; CODIGO 0x5424..0x5545  (289 bytes)
; ======================================================================


pareja_toca:		; Se queda en la fila (m01:5430) y se pinta
	call asienta		;5424
	jp pinta_pareja		;5427
pieza_toca:		; Lo mismo con una sola pieza
	call asienta		;542a
	jp pinta_pieza		;542d
asienta:		; Alinea a la fila, 30 cuadros de margen (IX+9), pasa al tipo siguiente y el sonido 0x11
	ld a,(ix+002h)		;5430   ; la Y en multiplo de 4
	and 0fch		;5433
	ld (ix+002h),a		;5435
	ld a,01eh		;5438   ; 30 cuadros para moverla aun
	ld (ix+009h),a		;543a
	ld a,(ix+000h)		;543d   ; el tipo siguiente (asentada)
	inc a			;5440
	ld (ix+000h),a		;5441
	ld a,(ix+005h)		;5444   ; el giro acabado
	add a,a			;5447
	add a,a			;5448
	ld (ix+00bh),a		;5449
	ld a,011h		;544c   ; el sonido 0x11
	call suena		;544e
	ret			;5451
casilla:		; HL = 0xC700 + la casilla de la pieza 1 (fila de la Y, columna de la X)
	ld a,(ix+002h)		;5452   ; la fila: (Y - 8) / 12
	sub 008h		;5455
	call entre_12		;5457
	rla			;545a
	rla			;545b
	rla			;545c
	rla			;545d
	ld h,a			;545e
	ld a,(ix+004h)		;545f   ; la columna: (X - 0x64) / 12
	sub 064h		;5462
	call entre_12		;5464
	add a,h			;5467
	ld l,a			;5468
	ld h,0c7h		;5469   ; 0xC700 + fila x 16 + columna
	ret			;546b
casilla_arriba:		; Lo mismo, 3 puntos mas arriba
	ld a,(ix+002h)		;546c
	sub 0fdh		;546f   ; (Y + 3)
	call entre_12		;5471
	rla			;5474   ; la fila x 16
	rla			;5475
	rla			;5476
	rla			;5477
	ld h,a			;5478
	ld a,(ix+004h)		;5479   ; la columna
	sub 064h		;547c
	call entre_12		;547e
	add a,h			;5481   ; mas la fila
	ld l,a			;5482
	ld h,0c7h		;5483   ; en el tablero de 0xC700
	ret			;5485
por_12:		; A x 12
	rla			;5486   ; x 4
	rla			;5487
	and 0fch		;5488
	ld b,a			;548a
	rla			;548b   ; x 8 mas x 4
	and 0f8h		;548c
	add a,b			;548e
	ret			;548f
entre_12:		; (A / 4) / 3 en 4 bits, de abajo arriba: la fila o columna de una coordenada
	ld b,000h		;5490
	rra			;5492   ; A / 4 (0-63)
	rra			;5493
	and 03fh		;5494
	sub 018h		;5496   ; la cuenta de 24, 12, 6 y 3 (division de 4 bits por restas)
	jr nc,L_549C		;5498
	add a,018h		;549a
L_549C:
	rl b		;549c
	sub 00ch		;549e
	jr nc,L_54A4		;54a0
	add a,00ch		;54a2
L_54A4:
	rl b		;54a4
	sub 006h		;54a6
	jr nc,L_54AC		;54a8
	add a,006h		;54aa
L_54AC:
	rl b		;54ac
	sub 003h		;54ae
	rl b		;54b0
	ld a,b			;54b2   ; los bits salen al reves (1 = no cupo)
	and 00fh		;54b3
	xor 00fh		;54b5
	ret			;54b7
obj_pareja_asentada:		; Tipo 3: LA PAREJA EN EL SUELO: aun se mueve durante IX+9 cuadros (abajo los acaba); si deja de tocar vuelve a caer; al acabar, se queda (m01:5504)
	ld a,(ix+009h)		;54b8
	dec a			;54bb
	ld (ix+009h),a		;54bc
	ld a,(0d401h)		;54bf   ; abajo pulsado: se acaba ya el margen
	and 002h		;54c2
	jr z,L_54CA		;54c4
	xor a			;54c6
	ld (ix+009h),a		;54c7
L_54CA:
	call toca		;54ca   ; sigue tocando?
	ld a,(ix+00ah)		;54cd
	and a			;54d0
	jr z,vuelve_a_caer		;54d1
	ld a,(ix+009h)		;54d3   ; se acabo el margen: se queda
	and a			;54d6
	jr z,deja_pareja		;54d7
	call lado		;54d9   ; aun se mueve y gira
	call gira		;54dc
	call pinta_pareja		;54df
	ret			;54e2
vuelve_a_caer:		; Ya no toca: el tipo anterior
	xor a			;54e3
	ld (ix+009h),a		;54e4
	ld a,(ix+000h)		;54e7   ; el tipo de antes: cae otra vez
	dec a			;54ea
	ld (ix+000h),a		;54eb
	ret			;54ee
pieza_girada:		; La pieza A girada como la pareja (IX+5): lo que se guarda en el tablero, 1-4 los codos y 5-6 los rectos (los rectos solo tienen dos giros)
	ld c,a			;54ef
	add a,(ix+005h)		;54f0   ; orientacion + giro (0-3)
	and 003h		;54f3
	ld b,a			;54f5
	ld a,c			;54f6   ; con el bit 2 (recto o codo)
	and 004h		;54f7
	or b			;54f9
	ld b,a			;54fa
	ld a,c			;54fb   ; los rectos: sin el bit 1 de la orientacion
	rra			;54fc
	and 002h		;54fd
	xor 0ffh		;54ff
	and b			;5501
	inc a			;5502   ; 1-8
	ret			;5503
deja_pareja:		; Las dos piezas al tablero si las dos tocan; si solo una, esa se queda y la otra sigue sola (tipo 4)
	ld a,(ix+00ah)		;5504   ; IX+0A: 3 las dos tocan, 2 la primera, 1 la segunda
	sub 002h		;5507   ; la segunda sola (1)
	jr c,$+64		;5509   ; C: solo la primera toca... (A < 2: m01:5549)
	jr z,$+102		;550b   ; 2: solo la segunda... (m01:5571)
	call casilla		;550d   ; las dos: la primera al tablero
	push hl			;5510   ; guarda la casilla
	ld a,(ix+00ch)		;5511   ; la primera girada
	call pieza_girada		;5514   ; (girada)
	ld (hl),a			;5517   ; al tablero
	call pinta_casilla		;5518   ; y pintada
	ld a,001h		;551b   ; el tablero cambio: el agua mira (0xC805)
	ld (0c805h),a		;551d   ; el agua mira
	ld l,(ix+005h)		;5520   ; la segunda, al lado segun el giro
	ld h,000h		;5523   ; al lado segun el giro
	ld bc,05545h		;5525
	add hl,bc			;5528
	ld a,(hl)			;5529
	pop hl			;552a   ; la casilla de la primera
	add a,l			;552b   ; + el desplazamiento
	ld l,a			;552c
	ld a,(ix+00dh)		;552d   ; la segunda girada
	call pieza_girada		;5530   ; (girada)
	ld (hl),a			;5533   ; al tablero
	call pinta_casilla		;5534   ; y pintada
	ld a,001h		;5537
	ld (0c805h),a		;5539
	xor a			;553c   ; tipo 1: la pareja siguiente
	ld (ix+001h),a		;553d   ; estado 0
	inc a			;5540
	ld (ix+000h),a		;5541   ; tipo 1
	ret			;5544

; ----------------------------------------------------------------------
; DATOS segunda: Donde esta la segunda pieza en el tablero, por giro
;   0x5545..0x5549  (4 bytes)
DATA_segunda:
	defb 0f0h,001h,010h,0ffh	; 5545

; ======================================================================
; CODIGO 0x5549..0x55aa  (97 bytes)
; ======================================================================


deja_segunda:		; Se queda la segunda; la primera sigue sola
	call casilla		;5549   ; la casilla de la segunda
	ex de,hl			;554c   ; DE = la casilla
	ld l,(ix+005h)		;554d   ; el giro
	ld h,000h		;5550
	ld bc,05545h		;5552   ; la tabla
	add hl,bc			;5555
	ld a,(hl)			;5556
	ld h,d			;5557
	add a,e			;5558   ; al lado
	ld l,a			;5559
	ld a,(ix+00dh)		;555a   ; la segunda
	call pieza_girada		;555d
	ld (hl),a			;5560   ; al tablero
	call pinta_casilla		;5561   ; pintada
	ld a,001h		;5564   ; el agua mira
	ld (0c805h),a		;5566
	ld a,(ix+000h)		;5569   ; tipo siguiente: la primera sigue sola
	inc a			;556c   ; tipo + 1
	ld (ix+000h),a		;556d
	ret			;5570
deja_primera:		; Se queda la primera; la segunda sigue sola (tipo 4) desde su sitio (m01:55AA)
	call casilla		;5571   ; la primera al tablero
	ld a,(ix+00ch)		;5574   ; la primera
	call pieza_girada		;5577
	ld (hl),a			;557a   ; al tablero
	call pinta_casilla		;557b   ; pintada
	ld a,001h		;557e
	ld (0c805h),a		;5580
	ld a,(ix+000h)		;5583   ; tipo siguiente (4)
	inc a			;5586
	ld (ix+000h),a		;5587
	ld a,(ix+00dh)		;558a   ; la segunda sigue sola: ahora es IX+0C
	ld (ix+00ch),a		;558d
	ld l,(ix+005h)		;5590   ; se pone donde estaba la segunda
	ld h,000h		;5593
	ld bc,055aah		;5595
	add hl,hl			;5598   ; 2 bytes por giro
	add hl,bc			;5599
	ld a,(ix+002h)		;559a   ; la Y
	add a,(hl)			;559d
	ld (ix+002h),a		;559e
	inc hl			;55a1
	ld a,(ix+004h)		;55a2   ; la X
	add a,(hl)			;55a5
	ld (ix+004h),a		;55a6
	ret			;55a9

; ----------------------------------------------------------------------
; DATOS desde_segunda: Lo que se mueve la que sigue sola, por giro
;   0x55aa..0x55b2  (8 bytes)
DATA_desde_segunda:
	defb 0f4h,000h,000h,00ch,00ch,000h,000h,0f4h	; 55aa  ........

; ======================================================================
; CODIGO 0x55b2..0x56f6  (324 bytes)
; ======================================================================


obj_pieza:		; Tipo 4: UNA PIEZA SOLA CAYENDO: lado, girar y pintar; si toca, tipo 5
	call toca_pieza		;55b2
	and 001h		;55b5   ; algo debajo
	jp nz,pieza_toca		;55b7
	call cae_rapido		;55ba
	call lado_pieza		;55bd
	call gira_pieza		;55c0
	call pinta_pieza		;55c3
	ret			;55c6
pinta_pieza:		; La pieza IX+0C con su giro
	ld a,(ix+00bh)		;55c7   ; el paso del giro hacia el giro de ahora
	ld b,a			;55ca   ; B = el paso
	rra			;55cb   ; el giro al que apunta el paso
	rra			;55cc
	and 003h		;55cd
	sub (ix+005h)		;55cf
	jr z,L_55DB		;55d2
	ld a,b			;55d4   ; aun no: un paso mas
	inc a			;55d5
	and 00fh		;55d6
	ld (ix+00bh),a		;55d8
L_55DB:
	ld a,(ix+00ch)		;55db   ; el dibujo de la pieza con el paso
	rla			;55de   ; tipo x 4
	rla			;55df
	and 01ch		;55e0
	ld c,a			;55e2
	add a,b			;55e3   ; mas el paso
	and 00fh		;55e4
	ld b,a			;55e6
	ld a,c			;55e7
	and 010h		;55e8
	or b			;55ea
	inc a			;55eb   ; desde 1
	ld b,(ix+002h)		;55ec   ; en su Y y X
	ld c,(ix+004h)		;55ef
	call pon_sprite		;55f2
	ret			;55f5
gira_pieza:		; Espacio o SHIFT: gira la pieza sola
	ld a,(0d402h)		;55f6
	and 030h		;55f9
	ret z			;55fb
	ld a,(ix+005h)		;55fc   ; sin mirar si cabe: una pieza sola gira en su casilla
	inc a			;55ff
	and 003h		;5600
	ld (ix+005h),a		;5602
	ld a,010h		;5605
	call suena		;5607
	ret			;560a
lado_pieza:		; Izquierda o derecha la pieza sola
	ld a,(0c804h)		;560b   ; izquierda o derecha (con repeticion)
	and 00ch		;560e
	ret z			;5610
	and 008h		;5611   ; derecha
	jp nz,L_562B		;5613
	call casilla_arriba		;5616   ; la casilla de la izquierda
	dec hl			;5619
	ld a,(hl)			;561a   ; ocupada: no se mueve
	and a			;561b
	ret nz			;561c
	ld a,(ix+004h)		;561d   ; una casilla a la izquierda
	sub 00ch		;5620
	ld (ix+004h),a		;5622
	ld a,014h		;5625   ; el sonido 0x14
	call suena		;5627
	ret			;562a
L_562B:
	call casilla_arriba		;562b   ; la de la derecha
	inc hl			;562e
	ld a,(hl)			;562f   ; ocupada: no
	and a			;5630
	ret nz			;5631
	ld a,(ix+004h)		;5632   ; una casilla a la derecha
	add a,00ch		;5635
	ld (ix+004h),a		;5637
	ld a,014h		;563a   ; el sonido 0x14
	call suena		;563c
	ret			;563f
toca_pieza:		; IX+0A: si la pieza sola tiene algo debajo
	call casilla		;5640
	ld a,l			;5643   ; la de debajo
	add a,010h		;5644
	ld l,a			;5646
	ld a,(hl)			;5647
	add a,0ffh		;5648   ; 1 si hay algo
	rla			;564a
	and 001h		;564b
	ld (ix+00ah),a		;564d
	ret			;5650
obj_pieza_asentada:		; Tipo 5: la pieza sola en el suelo, aun se mueve; al acabar se queda y vuelve el tipo 1
	ld a,(ix+009h)		;5651
	dec a			;5654
	ld (ix+009h),a		;5655
	ld a,(0d401h)		;5658   ; abajo: se acaba el margen
	and 002h		;565b
	jr z,L_5663		;565d
	xor a			;565f
	ld (ix+009h),a		;5660
L_5663:
	call toca_pieza		;5663   ; aun toca?
	and a			;5666
	jp z,vuelve_a_caer		;5667
	ld a,(ix+009h)		;566a   ; se acabo el margen?
	and a			;566d
	jr z,L_567A		;566e
	call lado_pieza		;5670   ; aun se mueve
	call gira_pieza		;5673
	call pinta_pieza		;5676
	ret			;5679
L_567A:
	call casilla		;567a   ; se queda en el tablero
	ld a,(ix+00ch)		;567d
	call pieza_girada		;5680
	ld (hl),a			;5683
	call pinta_casilla		;5684
	ld a,001h		;5687
	ld (0c805h),a		;5689
	xor a			;568c   ; tipo 1: la pareja siguiente
	ld (ix+001h),a		;568d
	inc a			;5690
	ld (ix+000h),a		;5691
	ret			;5694
saca_pareja:		; LA PAREJA SIGUIENTE (al objeto 7): al azar de m01:56F6; cada 20 parejas (0xC818, y 2 mas cada vez) una pieza especial de las tres por turno (0xC81C)
	ld hl,(0c818h)		;5695   ; cuantas faltan para la especial
	dec hl			;5698   ; una menos
	ld (0c818h),hl		;5699
	ld a,l			;569c   ; cero?
	or h			;569d
	jr z,L_56BE		;569e
	ld a,(0d407h)		;56a0   ; una pareja al azar
	and 07fh		;56a3   ; 0-127
	ld l,a			;56a5
	ld h,000h		;56a6
	ld de,056f6h		;56a8   ; la tabla de parejas
	add hl,de			;56ab
	ld a,(hl)			;56ac   ; la pareja
	ld l,a			;56ad   ; la segunda
	and 00fh		;56ae   ; la segunda (nibble bajo)
	ld (ix+00dh),a		;56b0
	ld a,l			;56b3   ; la primera
	rra			;56b4   ; la primera (nibble alto)
	rra			;56b5
	rra			;56b6
	rra			;56b7
	and 00fh		;56b8
	ld (ix+00ch),a		;56ba
	ret			;56bd
L_56BE:
	ld a,016h		;56be   ; la especial: el sonido 0x16
	call suena		;56c0
	ld hl,(0c81ah)		;56c3   ; la proxima, 2 parejas mas lejos que esta
	ld de,00002h		;56c6
	add hl,de			;56c9   ; + 2
	ld (0c81ah),hl		;56ca
	ld (0c818h),hl		;56cd   ; la cuenta otra vez
	ld a,0ffh		;56d0   ; IX+0C = 0xFF: especial; IX+0D: cual (0-2)
	ld (ix+00ch),a		;56d2   ; IX+0C = 0xFF
	ld a,(0c81ch)		;56d5
	ld (ix+00dh),a		;56d8   ; IX+0D = cual
	rra			;56db   ; su dibujo en la caja: los patrones 28-31 (linea 0xE7) desde la linea 0xD0 o 0xD1 de la reserva (bit 1 de cual)
	and 001h		;56dc
	add a,0d0h		;56de
	ld b,001h		;56e0   ; 1 linea
	ld d,0e7h		;56e2   ; a la 0xE7
	call copia_lineas		;56e4
	ld a,(0c81ch)		;56e7   ; la siguiente especial
	inc a			;56ea
	ld (0c81ch),a		;56eb   ; la siguiente (0-2)
	cp 003h		;56ee
	ret nz			;56f0
	xor a			;56f1   ; vuelve a la 0
	ld (0c81ch),a		;56f2
	ret			;56f5

; ----------------------------------------------------------------------
; DATOS parejas: 128 parejas al azar (el azar & 0x7F): nibble alto la primera,
;   bajo la segunda; 0-3 codos (cuatro giros), 4-5 rectos (dos giros). Las 96
;   primeras son solo de codos; los rectos solo salen en las 32 ultimas
;   0x56f6..0x5776  (128 bytes)
DATA_parejas:
	defb 001h,002h,010h,013h,020h,023h,031h,032h,001h,002h,010h,013h,020h,023h,031h,032h	; 56f6  .... #12.... #12
	defb 001h,002h,010h,013h,020h,023h,031h,032h,001h,002h,010h,013h,020h,023h,031h,032h	; 5706  .... #12.... #12
	defb 001h,002h,010h,013h,020h,023h,031h,032h,001h,002h,010h,013h,020h,023h,031h,032h	; 5716  .... #12.... #12
	defb 001h,002h,010h,013h,020h,023h,031h,032h,001h,002h,010h,013h,020h,023h,031h,032h	; 5726  .... #12.... #12
	defb 001h,002h,010h,013h,020h,023h,031h,032h,001h,002h,010h,013h,020h,023h,031h,032h	; 5736  .... #12.... #12
	defb 001h,002h,010h,013h,020h,023h,031h,032h,001h,002h,010h,013h,020h,023h,031h,032h	; 5746  .... #12.... #12
	defb 004h,015h,025h,034h,041h,042h,050h,053h,004h,015h,025h,034h,041h,042h,050h,053h	; 5756  ..%4ABPS..%4ABPS
	defb 004h,015h,025h,034h,041h,042h,050h,053h,044h,055h,044h,055h,044h,055h,044h,055h	; 5766  ..%4ABPSDUDUDUDU

; ======================================================================
; CODIGO 0x5776..0x57be  (72 bytes)
; ======================================================================


obj_caja:		; Tipo 7: LA CAJA DE LA PAREJA SIGUIENTE: pinta la pareja (o la especial, m01:57BE) en la caja mientras no esta entrando la nueva
	ld a,(ix+001h)		;5776
	and a			;5779
	jr nz,L_5794		;577a
	ld a,00ch		;577c   ; en la caja, Y = 12, X = 0xE8
	ld (ix+002h),a		;577e
	ld a,0e8h		;5781
	ld (ix+004h),a		;5783
	xor a			;5786
	ld (ix+005h),a		;5787
	ld (ix+00bh),a		;578a
	inc a			;578d
	ld (ix+001h),a		;578e
	call saca_pareja		;5791   ; su primera pareja
L_5794:
	ld a,(0d000h)		;5794   ; mientras entra una pareja o especial nueva (tipos 1, 0x0C, 0x0F, 0x13), la caja vacia
	cp 001h		;5797   ; la pareja entrando
	ret z			;5799
	cp 00ch		;579a   ; una especial entrando
	ret z			;579c
	cp 00fh		;579d   ; otra
	ret z			;579f
	cp 013h		;57a0   ; otra
	ret z			;57a2
	ld a,(ix+00ch)		;57a3   ; una pareja: como la que cae
	inc a			;57a6   ; 0xFF?
	jp nz,pinta_pareja		;57a7
	ld a,(ix+00dh)		;57aa   ; una especial: su dibujo
	ld l,a			;57ad   ; cual especial
	ld h,000h		;57ae
	ld bc,057beh		;57b0   ; la tabla
	add hl,bc			;57b3
	ld a,(hl)			;57b4
	ld b,(ix+002h)		;57b5   ; en la caja
	ld c,(ix+004h)		;57b8
	jp pon_sprite		;57bb

; ----------------------------------------------------------------------
; DATOS especiales: Los dibujos de las tres piezas especiales
;   0x57be..0x57c1  (3 bytes)
DATA_especiales:
	defb 02fh,033h,031h	; 57be

; ======================================================================
; CODIGO 0x57c1..0x57f5  (52 bytes)
; ======================================================================


pon_tablero:		; El tablero vacio (m01:57F5) a 0xC700 y, en las filas de 0xC812, las bocas: a la izquierda (columna 0) las de llegada (0x0A) y a la derecha (columna 11) las del agua (9)
	ld hl,057f5h		;57c1
	ld de,0c700h		;57c4   ; 256 bytes
	ld bc,00100h		;57c7
	ldir		;57ca
	ld a,0dbh		;57cc   ; el agua empieza abajo del todo (0xC7DB)
	ld (0d046h),a		;57ce
	ld hl,(0c812h)		;57d1   ; la columna 0, filas 2-13: llegadas
	ld de,0c720h		;57d4
	ld c,00ah		;57d7
	call L_57E4		;57d9
	ld hl,(0c812h)		;57dc   ; la columna 11: bocas del agua
	ld de,0c72bh		;57df
	ld c,009h		;57e2
L_57E4:
	ex de,hl			;57e4
	ld b,00ch		;57e5   ; 12 filas
L_57E7:
	rl e		;57e7   ; bit a bit desde el 15
	rl d		;57e9
	jr nc,L_57EE		;57eb
	ld (hl),c			;57ed
L_57EE:
	ld a,l			;57ee
	add a,010h		;57ef
	ld l,a			;57f1
	djnz L_57E7		;57f2
	ret			;57f4

; ----------------------------------------------------------------------
; DATOS tablero_vacio: 16 x 16: 0x0F la pared (columnas 0 y 11 y las dos filas
;   de abajo), 0 libre
;   0x57f5..0x58f5  (256 bytes)
DATA_tablero_vacio:
	defb 00fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,000h,000h,000h,000h	; 57f5  ................
	defb 00fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,000h,000h,000h,000h	; 5805  ................
	defb 00fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,000h,000h,000h,000h	; 5815  ................
	defb 00fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,000h,000h,000h,000h	; 5825  ................
	defb 00fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,000h,000h,000h,000h	; 5835  ................
	defb 00fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,000h,000h,000h,000h	; 5845  ................
	defb 00fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,000h,000h,000h,000h	; 5855  ................
	defb 00fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,000h,000h,000h,000h	; 5865  ................
	defb 00fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,000h,000h,000h,000h	; 5875  ................
	defb 00fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,000h,000h,000h,000h	; 5885  ................
	defb 00fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,000h,000h,000h,000h	; 5895  ................
	defb 00fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,000h,000h,000h,000h	; 58a5  ................
	defb 00fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,000h,000h,000h,000h	; 58b5  ................
	defb 00fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,000h,000h,000h,000h	; 58c5  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 58d5  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 58e5  ................

; ======================================================================
; CODIGO 0x58f5..0x59d7  (226 bytes)
; ======================================================================


pinta_casilla:		; La casilla L del tablero con la pieza A: HMMM de 12 x 12 desde la pagina 3 (linea 0x3E0; columna = pieza: 1-4 codos, 5-6 rectos, 7 bloque, 8 pared, 9 y 0x0A bocas; 0x3F0 con agua)
	push hl			;58f5   ; (L: la casilla)
	ld h,a			;58f6   ; la columna del dibujo en la pagina 3: (pieza & 0x0F) x 16
	rla			;58f7
	rla			;58f8
	rla			;58f9   ; x 16
	rla			;58fa
	and 0f0h		;58fb   ; columna de la pieza x 16
	ld l,a			;58fd   ; SX = pieza x 16
	ld a,h			;58fe   ; H = 0: pagina 0... de la pagina 3 por el byte alto de SY
	ld h,000h		;58ff
	ld (0d411h),hl		;5901   ; SX
	and 0f0h		;5904   ; la fila: 0x3E0 + (pieza & 0xF0): el estado (0x10 con agua, 0x20 marcada)
	add a,0e0h		;5906   ; + 0xE0
	ld l,a			;5908
	ld h,003h		;5909   ; de la pagina 3 (0x300)
	ld (0d413h),hl		;590b   ; SY = 0x3E0 + estado
	pop bc			;590e   ; C = la casilla
	ld a,c			;590f   ; la X: 0x64 + columna x 12
	and 00fh		;5910   ; la columna
	call por_12		;5912   ; columna x 12
	add a,064h		;5915   ; + 0x64
	ld l,a			;5917
	ld h,000h		;5918
	ld (0d415h),hl		;591a   ; DX
	ld a,c			;591d   ; la Y: 8 + fila x 12
	rra			;591e   ; la fila
	rra			;591f   ; la fila
	rra			;5920
	rra			;5921
	and 00fh		;5922
	call por_12		;5924   ; x 12
	add a,008h		;5927   ; + 8
	ld l,a			;5929
	ld h,000h		;592a
	ld (0d417h),hl		;592c   ; DY
	ld hl,0000ch		;592f   ; 12 x 12
	ld (0d419h),hl		;5932   ; NX
	ld (0d41bh),hl		;5935   ; NX = NY = 12
	xor a			;5938   ; sin argumento
	ld (0d41eh),a		;5939   ; ARG = 0
	ld a,0d0h		;593c   ; HMMM
	ld (0d41fh),a		;593e   ; la orden en su sitio
	call espera_vdp		;5941   ; sin esperar a la cola: espera y lanza
	call orden_vdp_ya		;5944   ; los 15 parametros
	ret			;5947
pinta_tablero:		; Las 14 filas de 10 casillas
	ld b,00eh		;5948   ; 14 filas de 10 (columnas 1-10)
	ld hl,0c701h		;594a
L_594D:
	ld c,00ah		;594d
L_594F:
	push hl			;594f   ; la casilla de HL
	push bc			;5950
	ld a,(hl)			;5951
	call pinta_casilla		;5952
	pop bc			;5955
	pop hl			;5956
	inc hl			;5957   ; la siguiente de la fila
	dec c			;5958
	jr nz,L_594F		;5959
	ld a,006h		;595b   ; la fila siguiente (16 - 10)
	add a,l			;595d
	ld l,a			;595e
	djnz L_594D		;595f
	ret			;5961
pinta_derecha:		; La columna de la derecha (dos casillas de ancho): las bocas del agua desde la de ahora (0xD046) hacia abajo con el dibujo 0x0A, las de encima con el 9; la pared con el 8
	ld hl,0c72bh		;5962   ; la columna 11, filas 2-13
	ld b,00ch		;5965
	ld a,(0d046h)		;5967   ; C = la casilla del agua de ahora
	ld c,a			;596a
L_596B:
	ld a,(hl)			;596b   ; pared
	cp 00fh		;596c
	jr z,L_599A		;596e
	ld a,l			;5970   ; por encima del agua: dibujo 9
	sub c			;5971
	jr c,L_5987		;5972
	ld a,00ah		;5974   ; desde el agua hacia abajo: dibujo 0x0A, en las columnas 11 y 12
	push bc			;5976
	push hl			;5977
	call pinta_casilla		;5978
	pop hl			;597b
	push hl			;597c
	inc l			;597d
	ld a,00ah		;597e
	call pinta_casilla		;5980
	pop hl			;5983
	pop bc			;5984
	jr L_59AB		;5985
L_5987:
	ld a,009h		;5987   ; la boca cerrada (9), en las columnas 11 y 12
	push bc			;5989
	push hl			;598a
	call pinta_casilla		;598b
	pop hl			;598e
	push hl			;598f
	inc l			;5990   ; la de al lado
	ld a,009h		;5991
	call pinta_casilla		;5993
	pop hl			;5996
	pop bc			;5997
	jr L_59AB		;5998
L_599A:
	ld a,008h		;599a   ; la pared: 8
	push bc			;599c   ; la pared (8), en las columnas 11 y 12
	push hl			;599d
	call pinta_casilla		;599e
	pop hl			;59a1
	push hl			;59a2
	inc l			;59a3
	ld a,008h		;59a4
	call pinta_casilla		;59a6
	pop hl			;59a9
	pop bc			;59aa
L_59AB:
	ld a,l			;59ab
	add a,010h		;59ac
	ld l,a			;59ae
	djnz L_596B		;59af
	ret			;59b1
pinta_izquierda:		; La columna de la izquierda: las bocas de llegada (dibujo 9) o la pared (8)
	ld hl,0c720h		;59b2   ; la columna 0
	ld b,00ch		;59b5
L_59B7:
	ld a,(hl)			;59b7
	cp 00fh		;59b8   ; pared?
	jr z,L_59C7		;59ba
	ld a,009h		;59bc   ; una boca de llegada: el dibujo 9
	push bc			;59be
	push hl			;59bf
	call pinta_casilla		;59c0
	pop hl			;59c3
	pop bc			;59c4
	jr L_59D0		;59c5
L_59C7:
	ld a,008h		;59c7   ; la pared: el dibujo 8
	push bc			;59c9
	push hl			;59ca
	call pinta_casilla		;59cb
	pop hl			;59ce
	pop bc			;59cf
L_59D0:
	ld a,l			;59d0
	add a,010h		;59d1
	ld l,a			;59d3
	djnz L_59B7		;59d4
	ret			;59d6

; ----------------------------------------------------------------------
; DATOS orden_pausa: HMMM del tablero (m01:4E81)
;   0x59d7..0x59e6  (15 bytes)
DATA_orden_pausa:
	defb 000h,000h,000h,000h,070h,000h,008h,000h,078h,000h,0a8h,000h,000h,000h,0c0h	; 59d7  ....p...x......

; ======================================================================
; CODIGO 0x59e6..0x5a65  (127 bytes)
; ======================================================================


obj_agua:		; Tipo 6: EL AGUA: sale de la boca mas baja de la derecha y corre por las tuberias que encuentre (m01:5AA0) cada vez que cambia el tablero (0xC805); sin bocas, se acabo
	ld a,(ix+001h)		;59e6
	and a			;59e9
	jr nz,L_5A1F		;59ea
	ld hl,0c7dbh		;59ec   ; empieza mirando abajo del todo, columna 11
L_59EF:
	ld a,(hl)			;59ef   ; una boca (9)
	and a			;59f0
	cp 009h		;59f1
	jr nz,L_5A00		;59f3
	push hl			;59f5
	ld (ix+006h),l		;59f6
	call pinta_derecha		;59f9
	pop hl			;59fc
	jp L_5A09		;59fd
L_5A00:
	ld a,l			;5a00   ; la fila de encima
	sub 010h		;5a01
	ld l,a			;5a03
	jr nc,L_59EF		;5a04
	jp se_acabo		;5a06   ; sin bocas: se acabo
L_5A09:
	ld a,001h		;5a09   ; el agua en marcha
	ld (ix+001h),a		;5a0b
	ld (ix+006h),l		;5a0e
	dec l			;5a11   ; IX+3: la casilla en la que esta (la de su izquierda)
	ld (ix+003h),l		;5a12
	ld a,003h		;5a15   ; va hacia la izquierda (3)
	ld (ix+005h),a		;5a17
	ld a,004h		;5a1a
	ld (ix+00bh),a		;5a1c
L_5A1F:
	ld a,(0c805h)		;5a1f   ; el tablero cambio: el agua avanza lo que pueda
	and a			;5a22
	call nz,agua_corre		;5a23   ; si cambio, corre
	ld a,(ix+003h)		;5a26   ; el grifo en su casilla
	call xy_casilla		;5a29   ; en su X, Y
	ld a,(ix+005h)		;5a2c   ; cambio de direccion: su dibujo
	cp (ix+00bh)		;5a2f
	call nz,agua_gira		;5a32
	ld b,(ix+009h)		;5a35   ; IX+9 cuenta cuadros (no se usa: B se pisa)
	inc b			;5a38
	ld (ix+009h),b		;5a39   ; (IX+9)
	rl b		;5a3c
	rl b		;5a3e
	rl b		;5a40
	rl b		;5a42
	ld a,(ix+005h)		;5a44   ; el dibujo del agua: 0x21 + direccion x 2
	rla			;5a47
	add a,021h		;5a48   ; 0x21-0x27
	ld b,(ix+002h)		;5a4a   ; en su sitio
	ld c,(ix+004h)		;5a4d
	jp pon_sprite		;5a50
agua_gira:		; Los patrones 24-27 del grifo (la linea 0xE6 = VRAM 0x7300) segun la direccion: una linea de la reserva del bloque 8 (m01:5A65)
	ld (ix+00bh),a		;5a53
	ld l,a			;5a56   ; la linea de la reserva segun la direccion (m01:5A65: 0xDB, 0xDA, 0xDF, 0xD9)
	ld h,000h		;5a57
	ld bc,05a65h		;5a59
	add hl,bc			;5a5c
	ld a,(hl)			;5a5d
	ld d,0e6h		;5a5e   ; a la linea 0xE6 (los patrones 24-27), 1 linea
	ld b,001h		;5a60
	jp copia_lineas		;5a62

; ----------------------------------------------------------------------
; DATOS lineas_grifo: La linea de la reserva del bloque 8 (pagina 0) con los
;   patrones del grifo para cada direccion del agua: 0xDB arriba, 0xDA
;   derecha, 0xDF abajo, 0xD9 izquierda. FALLO: la linea 0xDF esta vacia en el
;   disco: mientras el agua baja, la cabeza del agua no se ve (medido: giro 2
;   y la VRAM 0x7300-0x737F a cero)
;   0x5a65..0x5a69  (4 bytes)
DATA_lineas_grifo:
	defb 0dbh,0dah,0dfh,0d9h	; 5a65

; ======================================================================
; CODIGO 0x5a69..0x5aed  (132 bytes)
; ======================================================================


copia_lineas:		; YMMM en la pagina 0: B lineas enteras de la A a la D. Con A >= 0xC0 y D >= 0xE0 cambia patrones de sprites: la tabla esta en 0x7000 (R6 = 0x0E, linea 0xE0) y la reserva del bloque 8 en 0x6000 (linea 0xC0); una linea son 4 patrones de 16 x 16
	ld l,a			;5a69   ; SY = A (la linea de la pagina 0)
	ld h,000h		;5a6a
	ld (0d413h),hl		;5a6c
	ld l,d			;5a6f   ; DY = D
	ld (0d417h),hl		;5a70
	ld l,b			;5a73   ; NY = B
	ld (0d41bh),hl		;5a74
	ld l,000h		;5a77   ; SX = DX = 0 (L = 0, H = 0): toda la linea
	ld (0d415h),hl		;5a79
	xor a			;5a7c
	ld (0d41eh),a		;5a7d
	ld a,0e0h		;5a80   ; YMMM (0xE0): de DX al borde, la linea entera
	jp orden_vdp		;5a82
xy_casilla:		; La X y la Y de la casilla A
	ld l,a			;5a85
	and 00fh		;5a86   ; X = 0x64 + columna x 12
	call por_12		;5a88
	add a,064h		;5a8b
	ld (ix+004h),a		;5a8d
	ld a,l			;5a90   ; Y = 8 + fila x 12
	rra			;5a91
	rra			;5a92
	rra			;5a93
	rra			;5a94
	and 00fh		;5a95
	call por_12		;5a97
	add a,008h		;5a9a
	ld (ix+002h),a		;5a9c
	ret			;5a9f
agua_corre:		; El agua avanza por las piezas: la tabla de m01:5AED da el paso y la direccion nueva; cada casilla llena (bit 4) se pinta con el sonido 0x13; en la 0x0A (la salida) se hace la tuberia (m01:5B8F); si no hay paso, se vacia (m01:5B6D)
	xor a			;5aa0   ; lo mira ahora
	ld (0c805h),a		;5aa1
	ld l,(ix+003h)		;5aa4   ; la casilla del agua
	ld h,0c7h		;5aa7   ; en el tablero
	ld a,(hl)			;5aa9   ; que hay
	and a			;5aaa   ; vacia: espera
	ret z			;5aab   ; nada: espera
	cp 00ah		;5aac   ; la boca de llegada: tuberia hecha
	jp z,tuberia_hecha		;5aae
	dec a			;5ab1   ; (pieza - 1) x 4 + direccion: la entrada de m01:5AED
	rla			;5ab2   ; x 4
	rla			;5ab3   ; x 4
	and 01ch		;5ab4
	or (ix+005h)		;5ab6   ; + la direccion
	ld l,a			;5ab9   ; la entrada
	ld h,000h		;5aba
	ld bc,05aedh		;5abc
	add hl,hl			;5abf   ; 2 bytes por entrada
	add hl,bc			;5ac0   ; de m01:5AED
	ld a,(hl)			;5ac1   ; el paso; 0: no encaja
	and a			;5ac2   ; 0: no pasa
	jp z,agua_vacia		;5ac3
	ld c,(ix+003h)		;5ac6   ; la casilla siguiente
	add a,(ix+003h)		;5ac9   ; + el paso
	ld (ix+003h),a		;5acc   ; la casilla siguiente
	inc hl			;5acf
	ld a,(hl)			;5ad0   ; la direccion nueva
	ld (ix+005h),a		;5ad1   ; la direccion nueva
	ld l,c			;5ad4   ; la casilla de antes
	ld h,0c7h		;5ad5   ; la casilla de antes
	push hl			;5ad7
	ld a,(hl)			;5ad8   ; la casilla con agua (bit 4) y se pinta
	or 010h		;5ad9   ; con agua
	ld (hl),a			;5adb
	call pinta_casilla		;5adc   ; pintada
	ld a,013h		;5adf   ; el sonido 0x13
	call suena		;5ae1   ; el sonido 0x13
	ld b,006h		;5ae4   ; 6 cuadros por casilla
	call espera		;5ae6   ; 6 cuadros
	pop hl			;5ae9   ; sigue mientras pueda
	jp agua_corre		;5aea   ; la siguiente

; ----------------------------------------------------------------------
; DATOS conexiones: Por pieza (16 x 4 entradas de 2 bytes) y direccion de
;   entrada (0 arriba, 1 derecha, 2 abajo, 3 izquierda): el paso en el tablero
;   (-16, +1, +16, -1) y la direccion de salida (4 la llegada); 0 0 si no
;   pasa. m01:5AB4 solo mira las piezas 1-8 (and 0x1C); m01:5BB4 las 16 (and
;   0x3C): 9 la boca del agua, 0x0A la llegada; las 7, 8 y 0x0B-0x10 van a
;   cero
;   0x5aed..0x5b6d  (128 bytes)
DATA_conexiones:
	defb 000h,000h,000h,000h,001h,001h,0f0h,000h,001h,001h,000h,000h,000h,000h,010h,002h	; 5aed  ................
	defb 0ffh,003h,010h,002h,000h,000h,000h,000h,000h,000h,0f0h,000h,0ffh,003h,000h,000h	; 5afd  ................
	defb 0f0h,000h,000h,000h,010h,002h,000h,000h,000h,000h,001h,001h,000h,000h,0ffh,003h	; 5b0d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5b1d  ................
	defb 000h,000h,001h,001h,000h,000h,0ffh,003h,000h,000h,000h,000h,000h,000h,0ffh,004h	; 5b2d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5b3d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5b4d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5b5d  ................

; ======================================================================
; CODIGO 0x5b6d..0x5f2e  (961 bytes)
; ======================================================================


agua_vacia:		; No pasa: el agua se va de todas las casillas y vuelve a buscar desde una salida mas arriba
	ld hl,0c700h		;5b6d   ; el agua fuera de todo el tablero (bits 4-7)
	ld b,000h		;5b70
L_5B72:
	ld a,(hl)			;5b72   ; cada casilla sin los bits 4-7
	and 00fh		;5b73
	ld (hl),a			;5b75
	inc hl			;5b76
	djnz L_5B72		;5b77
	call pinta_tablero		;5b79   ; el tablero y las bocas de nuevo
	call pinta_derecha		;5b7c
	ld a,(ix+006h)		;5b7f   ; la boca siguiente hacia arriba
	sub 010h		;5b82
	ld l,a			;5b84
	ld h,0c7h		;5b85
	ld a,001h		;5b87   ; el agua vuelve a mirar
	ld (0c805h),a		;5b89
	jp L_59EF		;5b8c
tuberia_hecha:		; LA TUBERIA LLEGA: la recorre desde la boca contando piezas (0xC807) y marcando (bit 5) lo que esta encima de sus tramos que miran arriba; vacia las filas de debajo de su punto mas bajo (cuenta 0xC808 las casillas y 0xC809 los bloques marcados que habia), quita la tuberia, lo marcado se vuelve bloque (7) y cae todo
	xor a			;5b8f   ; la casilla mas baja (0xC806) a 0
	ld (0c806h),a		;5b90
	ld l,(ix+003h)		;5b93   ; la boca de llegada pintada (0x0A)
	ld a,00ah		;5b96
	call pinta_casilla		;5b98
	ld b,01eh		;5b9b   ; 30 cuadros
	call espera		;5b9d
	ld l,(ix+006h)		;5ba0   ; otra vez desde la boca del agua
	dec l			;5ba3
	ld (ix+003h),l		;5ba4
	ld b,0f7h		;5ba7   ; B = -9 (las de la columna de bocas no cuentan); C = la direccion (3, hacia la izquierda)
	ld c,003h		;5ba9
L_5BAB:
	ld l,(ix+003h)		;5bab   ; la casilla del camino
	ld h,0c7h		;5bae   ; en el tablero
	ld a,(hl)			;5bb0   ; (pieza - 1) x 4 + direccion... en m01:5AED
	dec a			;5bb1   ; su pieza - 1
	rla			;5bb2   ; (pieza - 1) x 4
	rla			;5bb3
	and 03ch		;5bb4
	or c			;5bb6   ; + la direccion
	push hl			;5bb7   ; x 4 + la direccion
	ld l,a			;5bb8   ; la entrada de la tabla
	ld h,000h		;5bb9
	ld de,05aedh		;5bbb
	add hl,hl			;5bbe   ; 2 bytes
	add hl,de			;5bbf   ; de m01:5AED
	pop de			;5bc0
	ex de,hl			;5bc1   ; HL = la casilla, DE = la entrada
	ld a,(de)			;5bc2   ; el paso
	add a,(ix+003h)		;5bc3   ; la casilla siguiente
	ld (ix+003h),a		;5bc6
	inc de			;5bc9   ; la direccion nueva
	ld a,(de)			;5bca
	ld (ix+005h),a		;5bcb   ; la direccion de salida
	cp 004h		;5bce   ; 4: la llegada
	jp z,L_5C10		;5bd0
	inc b			;5bd3   ; una pieza mas
	rla			;5bd4   ; direccion de entrada x 4 + de salida
	rla			;5bd5   ; entrada x 4
	and 00ch		;5bd6
	or c			;5bd8   ; + salida
	ld de,l5beah		;5bd9   ; la vuelta: m01:5BEA
	push de			;5bdc
	cp 00fh		;5bdd   ; los tramos que suben o bajan por un lado: lo de encima se marca
	jr z,L_5BFF		;5bdf   ; llega por abajo y sale por arriba, o al reves... (0x0F, 0x0E, 0x03)
	cp 00eh		;5be1   ; otra
	jr z,L_5BFF		;5be3
	cp 003h		;5be5   ; otra
	jr z,L_5BFF		;5be7
	pop hl			;5be9   ; otro tramo: sin marcar
L_5BEA:
	ld a,(ix+005h)		;5bea   ; la casilla mas baja del camino
	ld c,a			;5bed   ; C = la direccion de llegada
	ld a,(0c806h)		;5bee
	ld l,a			;5bf1
	ld a,(ix+003h)		;5bf2   ; la casilla mas baja hasta ahora?
	cp l			;5bf5
	jp c,L_5BAB		;5bf6
	ld (0c806h),a		;5bf9   ; esta es mas baja
	jp L_5BAB		;5bfc
L_5BFF:
	ld a,010h		;5bff   ; hacia arriba hasta la pared o una casilla con agua: marcadas (bit 5)
	add a,l			;5c01
	ld l,a			;5c02
	ld a,(hl)			;5c03
	cp 00fh		;5c04   ; la pared: acaba
	ret z			;5c06
	and 010h		;5c07   ; con agua (la tuberia): acaba
	ret nz			;5c09
	ld a,(hl)			;5c0a   ; marcada
	or 020h		;5c0b
	ld (hl),a			;5c0d
	jr L_5BFF		;5c0e
L_5C10:
	ld a,b			;5c10   ; las piezas del camino
	ld (0c807h),a		;5c11
	ld hl,0c7dah		;5c14   ; desde abajo a la derecha (fila 13, columna 10)
	ld de,00000h		;5c17
	ld a,(0c806h)		;5c1a   ; hasta la fila de debajo de la casilla mas baja del camino
	add a,00fh		;5c1d
	and 0f0h		;5c1f
	cp 0e0h		;5c21   ; si es la ultima fila, nada
	jr z,L_5C40		;5c23
	sub 006h		;5c25
	ld c,a			;5c27
L_5C28:
	ld b,00ah		;5c28
L_5C2A:
	inc d			;5c2a   ; D: los 0x27 (bloque marcado); E: lo demas
	ld a,(hl)			;5c2b
	cp 027h		;5c2c
	jr z,L_5C32		;5c2e
	dec d			;5c30
	inc e			;5c31
L_5C32:
	xor a			;5c32   ; vacia
	ld (hl),a			;5c33
	dec l			;5c34
	djnz L_5C2A		;5c35
	ld a,l			;5c37
	sub 006h		;5c38
	ld l,a			;5c3a
	cp c			;5c3b
	jr z,L_5C40		;5c3c
	jr L_5C28		;5c3e
L_5C40:
	ld a,d			;5c40   ; 0xC809 bloques, 0xC808 casillas
	ld (0c809h),a		;5c41
	ld a,e			;5c44
	ld (0c808h),a		;5c45
	push hl			;5c48
L_5C49:
	ld b,00ah		;5c49   ; lo de encima: la tuberia (bit 4) fuera
L_5C4B:
	ld a,(hl)			;5c4b
	and 010h		;5c4c
	jr z,L_5C52		;5c4e
	xor a			;5c50
	ld (hl),a			;5c51
L_5C52:
	dec l			;5c52   ; la de la izquierda
	djnz L_5C4B		;5c53
	ld a,l			;5c55   ; la fila de encima
	sub 006h		;5c56
	ld l,a			;5c58
	jr nc,L_5C49		;5c59
	pop hl			;5c5b
L_5C5C:
	ld b,00ah		;5c5c   ; y lo marcado (bit 5) se vuelve bloque (7)
L_5C5E:
	ld a,(hl)			;5c5e
	and 020h		;5c5f
	jr z,L_5C66		;5c61
	ld a,007h		;5c63
	ld (hl),a			;5c65
L_5C66:
	dec l			;5c66
	djnz L_5C5E		;5c67
	ld a,l			;5c69
	sub 006h		;5c6a
	ld l,a			;5c6c
	jr nc,L_5C5C		;5c6d
	ld hl,0cc00h		;5c6f   ; los sprites ya (sin esperar a la interrupcion)
	ld (0c800h),hl		;5c72
	call sprites_al_vdp		;5c75
cae_todo:		; Sonido 0x15 y lo de encima cae hasta que no se mueve nada (parpadeo del marco en cada paso)
	ld a,015h		;5c78
	call suena		;5c7a
L_5C7D:
	xor a			;5c7d   ; A' = 0: nada se movio
	ex af,af'			;5c7e
	ld hl,0c7dah		;5c7f   ; de abajo arriba: cada casilla con la de encima
	ld de,0c7cah		;5c82
L_5C85:
	ld b,00ah		;5c85
L_5C87:
	ld a,(hl)			;5c87   ; vacia: baja la de encima
	and a			;5c88
	jr nz,L_5C94		;5c89
	ld a,(de)			;5c8b
	ld (hl),a			;5c8c
	xor a			;5c8d
	ld (de),a			;5c8e
	ld a,(hl)			;5c8f
	and a			;5c90
	jr z,L_5C94		;5c91
	ex af,af'			;5c93   ; algo bajo: A' distinto de 0
L_5C94:
	dec hl			;5c94   ; la casilla de la izquierda
	dec de			;5c95
	djnz L_5C87		;5c96
	ld a,l			;5c98   ; la fila de encima
	sub 006h		;5c99
	ld l,a			;5c9b
	sub 010h		;5c9c
	ld e,a			;5c9e
	jr nc,L_5C85		;5c9f
	call pinta_tablero		;5ca1   ; el tablero como quedo
	ex af,af'			;5ca4   ; si bajo algo, el marco parpadea (dos HMMM de m01:6004) y otra vez
	and a			;5ca5
	jr z,suma_tuberia		;5ca6
	ld hl,06004h		;5ca8   ; el marco de un color
	call orden_vdp_hl		;5cab
	ld b,006h		;5cae
	call espera		;5cb0
	ld hl,06013h		;5cb3   ; y del otro
	call orden_vdp_hl		;5cb6
	ld b,006h		;5cb9
	call espera		;5cbb
	jp L_5C7D		;5cbe   ; otra vuelta
suma_tuberia:		; Puntos (m01:636B), una tuberia menos (0xC80D); si quedan, el agua otra vez; si no, STAGE CLEAR
	call puntos_tuberia		;5cc1
	ld a,(0c80dh)		;5cc4   ; una tuberia menos
	dec a			;5cc7
	ld (0c80dh),a		;5cc8
	jr z,fase_hecha		;5ccb
	call pinta_tuberias		;5ccd   ; la cuenta en el marcador
	xor a			;5cd0   ; el agua vuelve a buscar boca desde abajo
	ld (ix+001h),a		;5cd1
	ld hl,0c7dbh		;5cd4
L_5CD7:
	ld a,(hl)			;5cd7   ; una boca del agua (9)?
	and a			;5cd8
	cp 009h		;5cd9
	jr z,L_5CE3		;5cdb
	ld a,l			;5cdd   ; la fila de encima
	sub 010h		;5cde
	ld l,a			;5ce0
	jr nc,L_5CD7		;5ce1
L_5CE3:
	ld (ix+006h),l		;5ce3
	ld a,001h		;5ce6
	ld (0c805h),a		;5ce8
	call pinta_derecha		;5ceb
	call pinta_izquierda		;5cee
	ld sp,0d800h		;5cf1   ; al bucle con la pila limpia
	jp bucle		;5cf4
fase_hecha:		; STAGE CLEAR: la chica (m01:5FC8) 420 cuadros y el dibujo de la fase (m01:6461)
	ld hl,04e59h		;5cf7   ; STAGE CLEAR
	call cartel		;5cfa
	call chica_baila		;5cfd   ; la chica de las banderas baila
	ld bc,001a4h		;5d00   ; 420 cuadros
L_5D03:
	push bc			;5d03
	call espera_cuadro		;5d04
	call chica_paso		;5d07
	pop bc			;5d0a
	dec bc			;5d0b
	ld a,b			;5d0c
	or c			;5d0d
	jr nz,L_5D03		;5d0e
	call fundido_negro		;5d10   ; fundido y la pantalla de la fase hecha
	jp final_fase		;5d13
obj_chica_peq:		; Tipo 8: LA CHICA PEQUENA DE ARRIBA A LA DERECHA (la de las banderas en pequeno: gorro rojo y trenzas rubias) (16 x 16 en X 0xF0, Y 8, dibujos de la linea 0x3D0): con la pareja entrando cambia de dibujo; al acabarse la partida salta y cae por la pantalla (m01:5D5A)
	ld a,(ix+001h)		;5d16
	and a			;5d19
	jr nz,L_5D2E		;5d1a
	ld a,001h		;5d1c   ; el dibujo 0 en (0xF0, 8)
	ld (ix+001h),a		;5d1e
	xor a			;5d21
	ld (ix+00ch),a		;5d22
	ld hl,000f0h		;5d25
	ld de,00008h		;5d28
	call L_5E0F		;5d2b
L_5D2E:
	ld a,(0c80ah)		;5d2e   ; la partida sigue
	and a			;5d31
	jr nz,L_5D5A		;5d32
	ld a,(0d000h)		;5d34   ; una pareja entrando (tipo 1): el dibujo 1
	dec a			;5d37
	jr z,L_5D4C		;5d38
	ld a,(ix+00ch)		;5d3a   ; si no, el 0
	and a			;5d3d
	ret z			;5d3e
	xor a			;5d3f
	ld (ix+00ch),a		;5d40
	ld hl,000f0h		;5d43
	ld de,00008h		;5d46
	jp L_5E0F		;5d49
L_5D4C:
	ld a,001h		;5d4c
	ld (ix+00ch),a		;5d4e
	ld hl,000f0h		;5d51
	ld de,00008h		;5d54
	jp L_5E0F		;5d57
L_5D5A:
	ld a,(ix+001h)		;5d5a   ; se acabo la partida: salta
	and 006h		;5d5d   ; ya saltando
	jr nz,L_5D8D		;5d5f
	ld a,017h		;5d61   ; el sonido 0x17
	call suena		;5d63   ; suena
	ld a,008h		;5d66
	ld (ix+002h),a		;5d68   ; Y = 8
	ld a,0f0h		;5d6b
	ld (ix+004h),a		;5d6d   ; X = 0xF0
	xor a			;5d70
	ld (ix+003h),a		;5d71   ; fraccion
	ld a,002h		;5d74
	ld (ix+001h),a		;5d76   ; estado 2
	ld a,001h		;5d79   ; frena 1; empieza subiendo a 0xF0 (-16); hacia la izquierda 1 punto por cuadro; 32 cuadros
	ld (ix+008h),a		;5d7b   ; frena
	ld a,0f0h		;5d7e
	ld (ix+006h),a		;5d80   ; sube
	ld a,0ffh		;5d83
	ld (ix+007h),a		;5d85   ; a la izquierda
	ld a,020h		;5d88
	ld (ix+009h),a		;5d8a   ; 32 cuadros
L_5D8D:
	ld a,(ix+001h)		;5d8d   ; estado 2: saltando
	cp 002h		;5d90
	jr nz,L_5DB8		;5d92
	call chica_peq_borra		;5d94   ; el salto: dibujos 4-7
	call mueve		;5d97   ; sube frenando
	ld a,020h		;5d9a   ; el dibujo segun lo que lleva (4-7)
	sub (ix+009h)		;5d9c
	rra			;5d9f
	rra			;5da0
	rra			;5da1
	and 003h		;5da2
	add a,004h		;5da4
	call chica_peq_dibujo		;5da6
	ld a,(ix+009h)		;5da9   ; 32 cuadros
	dec a			;5dac
	ld (ix+009h),a		;5dad
	ret nz			;5db0
	ld a,(ix+001h)		;5db1   ; estado 3: cae
	inc a			;5db4
	ld (ix+001h),a		;5db5
L_5DB8:
	cp 003h		;5db8   ; cae: dibujos 7-10 al bajar; hasta la Y 0xA0
	jr nz,L_5DF1		;5dba   ; chispas
	call chica_peq_borra		;5dbc   ; borra el borde
	ld a,(ix+002h)		;5dbf   ; un punto mas abajo
	inc a			;5dc2
	ld (ix+002h),a		;5dc3   ; la Y
	rra			;5dc6   ; el dibujo segun la Y: 7-10
	rra			;5dc7   ; / 8
	rra			;5dc8
	and 003h		;5dc9
	add a,007h		;5dcb   ; + 7
	call chica_peq_dibujo		;5dcd
	ld a,(ix+002h)		;5dd0   ; hasta la Y 0xA0
	sub 0a0h		;5dd3   ; 0xA0?
	ret nz			;5dd5
	ld a,00ch		;5dd6   ; abajo: el dibujo 0x0C
	call chica_peq_dibujo		;5dd8
	ld a,090h		;5ddb   ; queda en la Y 0x90
	ld (ix+002h),a		;5ddd   ; Y
	ld a,002h		;5de0   ; la partida en el estado 2: GAME OVER
	ld (0c80ah),a		;5de2   ; GAME OVER
	ld a,(ix+001h)		;5de5   ; estado siguiente: las chispas
	inc a			;5de8
	ld (ix+001h),a		;5de9   ; el estado
	ld a,017h		;5dec
	call suena		;5dee   ; suena
L_5DF1:
	ld a,(ix+009h)		;5df1   ; las chispas: dibujos 0x0D y 0x0E cada 16 cuadros
	inc a			;5df4   ; cuenta cuadros
	ld (ix+009h),a		;5df5
	ld b,a			;5df8
	and 00fh		;5df9
	ret nz			;5dfb
	ld a,b			;5dfc   ; 0x0D o 0x0E, alternando
	rra			;5dfd
	rra			;5dfe
	rra			;5dff
	rra			;5e00
	and 001h		;5e01
	add a,00dh		;5e03
chica_peq_dibujo:		; El dibujo A de la chica pequena (16 x 16 de la pagina 3, linea 0x3D0, columna A x 16)
	ld l,(ix+004h)		;5e05
	ld h,000h		;5e08
	ld e,(ix+002h)		;5e0a
	ld d,000h		;5e0d
L_5E0F:
	ld (0d415h),hl		;5e0f   ; DX = X, DY = Y; de la pagina 3, linea 0x3D0
	ex de,hl			;5e12   ; HL = la Y
	ld (0d417h),hl		;5e13   ; DY
	ld hl,003d0h		;5e16
	ld (0d413h),hl		;5e19   ; SY = 0x3D0
	rla			;5e1c   ; x 16
	rla			;5e1d
	rla			;5e1e
	rla			;5e1f
	and 0f0h		;5e20
	ld l,a			;5e22
	ld h,000h		;5e23
	ld (0d411h),hl		;5e25   ; SX
	ld hl,00010h		;5e28   ; 16 x 16
	ld (0d419h),hl		;5e2b   ; NX
	ld (0d41bh),hl		;5e2e   ; NY
	xor a			;5e31
	ld (0d41eh),a		;5e32   ; ARG
	ld a,0d0h		;5e35   ; HMMM
	jp orden_vdp		;5e37
chica_peq_borra:		; Borra el borde que deja al moverse (tres HMMV de una linea o dos columnas)
	ld l,(ix+004h)		;5e3a   ; X e Y de la chica pequena
	ld h,000h		;5e3d   ; la X
	ld e,(ix+002h)		;5e3f   ; la Y
	ld d,000h		;5e42
	ld (0d415h),hl		;5e44   ; DX
	ex de,hl			;5e47
	ld (0d417h),hl		;5e48   ; DY
	ld hl,0000eh		;5e4b   ; HMMV de 14 x 1 (color 0): la linea de arriba
	ld (0d419h),hl		;5e4e
	ld hl,00001h		;5e51   ; 1 de alto
	ld (0d41bh),hl		;5e54
	xor a			;5e57   ; color 0
	ld (0d41eh),a		;5e58
	ld (0d41dh),a		;5e5b   ; el argumento 0
	ld a,0c0h		;5e5e   ; HMMV
	call orden_vdp		;5e60
	ld a,(0d417h)		;5e63   ; y la de abajo
	add a,00fh		;5e66   ; 15 mas abajo
	ld (0d417h),a		;5e68
	ld a,0c0h		;5e6b   ; HMMV
	call orden_vdp		;5e6d
	ld a,(0d417h)		;5e70
	sub 00fh		;5e73   ; vuelve a su Y
	ld (0d417h),a		;5e75
	ld a,(0d415h)		;5e78   ; y dos columnas a la derecha
	add a,00eh		;5e7b   ; 14 a la derecha
	ld (0d415h),a		;5e7d
	ld hl,00002h		;5e80   ; 2 x 14
	ld (0d419h),hl		;5e83
	ld hl,0000eh		;5e86   ; 14 de alto
	ld (0d41bh),hl		;5e89
	ld a,0c0h		;5e8c   ; HMMV
	jp orden_vdp		;5e8e
se_acabo:		; LA PARTIDA SE ACABA: estado 1, el objeto 0 al tipo 9, sin agua ni caja, 600 cuadros, sin sprites
	ld a,001h		;5e91   ; la partida en el estado 1
	ld (0c80ah),a		;5e93
	ld a,009h		;5e96   ; el objeto 0 pasa a GAME OVER (tipo 9)
	ld (0d000h),a		;5e98
	xor a			;5e9b   ; sin caja ni agua
	ld (0d020h),a		;5e9c
	ld (0d040h),a		;5e9f
	ld hl,00258h		;5ea2   ; 600 cuadros (en IX+2, IX+3)
	ld (0d002h),hl		;5ea5
	call sprites_no		;5ea8
	ret			;5eab
obj_game_over:		; Tipo 9: GAME OVER, la musica 0x0D y hasta 600 cuadros o un boton; records (m01:605B) y al titulo
	ld a,(0c80ah)		;5eac   ; estado 1: espera a que la chica pequena acabe de caer (m01:5DE0)
	dec a			;5eaf
	ret z			;5eb0
	dec a			;5eb1
	jr nz,L_5EC4		;5eb2
	ld hl,04e45h		;5eb4   ; estado 2: GAME OVER y la musica 0x0D
	call cartel		;5eb7
	ld a,00dh		;5eba
	call suena		;5ebc
	ld a,003h		;5ebf
	ld (0c80ah),a		;5ec1
L_5EC4:
	ld h,(ix+003h)		;5ec4   ; la cuenta atras
	ld l,(ix+002h)		;5ec7
	dec hl			;5eca
	ld (ix+002h),l		;5ecb
	ld (ix+003h),h		;5ece
	ld a,l			;5ed1
	or h			;5ed2
	jr z,L_5EDB		;5ed3
	ld a,(0d402h)		;5ed5   ; o un boton
	and 030h		;5ed8
	ret z			;5eda
L_5EDB:
	call records		;5edb   ; los records y al titulo
	call funde_musica		;5ede
	call fundido_negro		;5ee1
	call calla		;5ee4
	ld sp,0d800h		;5ee7
	xor a			;5eea
	ld (0c80ah),a		;5eeb
	jp titulo		;5eee
visita:		; Al pasar los puntos de m01:5F2E sale el siguiente de los tres que cruzan la pantalla (uno por partida cada uno): su aviso y el objeto 0x0A
	ld a,(0c814h)		;5ef1
	cp 003h		;5ef4   ; ya salieron los tres
	ret z			;5ef6   ; ya los tres
	rla			;5ef7   ; x 4
	rla			;5ef8   ; x 4
	and 0fch		;5ef9
	ld l,a			;5efb
	ld h,000h		;5efc
	ld de,05f2eh		;5efe   ; la tabla
	add hl,de			;5f01   ; en m01:5F2E
	ld c,(hl)			;5f02   ; C = los puntos que pide
	inc hl			;5f03   ; al dibujo
	ld a,(0c80eh)		;5f04   ; por encima de 999.999 (9.999.990 en pantalla) no sale ninguno mas
	and a			;5f07   ; cien mil o mas
	ret nz			;5f08
	ld a,(0c80fh)		;5f09   ; aun no llega
	sub c			;5f0c   ; los millares
	ret c			;5f0d   ; aun no
	ld a,(hl)			;5f0e   ; la linea, la velocidad y el dibujo
	inc hl			;5f0f   ; la velocidad
	ld b,(hl)			;5f10   ; B = la velocidad
	inc hl			;5f11   ; el dibujo
	ld c,(hl)			;5f12   ; C = el dibujo
	push bc			;5f13
	ld d,0eeh		;5f14   ; los patrones 56-63 (lineas 0xEE-0xEF) de la visita: 2 lineas de la reserva desde A
	ld b,002h		;5f16   ; 2 lineas
	call copia_lineas		;5f18   ; YMMM
	pop bc			;5f1b
	ld a,00ah		;5f1c   ; el objeto 4 (0xD080): tipo 0x0A
	ld (0d080h),a		;5f1e   ; (0xD080)
	xor a			;5f21   ; su estado a 0
	ld (0d081h),a		;5f22   ; 0xD081: su estado
	ld a,b			;5f25   ; IX+8
	ld (0d088h),a		;5f26   ; 0xD088
	ld a,c			;5f29   ; IX+0B
	ld (0d08bh),a		;5f2a   ; 0xD08B
	ret			;5f2d

; ----------------------------------------------------------------------
; DATOS visitas: Tres, de 4 bytes: los puntos (0xC80F: 01 = 10.000, 10 =
;   100.000, 50 = 500.000; en pantalla 100.000, 1.000.000 y 5.000.000, por el
;   0 fijo del marcador), la linea del aviso, la velocidad de su animacion y
;   su primer dibujo de sprites (0x29, 0x2B, 0x2D)
;   0x5f2e..0x5f3a  (12 bytes)
DATA_visitas:
	defb 001h,0d7h,002h,029h,010h,0d3h,003h,02bh,050h,0d5h,004h,02dh	; 5f2e  ...)...+P..-

; ======================================================================
; CODIGO 0x5f3a..0x5fba  (128 bytes)
; ======================================================================


obj_visita:		; Tipo 0x0A: cruza la pantalla de derecha a izquierda; al salir, 0xC814 + 1
	ld a,(ix+001h)		;5f3a
	and a			;5f3d
	jr nz,L_5F4E		;5f3e
	inc a			;5f40
	ld (ix+001h),a		;5f41
	ld a,0c0h		;5f44   ; Y = 0xC0, X = 0xA4
	ld (ix+002h),a		;5f46
	ld a,0a4h		;5f49
	ld (ix+004h),a		;5f4b
L_5F4E:
	ld b,(ix+008h)		;5f4e   ; dos dibujos alternos, cada 2^IX+8 cuadros
	ld a,(ix+009h)		;5f51
	inc a			;5f54
	ld (ix+009h),a		;5f55
L_5F58:
	rra			;5f58
	djnz L_5F58		;5f59
	and 001h		;5f5b
	add a,(ix+00bh)		;5f5d
	ld b,(ix+002h)		;5f60
	ld c,(ix+004h)		;5f63
	call pon_sprite		;5f66
	ld a,(ix+002h)		;5f69   ; sube un punto por cuadro hasta la Y 0
	dec a			;5f6c
	ld (ix+002h),a		;5f6d
	ret nz			;5f70
	xor a			;5f71   ; se va: libre
	ld (ix+000h),a		;5f72
	ld a,(0c814h)		;5f75   ; uno mas
	inc a			;5f78
	ld (0c814h),a		;5f79
	ret			;5f7c
obj_chica:		; Tipo 0x0B: LA CHICA DE LAS BANDERAS (abajo a la izquierda): cambia de postura cada 64 cuadros, cada 16 mientras cruza una visita (el objeto 4)
	ld a,(ix+001h)		;5f7d
	and a			;5f80   ; ya en marcha
	jr nz,L_5F8B		;5f81
	inc a			;5f83   ; empieza la cuenta
	ld (ix+001h),a		;5f84
	xor a			;5f87
	ld (ix+009h),a		;5f88
L_5F8B:
	ld a,(ix+009h)		;5f8b
	inc a			;5f8e
	ld (ix+009h),a		;5f8f
	ld c,a			;5f92
	ld b,006h		;5f93   ; cambia de postura cada 64 cuadros (bit 6), cada 16 (bit 4) con alguien cruzando
	ld a,(0d080h)		;5f95
	and a			;5f98
	ld a,c			;5f99
	jr z,L_5F9E		;5f9a
	ld b,004h		;5f9c
L_5F9E:
	rra			;5f9e
	djnz L_5F9E		;5f9f
	and 001h		;5fa1
chica_postura:		; La chica en la postura A (0 o 1): 80 x 64 de la pagina 1, linea 192 (x 0 o 0x50, el bloque 7) a (0x10, 0x70) de la pagina 0
	ld hl,05fbah		;5fa3
	ld de,0d411h		;5fa6
	ld bc,0000eh		;5fa9
	ldir		;5fac
	neg		;5fae   ; postura 1: SX = 0x50 (la de al lado); postura 0: SX = 0
	and 050h		;5fb0
	ld (0d411h),a		;5fb2
	ld a,0d0h		;5fb5
	jp orden_vdp		;5fb7

; ----------------------------------------------------------------------
; DATOS orden_chica: HMMM de 80 x 64 de la pagina 1 (0, 192) a la pagina 0
;   (0x10, 0x70)
;   0x5fba..0x5fc8  (14 bytes)
DATA_orden_chica:
	defb 000h,000h,0c0h,001h,010h,000h,070h,000h,050h,000h,040h,000h,000h,000h	; 5fba  ......p.P.@...

; ======================================================================
; CODIGO 0x5fc8..0x6004  (60 bytes)
; ======================================================================


chica_baila:		; La musica 0x0C y la lista de m01:6040 para la chica
	ld hl,06040h		;5fc8   ; la lista del baile
	ld (0c816h),hl		;5fcb
	ld a,001h		;5fce
	ld (0c815h),a		;5fd0
	ld a,00ch		;5fd3   ; la musica 0x0C: la de fase hecha
	call suena		;5fd5
	ret			;5fd8
chica_paso:		; Un paso de la lista: brazo arriba o abajo (m01:6022)
	ld a,(0c815h)		;5fd9   ; 0xC815: los cuadros que faltan (bits 0-6) y el brazo (bit 7)
	dec a			;5fdc   ; un cuadro menos
	ld b,a			;5fdd
	ld (0c815h),a		;5fde
	and 07fh		;5fe1   ; quedan cuadros
	ret nz			;5fe3
	ld hl,(0c816h)		;5fe4   ; el paso siguiente: sus cuadros
	ld a,(hl)			;5fe7   ; los cuadros del paso
	inc hl			;5fe8
	ld (0c816h),hl		;5fe9   ; el siguiente
	or b			;5fec   ; con el brazo
	xor 080h		;5fed   ; y cambia de brazo
	ld (0c815h),a		;5fef   ; guardado
	ld a,b			;5ff2   ; la orden: brazo arriba (m01:6022) o abajo (m01:6013)... (0 o 15 bytes mas alla)
	rlca			;5ff3   ; el brazo de antes (bit 7)
	and 001h		;5ff4
	neg		;5ff6   ; 0 o 15
	and 00fh		;5ff8
	ld l,a			;5ffa
	ld h,000h		;5ffb
	ld bc,06022h		;5ffd   ; desde m01:6022 (o 6013)
	add hl,bc			;6000
	jp orden_vdp_hl		;6001   ; HMMM

; ----------------------------------------------------------------------
; DATOS ordenes_chica: Las cuatro ordenes HMMM de la chica (brazos)
;   0x6004..0x6040  (60 bytes)
DATA_ordenes_chica:
	defb 0a4h,000h,0c0h,001h,02ch,000h,080h,000h,018h,000h,014h,000h,000h,000h,0d0h,01ch	; 6004  ....,...........
	defb 000h,0d0h,001h,02ch,000h,080h,000h,018h,000h,018h,000h,000h,000h,0d0h,0e4h,000h	; 6014  ...,............
	defb 0c0h,001h,02ch,000h,080h,000h,018h,000h,014h,000h,000h,000h,0d0h,0c4h,000h,0c0h	; 6024  ..,.............
	defb 001h,02ch,000h,080h,000h,018h,000h,014h,000h,000h,000h,0d0h	; 6034  .,..........

; ----------------------------------------------------------------------
; DATOS baile: La lista de pasos del baile (cuantos cuadros; 0 acaba)
;   0x6040..0x605b  (27 bytes)
DATA_baile:
	defb 006h,018h,006h,018h,006h,009h,006h,009h,006h,009h,006h,009h,00fh,00fh,00fh,00fh	; 6040  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,000h,000h,000h	; 6050  ...........

; ======================================================================
; CODIGO 0x605b..0x625d  (514 bytes)
; ======================================================================


records:		; ¿Entra en los records? Por puntos (0xC81F) y por fase-nivel (0xC842): hace sitio y NAME ENTRY
	ld a,006h		;605b   ; 6: no entra
	ld (0c85ch),a		;605d
	ld (0c85dh),a		;6060
	ld hl,0c81fh		;6063   ; los puntos contra los cinco records
	ld b,005h		;6066
L_6068:
	push hl			;6068
	ld a,(0c80eh)		;6069   ; el primer byte del record
	ld c,a			;606c
	ld a,(hl)			;606d   ; el record
	sub c			;606e   ; menor que el nuestro: entramos aqui
	jr c,L_609C		;606f
	jr nz,L_6092		;6071   ; mayor: el siguiente
	inc hl			;6073   ; igual: el byte siguiente
	ld a,(0c80fh)		;6074   ; el segundo
	ld c,a			;6077
	ld a,(hl)			;6078   ; los segundos
	sub c			;6079
	jr c,L_609C		;607a
	jr nz,L_6092		;607c
	inc hl			;607e
	ld a,(0c810h)		;607f   ; el tercero
	ld c,a			;6082
	ld a,(hl)			;6083   ; los terceros
	sub c			;6084
	jr c,L_609C		;6085
	jr nz,L_6092		;6087
	inc hl			;6089
	ld a,(0c811h)		;608a   ; el cuarto
	ld c,a			;608d
	ld a,(hl)			;608e   ; los cuartos
	sub c			;608f
	jr c,L_609C		;6090
L_6092:
	pop hl			;6092   ; el siguiente
	inc hl			;6093
	inc hl			;6094
	inc hl			;6095
	inc hl			;6096
	djnz L_6068		;6097
	jp L_60D7		;6099
L_609C:
	ld a,005h		;609c   ; entra en el puesto 5 - B
	sub b			;609e   ; 5 - B: el puesto (0-4)
	ld (0c85ch),a		;609f
	dec b			;60a2   ; el ultimo: no baja nadie
	jr z,L_60C3		;60a3
	push bc			;60a5   ; los de debajo bajan uno: puntos
	ld hl,0c82eh		;60a6   ; desde el cuarto record hacia abajo
	ld de,0c832h		;60a9
	ld a,b			;60ac   ; B x 4 bytes
	add a,a			;60ad
	add a,a			;60ae
	ld c,a			;60af
	ld b,000h		;60b0
	lddr		;60b2   ; bajan
	pop bc			;60b4
	ld hl,0c83eh		;60b5   ; y nombres
	ld de,0c841h		;60b8   ; los nombres
	ld a,b			;60bb   ; B x 3 bytes
	add a,a			;60bc
	add a,b			;60bd
	ld c,a			;60be
	ld b,000h		;60bf
	lddr		;60c1   ; bajan
L_60C3:
	pop hl			;60c3   ; los puntos en su puesto
	ld a,(0c80eh)		;60c4   ; los 4 bytes BCD
	ld (hl),a			;60c7
	inc hl			;60c8
	ld a,(0c80fh)		;60c9
	ld (hl),a			;60cc
	inc hl			;60cd
	ld a,(0c810h)		;60ce
	ld (hl),a			;60d1
	inc hl			;60d2
	ld a,(0c811h)		;60d3
	ld (hl),a			;60d6
L_60D7:
	ld hl,0c842h		;60d7   ; lo mismo con nivel-fase
	ld b,005h		;60da
L_60DC:
	push hl			;60dc
	ld a,(0c80bh)		;60dd   ; el nivel del record
	ld c,a			;60e0
	ld a,(hl)			;60e1
	sub c			;60e2   ; menor que el nuestro: entramos
	jr c,L_60F8		;60e3
	jr nz,L_60F0		;60e5   ; mayor: el siguiente
	inc hl			;60e7   ; igual: por la fase
	ld a,(0c80ch)		;60e8
	ld c,a			;60eb
	ld a,(hl)			;60ec
	sub c			;60ed
	jr c,L_60F8		;60ee
L_60F0:
	pop hl			;60f0
	inc hl			;60f1
	inc hl			;60f2
	djnz L_60DC		;60f3
	jp L_6128		;60f5
L_60F8:
	ld a,005h		;60f8   ; su puesto
	sub b			;60fa   ; 5 - B: el puesto
	ld (0c85dh),a		;60fb
	dec b			;60fe   ; el ultimo: nadie baja
	jr z,L_611E		;60ff
	push bc			;6101   ; los de debajo bajan
	ld hl,0c849h		;6102   ; los nivel-fase (2 bytes)
	ld de,0c84bh		;6105   ; hacia abajo
	ld a,b			;6108   ; B x 2
	add a,a			;6109
	ld c,a			;610a
	ld b,000h		;610b
	lddr		;610d   ; bajan
	pop bc			;610f
	ld hl,0c857h		;6110   ; y los nombres (3 bytes)
	ld de,0c85ah		;6113   ; los nombres
	ld a,b			;6116   ; B x 3
	add a,a			;6117
	add a,b			;6118
	ld c,a			;6119
	ld b,000h		;611a
	lddr		;611c   ; bajan
L_611E:
	pop hl			;611e   ; nivel y fase
	ld a,(0c80bh)		;611f
	ld (hl),a			;6122
	inc hl			;6123
	ld a,(0c80ch)		;6124
	ld (hl),a			;6127
L_6128:
	ld a,(0c85ch)		;6128   ; en ninguna de las dos: nada
	ld b,a			;612b
	ld a,(0c85dh)		;612c
	add a,b			;612f
	sub 00ch		;6130
	ret z			;6132
	ld hl,04e6dh		;6133   ; NAME ENTRY
	call cartel		;6136
	xor a			;6139   ; la letra 0 y las tres a 0 (A)
	ld (0c861h),a		;613a
	ld (0c85eh),a		;613d
	ld (0c85fh),a		;6140
	ld (0c860h),a		;6143
nombre:		; NAME ENTRY: 3 letras con los cursores y el boton
	call espera_cuadro		;6146   ; cada cuadro: pinta, teclas y letra
	call nombre_pinta		;6149
	call teclas_repite		;614c
	call nombre_letra		;614f
	jr nombre		;6152
nombre_letra:		; Arriba/abajo cambia la letra (32)
	ld a,(0c804h)		;6154   ; izquierda o derecha
	and 00ch		;6157
	jr z,nombre_boton		;6159
	and 008h		;615b   ; derecha: la letra siguiente (32, da la vuelta)
	jr z,L_6174		;615d
	ld a,014h		;615f
	call suena		;6161
	ld a,(0c861h)		;6164
	ld l,a			;6167
	ld h,000h		;6168
	ld bc,0c85eh		;616a
	add hl,bc			;616d
	ld a,(hl)			;616e
	inc a			;616f
	and 01fh		;6170
	ld (hl),a			;6172
	ret			;6173
L_6174:
	ld a,014h		;6174   ; izquierda: la anterior
	call suena		;6176
	ld a,(0c861h)		;6179   ; la letra que se elige (0-2)
	ld l,a			;617c
	ld h,000h		;617d
	ld bc,0c85eh		;617f
	add hl,bc			;6182
	ld a,(hl)			;6183
	dec a			;6184   ; una antes (32, da la vuelta)
	and 01fh		;6185
	ld (hl),a			;6187
	ret			;6188
nombre_boton:		; Boton: la letra siguiente; en la 30 (borrar) la anterior
	ld a,(0d402h)		;6189   ; espacio o SHIFT
	and 030h		;618c   ; espacio o SHIFT
	ret z			;618e
	ld a,(0c861h)		;618f
	ld l,a			;6192
	ld h,000h		;6193
	ld bc,0c85eh		;6195
	add hl,bc			;6198
	ld a,(hl)			;6199   ; la letra
	cp 01eh		;619a   ; la 30 (la flecha de borrar): atras
	jr z,L_61AF		;619c
	ld a,017h		;619e   ; la letra siguiente; tras la tercera, hecho
	call suena		;61a0   ; suena
	ld a,(0c861h)		;61a3
	inc a			;61a6
	ld (0c861h),a		;61a7   ; la siguiente
	cp 003h		;61aa
	jr z,nombre_hecho		;61ac
	ret			;61ae
L_61AF:
	ld a,0ffh		;61af   ; la borrada queda en blanco (0xFF) y vuelve a la anterior
	ld (hl),a			;61b1
	ld a,(0c861h)		;61b2
	and a			;61b5
	ret z			;61b6
	dec a			;61b7
	ld (0c861h),a		;61b8
	ld a,011h		;61bb
	call suena		;61bd
	ret			;61c0
nombre_hecho:		; Las 3 letras a la tabla de puntos y a la de fase; a la tabla
	ld a,(0c85ch)		;61c1   ; el puesto en los puntos (6: ninguno)
	cp 006h		;61c4   ; 6: ninguno
	jr z,L_61E0		;61c6
	ld b,a			;61c8   ; su nombre: 0xC833 + puesto x 3
	add a,a			;61c9   ; x 3
	add a,b			;61ca
	ld l,a			;61cb
	ld h,000h		;61cc
	ld bc,0c833h		;61ce   ; los nombres de los puntos
	add hl,bc			;61d1
	ld a,(0c85eh)		;61d2   ; las tres letras
	ld (hl),a			;61d5
	inc hl			;61d6
	ld a,(0c85fh)		;61d7
	ld (hl),a			;61da
	inc hl			;61db
	ld a,(0c860h)		;61dc
	ld (hl),a			;61df
L_61E0:
	ld a,(0c85dh)		;61e0   ; el puesto en nivel-fase
	cp 006h		;61e3   ; 6: ninguno
	jr z,L_61FF		;61e5
	ld b,a			;61e7   ; su nombre: 0xC84C + puesto x 3
	add a,a			;61e8   ; x 3
	add a,b			;61e9
	ld l,a			;61ea
	ld h,000h		;61eb
	ld bc,0c84ch		;61ed   ; los nombres de nivel-fase
	add hl,bc			;61f0
	ld a,(0c85eh)		;61f1   ; las tres letras
	ld (hl),a			;61f4
	inc hl			;61f5
	ld a,(0c85fh)		;61f6
	ld (hl),a			;61f9
	inc hl			;61fa
	ld a,(0c860h)		;61fb
	ld (hl),a			;61fe
L_61FF:
	xor a			;61ff   ; las letras sin parpadeo
	ld (0c862h),a		;6200
	call nombre_pinta		;6203
	ld sp,0d800h		;6206
	ld b,03ch		;6209   ; fundido y la tabla de records
	call fundido_negro		;620b
	jp tabla_records		;620e
nombre_pinta:		; Las 3 letras, con la que se esta eligiendo parpadeando
	ld hl,0625dh		;6211
	ld de,0d411h		;6214
	ld bc,0000eh		;6217
	ldir		;621a
	ld b,003h		;621c   ; las tres letras
	ld de,0c85eh		;621e
L_6221:
	push bc			;6221
	ld a,(de)			;6222   ; la letra
	inc de			;6223   ; la siguiente
	push de			;6224
	rla			;6225   ; la letra x 8: su columna en la fuente (fila 0x2C0 de la pagina 3)
	rla			;6226
	rla			;6227
	and 0f8h		;6228   ; x 8
	ld (0d411h),a		;622a   ; SX
	ld a,0d0h		;622d   ; HMMM
	call orden_vdp		;622f   ; HMMM
	pop de			;6232
	pop bc			;6233
	ld a,(0d415h)		;6234   ; 8 puntos a la derecha
	add a,008h		;6237   ; 8 mas
	ld (0d415h),a		;6239
	djnz L_6221		;623c   ; las tres
	ld a,(0c862h)		;623e   ; cada 16 cuadros la letra que se elige se tapa (HMMV con 0xFF... el color 15)
	inc a			;6241   ; el contador
	ld (0c862h),a		;6242
	and 010h		;6245   ; 16 cuadros si, 16 no
	ret z			;6247
	ld a,(0c861h)		;6248   ; la que se elige (0xC861) en la columna 0xA0 + 8 x ella
	add a,a			;624b   ; la letra x 8
	add a,a			;624c
	add a,a			;624d
	add a,0a0h		;624e   ; + 0xA0
	ld (0d415h),a		;6250   ; DX
	ld a,0ffh		;6253   ; color 0xFF
	ld (0d41dh),a		;6255   ; el color
	ld a,0c0h		;6258   ; HMMV encima
	jp orden_vdp		;625a   ; HMMV

; ----------------------------------------------------------------------
; DATOS orden_nombre: HMMM de las letras del nombre
;   0x625d..0x626b  (14 bytes)
DATA_orden_nombre:
	defb 000h,000h,0c0h,002h,0a0h,000h,05eh,000h,008h,000h,010h,000h,000h,000h	; 625d  ......^.......

; ======================================================================
; CODIGO 0x626b..0x62a1  (54 bytes)
; ======================================================================


pinta_nivel:		; LEVEL (0xC80B) en el marcador
	ld hl,062a1h		;626b   ; la orden de LEVEL
	ld de,0d411h		;626e
	ld bc,0000eh		;6271
	ldir		;6274
	ld a,(0c80bh)		;6276   ; LEVEL
pinta_2cifras:		; Dos cifras (decenas sin cero delante) de A
	push af			;6279
	rra			;627a   ; las decenas: la cifra x 8 + 0x50 (las cifras de la fuente, linea 0x2D0)
	and 078h		;627b
	jr z,L_6289		;627d   ; cero: sin decenas
	add a,050h		;627f
	ld (0d411h),a		;6281
	ld a,0d0h		;6284
	call orden_vdp		;6286
L_6289:
	pop af			;6289
	rla			;628a   ; la cifra baja x 8
	rla			;628b
	rla			;628c
	and 078h		;628d
	add a,050h		;628f   ; + 0x50: su columna
	ld (0d411h),a		;6291
	ld a,(0d415h)		;6294   ; la columna siguiente
	add a,008h		;6297
	ld (0d415h),a		;6299
	ld a,0d0h		;629c   ; HMMM
	jp orden_vdp		;629e

; ----------------------------------------------------------------------
; DATOS orden_nivel: HMMM de las cifras de LEVEL
;   0x62a1..0x62af  (14 bytes)
DATA_orden_nivel:
	defb 000h,000h,0d0h,002h,048h,000h,020h,000h,008h,000h,010h,000h,000h,000h	; 62a1  ....H. .......

; ======================================================================
; CODIGO 0x62af..0x62cd  (30 bytes)
; ======================================================================


pinta_fase:		; STAGE (0xC80C)
	ld hl,062cdh		;62af   ; la orden de STAGE
	ld de,0d411h		;62b2
	ld bc,0000eh		;62b5
	ldir		;62b8
	ld a,(0c80ch)		;62ba   ; STAGE: una cifra
L_62BD:
	rla			;62bd   ; la cifra x 8
	rla			;62be
	rla			;62bf
	and 078h		;62c0
	add a,050h		;62c2   ; + 0x50
	ld (0d411h),a		;62c4
	ld a,0d0h		;62c7   ; HMMM
	call orden_vdp		;62c9
	ret			;62cc

; ----------------------------------------------------------------------
; DATOS orden_fase: HMMM de STAGE
;   0x62cd..0x62db  (14 bytes)
DATA_62CD:
	defb 000h,000h,0d0h,002h,050h,000h,010h,000h,008h,000h,010h,000h,000h,000h	; 62cd  ....P.........

; ======================================================================
; CODIGO 0x62db..0x62f9  (30 bytes)
; ======================================================================


pinta_tuberias:		; PIPES (0xC80D)
	ld hl,062f9h		;62db   ; la orden de PIPES
	ld de,0d411h		;62de
	ld bc,0000eh		;62e1
	ldir		;62e4
	ld a,(0c80dh)		;62e6   ; PIPES: una cifra
	rla			;62e9
	rla			;62ea
	rla			;62eb
	and 078h		;62ec
	add a,050h		;62ee
	ld (0d411h),a		;62f0
	ld a,0d0h		;62f3   ; HMMM
	call orden_vdp		;62f5
	ret			;62f8

; ----------------------------------------------------------------------
; DATOS orden_tuberias: HMMM de PIPES
;   0x62f9..0x6307  (14 bytes)
DATA_orden_tuberias:
	defb 000h,000h,0d0h,002h,050h,000h,030h,000h,008h,000h,010h,000h,000h,000h	; 62f9  ....P.0.......

; ======================================================================
; CODIGO 0x6307..0x635d  (86 bytes)
; ======================================================================


pinta_puntos:		; SCORE: 8 cifras BCD sin ceros delante; detras queda un 0 que no pinta nadie (esta en el fondo): en pantalla, los puntos x 10 (medido: 0x00010070 sale 100700)
	ld hl,0635dh		;6307   ; la orden de SCORE
	ld de,0d411h		;630a
	ld bc,0000eh		;630d
	ldir		;6310
	ld de,0c80eh		;6312   ; los 4 bytes BCD
L_6315:
	ld b,004h		;6315
	ld c,000h		;6317   ; C = 0: aun no salio ninguna cifra distinta de cero
L_6319:
	push bc			;6319
	ld a,(de)			;631a   ; la cifra alta
	rra			;631b
	and 078h		;631c
	cp c			;631e   ; un cero delante: no se pinta
	jr z,L_6331		;631f
	pop bc			;6321
	ld c,001h		;6322   ; desde aqui, todas
	push bc			;6324
	ld c,001h		;6325
	add a,050h		;6327
	ld (0d411h),a		;6329
	ld a,0d0h		;632c
	call orden_vdp		;632e
L_6331:
	ld a,(0d415h)		;6331
	add a,008h		;6334   ; la columna siguiente
	ld (0d415h),a		;6336
	ld a,(de)			;6339   ; la cifra baja
	rla			;633a   ; la cifra baja
	rla			;633b
	rla			;633c
	and 078h		;633d
	cp c			;633f   ; cero delante: no se pinta
	jr z,L_6350		;6340
	pop bc			;6342   ; desde aqui, todas
	ld c,001h		;6343
	push bc			;6345
	add a,050h		;6346   ; su columna
	ld (0d411h),a		;6348
	ld a,0d0h		;634b   ; HMMM
	call orden_vdp		;634d
L_6350:
	ld a,(0d415h)		;6350
	add a,008h		;6353   ; la columna siguiente
	ld (0d415h),a		;6355
	pop bc			;6358
	inc de			;6359   ; el byte siguiente
	djnz L_6319		;635a
	ret			;635c

; ----------------------------------------------------------------------
; DATOS orden_puntos_m: HMMM de SCORE
;   0x635d..0x636b  (14 bytes)
DATA_orden_puntos_m:
	defb 000h,000h,0d0h,002h,010h,000h,050h,000h,008h,000h,010h,000h,000h,000h	; 635d  ......P.......

; ======================================================================
; CODIGO 0x636b..0x63da  (111 bytes)
; ======================================================================


puntos_tuberia:		; LOS PUNTOS DE UNA TUBERIA: (piezas - 1) x 10 + casillas x piezas + las de la pieza 7 x piezas x 5, en BCD y tantas veces como (nivel - 1) x 9 + fase; y las visitas
	ld a,(0c807h)		;636b   ; (piezas - 1) x 10
	dec a			;636e   ; piezas - 1
	ld de,0000ah		;636f   ; x 10
	call multiplica		;6372
	call a_bcd		;6375   ; a BCD
	call suma_puntos		;6378   ; sumado
	ld a,(0c808h)		;637b   ; casillas vaciadas x piezas
	ld e,a			;637e   ; E = las casillas
	ld d,000h		;637f
	ld a,(0c807h)		;6381   ; x las piezas
	call multiplica		;6384
	call a_bcd		;6387   ; a BCD
	call suma_puntos		;638a   ; sumado
	ld a,(0c809h)		;638d   ; bloques x piezas x 5
	ld e,a			;6390   ; E = los bloques
	ld d,000h		;6391
	ld a,(0c807h)		;6393   ; x las piezas
	call multiplica		;6396
	ex de,hl			;6399   ; DE = el resultado
	ld a,005h		;639a   ; x 5
	call multiplica		;639c
	call a_bcd		;639f   ; a BCD
	call suma_puntos		;63a2   ; sumado
	call pinta_puntos		;63a5   ; el marcador y si toca alguien cruzando
	jp visita		;63a8
a_bcd:		; HL en binario a BCD (C D E)
	push ix		;63ab
	ld ix,063dah		;63ad
	ld bc,01000h		;63b1   ; 16 bits; C D E = 0
	ld de,00000h		;63b4
L_63B7:
	rr h		;63b7   ; cada bit a 1 suma su potencia de 2 en BCD
	rr l		;63b9
	jr nc,L_63CF		;63bb
	ld a,(ix+002h)		;63bd   ; el bit vale: suma su potencia (3 bytes BCD)
	add a,e			;63c0
	daa			;63c1
	ld e,a			;63c2
	ld a,(ix+001h)		;63c3   ; las centenas y millares
	adc a,d			;63c6
	daa			;63c7
	ld d,a			;63c8
	ld a,(ix+000h)		;63c9   ; las decenas de millar y mas
	adc a,c			;63cc
	daa			;63cd
	ld c,a			;63ce
L_63CF:
	inc ix		;63cf   ; la potencia siguiente
	inc ix		;63d1
	inc ix		;63d3
	djnz L_63B7		;63d5
	pop ix		;63d7
	ret			;63d9

; ----------------------------------------------------------------------
; DATOS potencias: Las 16 potencias de 2 en BCD (3 bytes)
;   0x63da..0x640a  (48 bytes)
DATA_potencias:
	defb 000h,000h,001h,000h,000h,002h,000h,000h,004h,000h,000h,008h,000h,000h,016h,000h	; 63da  ................
	defb 000h,032h,000h,000h,064h,000h,001h,028h,000h,002h,056h,000h,005h,012h,000h,010h	; 63ea  .2..d..(..V.....
	defb 024h,000h,020h,048h,000h,040h,096h,000h,081h,092h,001h,063h,084h,003h,027h,068h	; 63fa  $. H.@.....c..'h

; ======================================================================
; CODIGO 0x640a..0x6561  (343 bytes)
; ======================================================================


multiplica:		; HL = A x DE
	ld hl,00000h		;640a
	ld b,008h		;640d   ; 8 bits de A
L_640F:
	rra			;640f
	jr nc,L_6413		;6410
	add hl,de			;6412
L_6413:
	and a			;6413   ; DE x 2
	rl e		;6414
	rl d		;6416
	djnz L_640F		;6418
	ret			;641a
suma_puntos:		; Suma C D E a los puntos (nivel - 1) x 9 + fase veces; con desborde, 99999999
	ld a,(0c80bh)		;641b   ; (nivel - 1) x 9 + fase veces
	dec a			;641e   ; (nivel - 1) x 8
	ld b,a			;641f
	rla			;6420
	rla			;6421
	rla			;6422
	and 0f8h		;6423
	add a,b			;6425   ; + (nivel - 1): x 9
	ld b,a			;6426
	ld a,(0c80ch)		;6427
	add a,b			;642a   ; + la fase
	ld b,a			;642b
L_642C:
	ld a,(0c811h)		;642c   ; suma C D E en BCD
	add a,e			;642f   ; las dos cifras bajas
	daa			;6430
	ld (0c811h),a		;6431
	ld a,(0c810h)		;6434
	adc a,d			;6437   ; las siguientes
	daa			;6438
	ld (0c810h),a		;6439
	ld a,(0c80fh)		;643c
	adc a,c			;643f   ; las siguientes
	daa			;6440
	ld (0c80fh),a		;6441
	ld a,(0c80eh)		;6444
	adc a,000h		;6447   ; las dos altas
	daa			;6449
	ld (0c80eh),a		;644a
	jr c,L_6452		;644d   ; mas de 99.999.999: se queda en 99.999.999
	djnz L_642C		;644f   ; tantas veces como B
	ret			;6451
L_6452:
	ld a,099h		;6452   ; desborde: todo a 99
	ld (0c80eh),a		;6454
	ld (0c80fh),a		;6457
	ld (0c810h),a		;645a
	ld (0c811h),a		;645d
	ret			;6460
final_fase:		; LA FASE HECHA: la pantalla con el dibujo de la fase (paleta m01:4ECA) y las tuberias que lo pintan casilla a casilla; tras la 9, el final
	call fundido_negro		;6461
	ld a,05fh		;6464   ; se ve la pagina 2: el mapa
	ld (0d4d2h),a		;6466
	ld a,(0c80ch)		;6469   ; la orden de un tramo de tuberia
	ld hl,065c3h		;646c
	ld de,0d411h		;646f
	ld bc,0000eh		;6472
	ldir		;6475
	call tramos_hasta		;6477   ; las de las fases ya hechas, de golpe
	push de			;647a
	ld hl,04ecah		;647b   ; fundido a la paleta del mapa
	call fundido_a		;647e
	ld b,01eh		;6481
	call espera		;6483
	pop de			;6486
tramos:		; Pinta tramos de la lista DE (x, y) hasta (0, 0), con sonido y 20 cuadros cada uno
	ld a,(de)			;6487   ; DX
	ld (0d415h),a		;6488   ; DX
	ld c,a			;648b   ; C = X
	inc de			;648c   ; la Y
	ld a,(de)			;648d
	ld (0d417h),a		;648e   ; DY
	inc de			;6491   ; la siguiente
	or c			;6492   ; (0, 0)?
	jr z,fase_mas		;6493
	push bc			;6495
	push de			;6496
	ld a,0d0h		;6497   ; HMMM del tramo
	call orden_vdp		;6499   ; HMMM
	ld a,014h		;649c   ; el sonido 0x14 y 20 cuadros
	call suena		;649e   ; suena
	ld b,014h		;64a1
	call espera		;64a3   ; 20 cuadros
	pop de			;64a6
	pop bc			;64a7
	ld a,(0d411h)		;64a8   ; el dibujo siguiente del tramo (8 a la derecha; al dar la vuelta, la fila siguiente)
	add a,008h		;64ab   ; el dibujo siguiente: 8 a la derecha
	ld (0d411h),a		;64ad   ; SX
	jr nz,tramos		;64b0
	ld a,(0d413h)		;64b2   ; la fila siguiente de dibujos
	add a,008h		;64b5   ; SY + 8
	ld (0d413h),a		;64b7
	jr tramos		;64ba
fase_mas:		; Fase + 1; si llega a 10, el final (m01:64DA)
	ld a,(0c80ch)		;64bc   ; fase + 1
	inc a			;64bf
	ld (0c80ch),a		;64c0
	cp 00ah		;64c3   ; tras la 9: el final
	jr z,final		;64c5
	ld b,078h		;64c7   ; 120 cuadros
	call espera		;64c9
	call fundido_negro		;64cc
	ld sp,0d800h		;64cf
	ld a,01fh		;64d2   ; se ve la pagina 0
	ld (0d4d2h),a		;64d4
	jp fase		;64d7
final:		; EL FINAL DEL NIVEL: objetos 0x17 (fuegos), 480 cuadros, y el nivel siguiente desde la fase 1
	ld sp,0d800h		;64da
	call objetos_a_cero		;64dd   ; el final: dos objetos 0x17
	ld a,017h		;64e0
	ld (0d000h),a		;64e2
	ld (0d020h),a		;64e5
	ld a,001h		;64e8   ; el segundo empieza mas tarde (IX+6 = 1 y 0x18)
	ld (0d008h),a		;64ea
	ld (0d028h),a		;64ed
	ld (0d006h),a		;64f0
	ld a,018h		;64f3
	ld (0d026h),a		;64f5
	call patrones_fuegos		;64f8   ; el fondo
	ld hl,06655h		;64fb   ; los sitios de los fuegos
	ld (0c81dh),hl		;64fe
	ld bc,001e0h		;6501   ; 480 cuadros
L_6504:
	push bc			;6504
	call espera_cuadro		;6505   ; un cuadro
	call sprites_al_vdp		;6508   ; los sprites
	ld hl,0cc00h		;650b   ; el bufer desde el principio
	ld (0c800h),hl		;650e
	call objetos		;6511   ; los objetos (los fuegos)
	pop bc			;6514
	dec bc			;6515   ; 480 cuadros
	ld a,b			;6516
	or c			;6517
	jr nz,L_6504		;6518
	call fundido_negro		;651a   ; fundido
	ld sp,0d800h		;651d
	ld a,01fh		;6520   ; se ve la pagina 0
	ld (0d4d2h),a		;6522
	ld a,(0c80bh)		;6525   ; el nivel siguiente, sin tope y en binario. FALLO: LEVEL se pinta como BCD (m01:6279): el nivel 10 (0x0A) sale con dos dibujos que no son cifras; y tras el 10 la tabla de m01:41D6 se acaba: el 11 lee codigo (velocidad 213, 150 tuberias por fase). Medido forzando 0xC80B
	inc a			;6528
	ld (0c80bh),a		;6529
	jp fase_siguiente		;652c
tramos_hasta:		; Los tramos de las A - 1 fases ya hechas, sin esperar
	ld de,06561h		;652f
	dec a			;6532   ; las A - 1 fases ya hechas
	ret z			;6533
	ld b,a			;6534
L_6535:
	ld a,(de)			;6535   ; la casilla (x, y) del tramo
	ld (0d415h),a		;6536
	ld c,a			;6539
	inc de			;653a
	ld a,(de)			;653b
	ld (0d417h),a		;653c
	inc de			;653f
	or c			;6540
	jr z,L_655E		;6541   ; (0, 0): la fase siguiente
	push bc			;6543
	ld a,0d0h		;6544   ; HMMM
	call orden_vdp		;6546
	pop bc			;6549
	ld a,(0d411h)		;654a   ; el dibujo siguiente
	add a,008h		;654d
	ld (0d411h),a		;654f
	jr nz,L_6535		;6552
	ld a,(0d413h)		;6554   ; al dar la vuelta, la fila siguiente
	add a,008h		;6557
	ld (0d413h),a		;6559
	jr L_6535		;655c
L_655E:
	djnz L_6535		;655e   ; las fases que faltan
	ret			;6560

; ----------------------------------------------------------------------
; DATOS lista_tramos: Donde va cada uno de los 40 tramos de 8 x 8 de la
;   tuberia en el mapa (x, y), fase a fase (0, 0 separa): de la derecha (0xF0,
;   0x98) a la izquierda (0x28, 0x38)
;   0x6561..0x65c3  (98 bytes)
DATA_lista_tramos:
	defb 0f0h,098h,0e8h,098h,0e0h,098h,0d8h,098h,0d0h,098h,0d0h,090h,000h,000h,0d0h,088h	; 6561  ................
	defb 0d0h,080h,0d0h,078h,0c8h,078h,000h,000h,0c0h,078h,0b8h,078h,0b0h,078h,0a8h,078h	; 6571  ...x.x...x.x.x.x
	defb 0a0h,078h,098h,078h,098h,080h,090h,080h,000h,000h,088h,080h,080h,080h,080h,078h	; 6581  .x.x...........x
	defb 080h,070h,078h,070h,000h,000h,070h,070h,068h,070h,000h,000h,060h,070h,058h,070h	; 6591  .pxp..pphp..`pXp
	defb 058h,068h,000h,000h,050h,068h,048h,068h,048h,060h,040h,060h,000h,000h,040h,058h	; 65a1  Xh..PhHhH`@`..@X
	defb 040h,050h,000h,000h,038h,050h,030h,050h,030h,048h,030h,040h,030h,038h,028h,038h	; 65b1  @P..8P0P0H0@08(8
	defb 000h,000h	; 65c1

; ----------------------------------------------------------------------
; DATOS orden_tramo: HMMM de 8 x 8 desde la pagina 3, linea 192 (el mapa con
;   la tuberia negra; cada tramo, 8 a la derecha) a la pagina 2
;   0x65c3..0x65d1  (14 bytes)
DATA_orden_tramo:
	defb 000h,000h,0c0h,003h,000h,000h,000h,002h,008h,000h,008h,000h,000h,000h	; 65c3  ..............

; ======================================================================
; CODIGO 0x65d1..0x65e1  (16 bytes)
; ======================================================================


borra_tramos:		; El mapa sin tuberia: los 40 tramos de las 9 fases con los trozos de mapa limpio de la pagina 2 (lineas 240-255) encima de los pintados (al empezar la partida)
	ld hl,065e1h		;65d1
	ld de,0d411h		;65d4
	ld bc,0000eh		;65d7
	ldir		;65da
	ld a,00ah		;65dc   ; las 9 fases (A = 10)
	jp tramos_hasta		;65de

; ----------------------------------------------------------------------
; DATOS orden_borra_tramo: HMMM de 8 x 8 desde la pagina 2, linea 240 (el mapa
;   limpio) a la pagina 2
;   0x65e1..0x65ef  (14 bytes)
DATA_orden_borra_tramo:
	defb 000h,000h,0f0h,002h,000h,000h,000h,002h,008h,000h,008h,000h,000h,000h	; 65e1  ..............

; ======================================================================
; CODIGO 0x65ef..0x65fe  (15 bytes)
; ======================================================================


patrones_sprites:		; Los patrones 0-63 de los sprites como vienen del disco: lineas 0xC0-0xCF (0x6000, la reserva del bloque 8) a 0xE0-0xEF (0x7000, la tabla, R6 = 0x0E)
	ld a,0c0h		;65ef   ; 16 lineas de la 0xC0 a la 0xE0: 64 patrones
	ld b,010h		;65f1
	ld d,0e0h		;65f3
	jp copia_lineas		;65f5
patrones_fuegos:		; Los patrones de los sprites del final: YMMM de las lineas 224-239 de la pagina 2 (el bloque 7) a las 0xE0-0xEF (0x7000)
	ld hl,065feh		;65f8
	jp orden_vdp_hl		;65fb

; ----------------------------------------------------------------------
; DATOS orden_final: YMMM de 16 lineas: SY = 0x2E0 (pagina 2, linea 224), DY =
;   0xE0
;   0x65fe..0x660d  (15 bytes)
DATA_orden_final:
	defb 000h,000h,0e0h,002h,000h,000h,0e0h,000h,000h,000h,010h,000h,000h,000h,0e0h	; 65fe  ...............

; ======================================================================
; CODIGO 0x660d..0x6655  (72 bytes)
; ======================================================================


obj_fuego:		; Tipo 0x17: el final: en cada sitio de m01:6655 (cada 47 cuadros) los dibujos 0x34-0x37 y el sonido 0x17
	ld a,(ix+006h)		;660d   ; cada 47 cuadros un sitio nuevo
	dec a			;6610
	ld (ix+006h),a		;6611
	jr nz,L_663C		;6614
	ld hl,(0c81dh)		;6616
	ld b,(hl)			;6619
	inc hl			;661a
	ld c,(hl)			;661b
	inc hl			;661c
	ld a,b			;661d   ; (0, x): se acabo
	and a			;661e
	jr nz,L_6625		;661f
	ld (ix+000h),a		;6621
	ret			;6624
L_6625:
	ld (0c81dh),hl		;6625   ; el sitio siguiente
	ld (ix+002h),b		;6628   ; su Y y X
	ld (ix+004h),c		;662b
	ld a,02fh		;662e   ; 47 cuadros
	ld (ix+006h),a		;6630
	xor a			;6633
	ld (ix+008h),a		;6634
	ld a,017h		;6637   ; el sonido 0x17
	call suena		;6639
L_663C:
	ld a,(ix+008h)		;663c   ; el dibujo segun el tiempo que le queda
	and a			;663f
	ret nz			;6640
	ld a,(ix+006h)		;6641   ; los 4 dibujos, de 16 en 16 cuadros: 0x34-0x37
	rra			;6644
	rra			;6645
	rra			;6646
	rra			;6647
	and 003h		;6648
	add a,034h		;664a
	ld b,(ix+002h)		;664c   ; en su sitio
	ld c,(ix+004h)		;664f
	jp pon_sprite		;6652

; ----------------------------------------------------------------------
; DATOS fuegos: (x, y) de cada fuego; 0 acaba
;   0x6655..0x667f  (42 bytes)
DATA_fuegos:
	defb 040h,0a0h,020h,040h,0a0h,080h,060h,020h,050h,0e0h,0a0h,0d0h,030h,080h,090h,030h	; 6655  @. @..` P...0..0
	defb 020h,0e0h,080h,060h,040h,0a0h,020h,040h,0a0h,080h,060h,020h,050h,0e0h,0a0h,0d0h	; 6665   ..`@. @..` P...
	defb 030h,080h,090h,030h,020h,0e0h,080h,060h,000h,000h	; 6675  0..0 ..`..

; ======================================================================
; CODIGO 0x667f..0x668b  (12 bytes)
; ======================================================================


caja_marcador:		; Borra el marcador (dos HMMV)
	ld hl,0668bh		;667f
	call orden_vdp_hl		;6682
	ld hl,0669ah		;6685
	jp orden_vdp_hl		;6688

; ----------------------------------------------------------------------
; DATOS ordenes_marcador: Las dos ordenes de m01:667F
;   0x668b..0x66a9  (30 bytes)
DATA_ordenes_marcador:
	defb 000h,000h,000h,000h,048h,000h,010h,000h,010h,000h,030h,000h,0ffh,000h,0c0h,000h	; 668b  ....H.....0.....
	defb 000h,000h,000h,010h,000h,050h,000h,040h,000h,010h,000h,0ffh,000h,0c0h	; 669b  .....P.@......

; ======================================================================
; CODIGO 0x66a9..0x6840  (407 bytes)
; ======================================================================


obj_esp_fila:		; Tipo 0x13: LA ESPECIAL QUE BORRA UNA FILA (dibujo 0x31) entra como la pareja (tipo 0x14 al caer, m01:695D)
	ld a,(ix+001h)		;66a9   ; ya en marcha
	and a			;66ac   ; ya en marcha?
	jp nz,especial_entra		;66ad   ; ya en marcha: entra
	ld hl,0c716h		;66b0   ; la entrada ocupada: se acabo
	ld a,(hl)			;66b3   ; la entrada
	and a			;66b4
	jp nz,se_acabo		;66b5
	ld a,017h		;66b8   ; el sonido 0x17
	call suena		;66ba   ; suena
	ld a,00ch		;66bd   ; Y = 12, X = 0xE8
	ld (ix+002h),a		;66bf   ; Y = 12
	ld a,0e8h		;66c2   ; (la X)
	ld (ix+004h),a		;66c4   ; X = 0xE8
	xor a			;66c7   ; sin giro
	ld (ix+003h),a		;66c8   ; fraccion
	ld (ix+005h),a		;66cb   ; giro 0
	ld a,031h		;66ce   ; su dibujo 0x31
	ld (ix+00bh),a		;66d0
	inc a			;66d3   ; IX+1 = 0x32 (en marcha)
	ld (ix+001h),a		;66d4
	ld a,001h		;66d7   ; frena 1; sube a 0xE4; hacia la izquierda; 60 cuadros
	ld (ix+008h),a		;66d9
	ld a,0e4h		;66dc   ; sube a 0xE4
	ld (ix+006h),a		;66de
	ld a,0ffh		;66e1   ; a la izquierda
	ld (ix+007h),a		;66e3
	ld a,03ch		;66e6   ; 60 cuadros
	ld (ix+009h),a		;66e8
	xor a			;66eb   ; IX+0x21 (el objeto siguiente) a 0
	ld (ix+021h),a		;66ec
	jp especial_entra		;66ef
obj_esp_fila2:		; Tipo 0x15: asentada; si no esta justo en la punta del agua no hace nada y se va; si lo esta, tipo 0x16 y el sonido 0x13
	ld a,(ix+009h)		;66f2
	dec a			;66f5   ; IX+9 (sin efecto)
	ld (ix+009h),a		;66f6
	ld b,(ix+042h)		;66f9   ; la punta del agua (el objeto 2: IX + 0x40)
	ld c,(ix+044h)		;66fc   ; su X
	ld a,(ix+002h)		;66ff   ; la Y igual?
	sub b			;6702
	jp nz,especial_fin		;6703   ; no: acaba
	ld a,(ix+004h)		;6706   ; la X igual?
	sub c			;6709
	jp nz,especial_fin		;670a   ; no: acaba
	ld a,(ix+000h)		;670d
	inc a			;6710
	ld (ix+000h),a		;6711   ; tipo 0x16
	ld a,0d2h		;6714   ; el aviso en el marcador
	ld b,001h		;6716   ; 1 linea
	ld d,0e7h		;6718   ; a la linea 0xE7
	call copia_lineas		;671a
	ld a,(ix+004h)		;671d   ; IX+0C y 0D: hasta donde se abren (desde su X)
	ld (ix+00ch),a		;6720   ; IX+0C: la mitad izquierda
	ld (ix+00dh),a		;6723   ; IX+0D: la derecha
	ld a,013h		;6726
	call suena		;6728   ; el sonido 0x13
	ret			;672b
sin_uso_especial:		; Nadie la llama (no esta en la tabla de tipos): una especial asentada que se podia mover
	ld a,(0d401h)		;672c
	and 002h		;672f   ; abajo: se acaba el margen
	jr z,L_6737		;6731
	xor a			;6733
	ld (ix+009h),a		;6734
L_6737:
	call toca_pieza		;6737   ; toca?
	ld a,(ix+00ah)		;673a
	and a			;673d
	jp z,vuelve_a_caer		;673e
	ld a,(ix+009h)		;6741   ; aun con margen: vuelve a mirar (el jr vuelve al principio y no mueve)
	and a			;6744
	jr nz,sin_uso_especial		;6745
	call lado_pieza		;6747
	jp L_6951		;674a
obj_esp_fila3:		; Tipo 0x16: sus dos mitades se abren hasta las paredes y se borran las piezas 1-7 de su fila; puntos (1 pieza, las borradas como casillas) y cae lo de encima
	ld a,(ix+00ch)		;674d
	cp 064h		;6750
	jr z,L_6758		;6752
	dec a			;6754   ; la mitad izquierda hasta la X 0x64
	ld (ix+00ch),a		;6755
L_6758:
	ld c,a			;6758
	ld b,(ix+002h)		;6759
	ld a,031h		;675c
	call pon_sprite		;675e
	ld a,(ix+00dh)		;6761
	cp 0e8h		;6764
	jr z,L_676C		;6766
	inc a			;6768   ; la derecha hasta la 0xE8
	ld (ix+00dh),a		;6769
L_676C:
	ld b,a			;676c   ; (B se pisa)
	ld c,a			;676d
	ld b,(ix+002h)		;676e
	ld a,032h		;6771   ; la mitad derecha
	call pon_sprite		;6773
	ld a,(ix+00ch)		;6776   ; la izquierda en su sitio?
	cp 064h		;6779
	ret nz			;677b
	ld a,(ix+00dh)		;677c   ; la derecha en su sitio?
	cp 0e8h		;677f
	ret nz			;6781
	ld hl,0cc00h		;6782   ; abiertas del todo
	ld (0c800h),hl		;6785   ; el bufer desde el principio
	call sprites_al_vdp		;6788   ; sin sprites
	call casilla		;678b   ; su fila
	ld a,l			;678e   ; la fila
	and 0f0h		;678f
	ld l,a			;6791
	ld d,000h		;6792   ; D = las borradas
L_6794:
	ld a,(hl)			;6794   ; las piezas 1-7 (no la pared ni las bocas) se borran y se cuentan
	and 00fh		;6795
	jr z,L_67A0		;6797
	sub 008h		;6799
	jr nc,L_67A0		;679b
	xor a			;679d
	ld (hl),a			;679e
	inc d			;679f
L_67A0:
	inc hl			;67a0
	ld a,l			;67a1
	sub 0e0h		;67a2
	jr c,L_6794		;67a4
	xor a			;67a6   ; los puntos: 1 pieza, D casillas, sin bloques
	ld (0c809h),a		;67a7
	inc a			;67aa
	ld (0c807h),a		;67ab
	ld a,d			;67ae
	ld (0c808h),a		;67af
	call especial_fin		;67b2
	push ix		;67b5   ; cae lo de encima (con el agua como objeto)
	ld ix,0d040h		;67b7
	call cae_todo		;67bb
	pop ix		;67be
	ret			;67c0
obj_esp_barrena:		; Tipo 0x0F: LA ESPECIAL QUE TALADRA (dibujo 0x33, dos casillas del dibujo 0x30) entra como la pareja
	ld a,(ix+001h)		;67c1   ; ya en marcha
	and a			;67c4
	jp nz,especial_entra		;67c5   ; ya en marcha: entra
	ld hl,0c716h		;67c8   ; la entrada ocupada: se acabo
	ld a,(hl)			;67cb   ; lo que hay
	and a			;67cc
	jp nz,se_acabo		;67cd
	ld a,017h		;67d0   ; el sonido 0x17
	call suena		;67d2   ; suena
	ld a,00ch		;67d5   ; Y = 12, X = 0xE8
	ld (ix+002h),a		;67d7   ; Y = 12
	ld a,0e8h		;67da
	ld (ix+004h),a		;67dc   ; X = 0xE8
	xor a			;67df   ; sin giro
	ld (ix+003h),a		;67e0   ; fraccion
	ld (ix+005h),a		;67e3   ; giro 0
	ld a,033h		;67e6   ; su dibujo 0x33
	ld (ix+00bh),a		;67e8
	inc a			;67eb   ; IX+1 = 0x34 (en marcha)
	ld (ix+001h),a		;67ec
	ld a,001h		;67ef   ; frena 1; sube a 0xE4; hacia la izquierda; 60 cuadros
	ld (ix+008h),a		;67f1
	ld a,0e4h		;67f4   ; sube a 0xE4
	ld (ix+006h),a		;67f6
	ld a,0ffh		;67f9   ; a la izquierda
	ld (ix+007h),a		;67fb
	ld a,03ch		;67fe   ; 60 cuadros
	ld (ix+009h),a		;6800
	xor a			;6803   ; IX+0x21 a 0
	ld (ix+021h),a		;6804   ; el objeto siguiente a 0
	jp especial_entra		;6807
obj_esp_barrena1:		; Tipo 0x10: cae como una pareja (se mueve y gira)
	call toca		;680a   ; toca?
	and a			;680d
	jp nz,asienta		;680e
	call cae_rapido		;6811   ; baja, se mueve y gira como la pareja
	call lado		;6814
	call gira		;6817
especial_b_pinta:		; Sus dos mitades
	ld a,030h		;681a   ; las dos mitades con el dibujo 0x30
	ld b,(ix+002h)		;681c
	ld c,(ix+004h)		;681f
	call pon_sprite		;6822
	ld a,(ix+005h)		;6825   ; la segunda mitad segun el giro (m01:6840)
	add a,a			;6828
	ld l,a			;6829
	ld h,000h		;682a
	ld de,06840h		;682c
	add hl,de			;682f
	ld a,(hl)			;6830
	add a,(ix+002h)		;6831   ; su Y
	ld b,a			;6834
	inc hl			;6835
	ld a,(hl)			;6836
	add a,(ix+004h)		;6837   ; su X
	ld c,a			;683a
	ld a,030h		;683b
	jp pon_sprite		;683d

; ----------------------------------------------------------------------
; DATOS especial_b_lado: Donde va la segunda mitad, por giro
;   0x6840..0x6848  (8 bytes)
DATA_especial_b_lado:
	defb 0f4h,000h,000h,00ch,00ch,000h,000h,0f4h	; 6840  ........

; ======================================================================
; CODIGO 0x6848..0x6a40  (504 bytes)
; ======================================================================


obj_esp_barrena2:		; Tipo 0x11: toca: tumbada (giro impar) bajara 48 puntos (4 filas, IX+6); de pie, hasta abajo; con el giro 2 (la otra mitad arriba) baja una casilla y queda como el giro 0
	ld a,(ix+009h)		;6848   ; (IX+9 se gasta aqui sin efecto)
	dec a			;684b
	ld (ix+009h),a		;684c
	ld a,(ix+000h)		;684f   ; tipo 0x12
	inc a			;6852
	ld (ix+000h),a		;6853   ; tipo + 1
	ld a,(ix+005h)		;6856   ; la cuenta: (giro & 1) x 4 x 12
	rla			;6859
	rla			;685a
	and 004h		;685b
	call por_12		;685d
	ld (ix+006h),a		;6860   ; IX+6: los pasos
	ld a,(ix+005h)		;6863   ; de pie (2): baja una casilla y se pone en 0
	cp 002h		;6866
	ret nz			;6868
	ld a,(ix+002h)		;6869   ; la Y
	add a,00ch		;686c
	ld (ix+002h),a		;686e   ; una casilla abajo
	xor a			;6871
	ld (ix+005h),a		;6872   ; giro 0
	ret			;6875
sin_uso_especial_b:		; Nadie la llama (no esta en la tabla de tipos): un tipo 0x11 que dejaba moverla un rato, como la pareja asentada
	ld a,(0d401h)		;6876   ; abajo: se acaba el margen
	and 002h		;6879
	jr z,L_6881		;687b
	xor a			;687d
	ld (ix+009h),a		;687e
L_6881:
	call toca		;6881   ; toca?
	ld a,(ix+00ah)		;6884
	and a			;6887
	jp z,vuelve_a_caer		;6888
	ld a,(ix+009h)		;688b   ; aun con margen: vuelve a mirar
	and a			;688e
	jr nz,sin_uso_especial_b		;688f
	call lado		;6891   ; se mueve y gira
	call gira		;6894
	jp especial_b_pinta		;6897
obj_esp_barrena3:		; Tipo 0x12: baja un punto por cuadro borrando las casillas que pisa (una o dos, segun el giro) hasta la Y 0xA4 o IX+6 pasos; luego el agua mira de nuevo
	ld a,(ix+002h)		;689a   ; hasta la Y 0xA4 (la fila de abajo)
	cp 0a4h		;689d   ; abajo del todo?
	jp z,L_68DD		;689f
	inc a			;68a2   ; un punto
	ld (ix+002h),a		;68a3   ; un punto mas abajo
	call casilla		;68a6   ; la casilla que pisa
	push hl			;68a9   ; (la casilla a borrar)
	ld a,(ix+005h)		;68aa   ; la de abajo segun el giro
	ld b,a			;68ad   ; de pie: la de abajo es la de la mitad baja (+16)
	rla			;68ae   ; (bit 1 del giro: la mitad de abajo)
	cpl			;68af
	and b			;68b0
	rla			;68b1
	rla			;68b2
	rla			;68b3
	and 010h		;68b4
	add a,l			;68b6   ; + 16 si hace falta
	ld l,a			;68b7
	xor a			;68b8   ; a cero
	ld (hl),a			;68b9   ; a cero
	call pinta_casilla		;68ba   ; y pintada vacia
	pop hl			;68bd   ; la otra
	ld a,(ix+005h)		;68be   ; el giro
	ld b,a			;68c1
	and 001h		;68c2   ; tumbada (giro impar): tambien la de al lado
	jp z,especial_b_pinta		;68c4   ; de pie: ya esta
	ld a,b			;68c7   ; tumbada: la de al lado (+1 o -1)
	sub 002h		;68c8   ; tumbada: la de al lado (2 - giro: +1 o -1)
	neg		;68ca
	add a,l			;68cc
	ld l,a			;68cd   ; esa
	xor a			;68ce   ; a cero
	ld (hl),a			;68cf   ; a cero
	call pinta_casilla		;68d0   ; pintada
	ld a,(ix+006h)		;68d3   ; una fila menos
	dec a			;68d6   ; una menos
	ld (ix+006h),a		;68d7
	jp nz,especial_b_pinta		;68da   ; aun quedan
L_68DD:
	ld a,001h		;68dd   ; el agua mira y la especial acaba
	ld (0c805h),a		;68df
	xor a			;68e2   ; el agua a buscar de nuevo (su estado a 0)
	ld (0d041h),a		;68e3
	call especial_fin		;68e6
	jp especial_b_pinta		;68e9
obj_esp_sube:		; Tipo 0x0C: LA ESPECIAL QUE SUBE EL TABLERO (dibujo 0x2F) entra como la pareja
	ld a,(ix+001h)		;68ec   ; ya en marcha
	and a			;68ef   ; ya en marcha?
	jr nz,especial_entra		;68f0   ; ya en marcha: entra
	ld hl,0c716h		;68f2   ; la entrada ocupada: se acabo
	ld a,(hl)			;68f5   ; la entrada
	and a			;68f6
	jp nz,se_acabo		;68f7
	ld a,017h		;68fa   ; el sonido 0x17
	call suena		;68fc   ; suena
	ld a,00ch		;68ff   ; Y = 12, X = 0xE8
	ld (ix+002h),a		;6901   ; Y = 12
	ld a,0e8h		;6904
	ld (ix+004h),a		;6906   ; X = 0xE8
	xor a			;6909   ; sin giro
	ld (ix+003h),a		;690a   ; fraccion
	ld (ix+005h),a		;690d   ; giro 0
	ld a,02fh		;6910   ; su dibujo 0x2F
	ld (ix+00bh),a		;6912
	inc a			;6915   ; IX+1 = 0x30 (en marcha)
	ld (ix+001h),a		;6916
	ld a,001h		;6919   ; frena 1; sube a 0xE4; hacia la izquierda; 60 cuadros
	ld (ix+008h),a		;691b
	ld a,0e4h		;691e
	ld (ix+006h),a		;6920   ; sube a 0xE4
	ld a,0ffh		;6923
	ld (ix+007h),a		;6925   ; a la izquierda
	ld a,03ch		;6928
	ld (ix+009h),a		;692a   ; 60 cuadros
	xor a			;692d   ; IX+0x21 a 0
	ld (ix+021h),a		;692e
especial_entra:		; Entra frenando como la pareja (60 cuadros) y pasa al tipo siguiente con la velocidad de la fase
	ld a,(0d080h)		;6931   ; quieta con alguien cruzando
	and a			;6934
	jp nz,L_6951		;6935
	call mueve		;6938
	ld a,(ix+009h)		;693b
	dec a			;693e
	ld (ix+009h),a		;693f
	jr nz,L_6951		;6942
	ld a,(ix+000h)		;6944
	inc a			;6947
	ld (ix+000h),a		;6948
	ld a,(0c802h)		;694b   ; la velocidad de la fase
	ld (ix+006h),a		;694e
L_6951:
	ld a,(ix+00bh)		;6951
	ld b,(ix+002h)		;6954
	ld c,(ix+004h)		;6957
	jp pon_sprite		;695a
obj_esp_cae:		; Tipos 0x0D y 0x14: una casilla cayendo (abajo, izquierda y derecha; no gira)
	call toca_pieza		;695d   ; toca?
	and a			;6960
	jp nz,asienta		;6961
	call cae_rapido		;6964   ; baja y se mueve (no gira)
	call lado_pieza		;6967
	ld a,(ix+00bh)		;696a   ; su dibujo
	ld b,(ix+002h)		;696d
	ld c,(ix+004h)		;6970
	jp pon_sprite		;6973
obj_esp_sube2:		; Tipo 0x0E: asentada (aun se mueve); al quedarse, si esta justo en la punta del agua sube el tablero (m01:69C3); si no, nada
	ld a,(ix+009h)		;6976
	dec a			;6979
	ld (ix+009h),a		;697a
	ld a,(0d401h)		;697d   ; abajo: se acaba el margen
	and 002h		;6980
	jr z,L_6988		;6982
	xor a			;6984
	ld (ix+009h),a		;6985
L_6988:
	call toca_pieza		;6988   ; toca?
	ld a,(ix+00ah)		;698b
	and a			;698e
	jp z,vuelve_a_caer		;698f
	ld a,(ix+009h)		;6992   ; se acabo el margen?
	and a			;6995
	jr z,L_69A7		;6996
	call lado_pieza		;6998   ; aun se mueve
	ld a,(ix+00bh)		;699b   ; su dibujo
	ld b,(ix+002h)		;699e
	ld c,(ix+004h)		;69a1
	jp pon_sprite		;69a4
L_69A7:
	ld b,(ix+042h)		;69a7   ; la punta del agua?
	ld c,(ix+044h)		;69aa
	ld a,(ix+002h)		;69ad
	sub b			;69b0
	jr nz,especial_fin		;69b1
	ld a,(ix+004h)		;69b3
	sub c			;69b6
	call z,sube_tablero		;69b7
especial_fin:		; La especial acaba (no se queda en el tablero): vuelve el tipo 1
	xor a			;69ba
	ld (ix+001h),a		;69bb
	inc a			;69be
	ld (ix+000h),a		;69bf
	ret			;69c2
sube_tablero:		; 4 veces: todo sube una fila y abajo entra una de bloques (7), las bocas y el agua suben con el; si arriba hay algo, o el agua o su boca se salen, SE ACABO la partida; sonido 0x12 cada fila
	ld hl,0cc00h		;69c3   ; los sprites antes de nada
	ld (0c800h),hl		;69c6
	call sprites_al_vdp		;69c9
	ld b,004h		;69cc
L_69CE:
	push bc			;69ce
	ld hl,0c701h		;69cf   ; la fila de arriba (1-10)
	ld b,00ah		;69d2
	xor a			;69d4
L_69D5:
	or (hl)			;69d5
	inc hl			;69d6
	djnz L_69D5		;69d7
	and 0f0h		;69d9   ; con algo: se acabo
	jp nz,L_6A3C		;69db
	ld hl,0c710h		;69de   ; todo una fila arriba
	ld bc,000d0h		;69e1
	ld de,0c700h		;69e4
	ldir		;69e7
	ld hl,0c7d1h		;69e9   ; abajo, una fila de bloques
	ld b,00ah		;69ec
L_69EE:
	ld (hl),007h		;69ee   ; la pieza 7
	inc hl			;69f0   ; la siguiente
	djnz L_69EE		;69f1   ; diez
	ld a,00fh		;69f3   ; las paredes de los lados
	ld (0c7d0h),a		;69f5   ; abajo a los lados
	ld (0c7dbh),a		;69f8
	ld (0c700h),a		;69fb   ; y arriba
	ld (0c70bh),a		;69fe   ; arriba a los lados
	ld (0c710h),a		;6a01
	ld (0c71bh),a		;6a04
	ld a,(0d046h)		;6a07   ; la boca del agua sube una fila; si se sale por arriba, se acabo
	sub 010h		;6a0a   ; una fila arriba
	ld (0d046h),a		;6a0c   ; guardada
	sub 020h		;6a0f   ; por encima de la fila 2: se sale
	rl b		;6a11   ; (B bit 0)
	ld a,(0d043h)		;6a13   ; y la punta del agua
	sub 010h		;6a16   ; una fila arriba
	ld (0d043h),a		;6a18
	rl b		;6a1b   ; (B bit 1)
	ld a,b			;6a1d   ; alguno de los dos se salio: se acabo
	and 003h		;6a1e   ; alguno?
	jr nz,L_6A3C		;6a20
	call pinta_tablero		;6a22   ; todo pintado otra vez
	call pinta_derecha		;6a25
	call pinta_izquierda		;6a28
	ld b,00ah		;6a2b   ; 10 cuadros y el sonido 0x12
	call espera		;6a2d
	ld a,012h		;6a30
	call suena		;6a32
	pop bc			;6a35   ; (la cuenta de filas)
	djnz L_69CE		;6a36   ; otra fila
	call sprites_si		;6a38   ; los sprites otra vez
	ret			;6a3b
L_6A3C:
	pop bc			;6a3c
	jp se_acabo		;6a3d

; ----------------------------------------------------------------------
; DATOS restos_x86: Lo que quedo del disco de desarrollo: codigo x86 de PC;
;   nadie lo lee
;   0x6a40..0x6c00  (448 bytes)
DATA_restos_x86:
	defb 0dfh,053h,08bh,0d0h,02dh,020h,000h,0bbh,0fbh,069h,0d7h,05bh,024h,00fh,074h,00bh	; 6a40  .S..- ...i.[$.t.
	defb 098h,048h,0d1h,0e0h,0bfh,097h,07fh,003h,0f8h,0ffh,025h,04eh,0e9h,042h,001h,0c6h	; 6a50  .H........%N.B..
	defb 006h,02ch,006h,001h,0ach,00ah,0c0h,075h,007h,0c6h,006h,02ch,006h,000h,0ebh,0b0h	; 6a60  .,.....u...,....
	defb 0e8h,08eh,0dfh,073h,003h,08ah,0e0h,0ach,08bh,0d0h,032h,0c0h,089h,077h,002h,0f9h	; 6a70  ...s......2..w..
	defb 0c3h,0e8h,0c8h,002h,0ebh,0f4h,03ch,07bh,074h,00ch,03ch,07dh,074h,011h,0e8h,0d6h	; 6a80  ......<{t.<}t...
	defb 0eah,072h,048h,0e9h,00dh,001h,0a1h,028h,006h,089h,036h,026h,006h,0ebh,016h,0a1h	; 6a90  .rH....(..6&....
	defb 024h,006h,00bh,0c0h,074h,00fh,03dh,0ffh,0ffh,074h,003h,048h,074h,007h,08bh,036h	; 6aa0  $...t.=..t.Ht..6
	defb 026h,006h,089h,077h,002h,0a3h,024h,006h,0e9h,031h,0ffh,081h,0fbh,0f4h,005h,075h	; 6ab0  &..w..$..1.....u
	defb 023h,083h,03eh,0f0h,005h,000h,075h,003h,0e8h,0cch,0e1h,032h,0c0h,0a2h,0fah,003h	; 6ac0  #.>...u....2....
	defb 0a2h,02bh,006h,02eh,080h,026h,032h,002h,0feh,0f8h,0c3h,08bh,036h,0f2h,005h,0e8h	; 6ad0  .+...&2.....6...
	defb 0bch,0e1h,0ebh,0e7h,0a1h,028h,006h,0a3h,06eh,001h,083h,0ebh,006h,0e8h,001h,003h	; 6ae0  .....(..n.......
	defb 0e9h,0f2h,0feh,0e8h,0ceh,0ech,072h,0e3h,0e8h,0ebh,001h,08bh,037h,080h,07ch,0fdh	; 6af0  ......r.....7.|.
	defb 000h,078h,007h,046h,046h,080h,03ch,000h,075h,002h,033h,0f6h,032h,0c0h,0a2h,02ah	; 6b00  .x.FF.<.u.3.2..*
	defb 006h,033h,0c0h,080h,0fah,063h,075h,00bh,056h,0b2h,001h,0e8h,013h,0fch,05bh,072h	; 6b10  .3...cu.V.....[r
	defb 0bah,0ebh,028h,080h,0fah,000h,075h,00dh,0a1h,06eh,001h,0b4h,002h,00ah,0c0h,079h	; 6b20  ..(...u..n.....y
	defb 004h,0f6h,0d0h,0b4h,004h,056h,08bh,077h,004h,080h,0cah,0e0h,0e8h,0f9h,0fbh,05bh	; 6b30  .....V.w.......[
	defb 072h,099h,00bh,0c0h,074h,003h,089h,044h,006h,0b0h,001h,0c6h,006h,0fah,003h,010h	; 6b40  r...t..D........
	defb 087h,0deh,052h,0ffh,036h,072h,001h,0e8h,042h,009h,08fh,006h,072h,001h,05ah,08bh	; 6b50  ..R.6r..B...r.Z.
	defb 01eh,0ech,005h,0a3h,06eh,001h,0e8h,050h,0fdh,073h,00fh,00ah,0c0h,075h,008h,08ah	; 6b60  ....n..P.s...u..
	defb 016h,02ah,006h,00ah,0d2h,075h,09ah,0e9h,06bh,0feh,086h,0c2h,080h,0fch,001h,074h	; 6b70  .*...u..k......t
	defb 08dh,08ah,0c2h,080h,0fch,002h,074h,00ah,080h,0fch,004h,075h,0eah,0e8h,0a4h,0fbh	; 6b80  ......t....u....
	defb 0ebh,04eh,0f9h,0c3h,0e8h,00bh,002h,073h,003h,0e9h,03fh,0ffh,0e8h,047h,001h,0f9h	; 6b90  .N.....s..?..G..
	defb 0c3h,033h,0c9h,0e8h,01ch,000h,073h,003h,0e9h,030h,0ffh,03ch,02ch,074h,00fh,089h	; 6ba0  .3....s..0.<,t..
	defb 016h,028h,006h,00ah,0c0h,075h,001h,04eh,0e8h,02bh,001h,08bh,077h,002h,0ebh,034h	; 6bb0  .(...u.N.+..w..4
	defb 033h,0c9h,053h,0b2h,000h,0e8h,06fh,0e8h,05bh,0ach,0c3h,0ach,03ch,023h,074h,047h	; 6bc0  3.S...o.[...<#tG
	defb 04eh,0e8h,083h,001h,072h,03eh,0e8h,00dh,001h,00ah,0c0h,075h,01ah,0e8h,06ch,0fbh	; 6bd0  N...r>.....u..l.
	defb 072h,032h,08bh,047h,004h,083h,0c3h,006h,081h,0fbh,024h,006h,074h,026h,0e8h,034h	; 6be0  r2.G......$.t&.4
	defb 0fch,0e8h,0fdh,001h,0e9h,0f5h,0fdh,0e8h,089h,001h,072h,0e6h,0e8h,016h,0deh,02ch	; 6bf0  ..........r....,
