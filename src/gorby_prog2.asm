; ==========================================================================
; Gorby no Pipeline Daisakusen - Compile (1991) - MSX2 - disquete de 720 KB - modulo prog2
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0077c


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l0f33h:	equ 0x00f33

; ----------------------------------------------------------------------
; DATOS gancho_c700: Se copia a 0xC700 (prog:0218) y H.TIMI salta aqui: ld
;   a,(C018) / pop iy / ld ix,0A1B / call C042 = cada interrupcion, prog2:0A1B
;   en la RAM del programa
;   0x077c..0x0789  (13 bytes)

; ----------------------------------------------------------------------
; =====  La biblioteca del programa: el motor de sonido  =====
; ----------------------------------------------------------------------
DATA_gancho_c700:
	defb 03ah,018h,0c0h,0f5h,0fdh,0e1h,0ddh,021h,01bh,00ah,0cdh,042h,0c0h	; 077c  :......!...B.

; ----------------------------------------------------------------------
; DATOS vars_sonido: Las variables del motor (ceros en el disco): 0x078D
;   estado, 0x078E-0x079D los registros del PSG, 0x07A2-0x07E7 los registros
;   FM de cada canal y su copia, 0x07E8 la salida, 0x07EB 13 canales de 0x28
;   bytes, 0x09F3 el canal de efectos
;   0x0789..0x0a1b  (658 bytes)
DATA_vars_sonido:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0789  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0799  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 07a9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 07b9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 07c9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 07d9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 07e9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 07f9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0809  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0819  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0829  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0839  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0849  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0859  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0869  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0879  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0889  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0899  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 08a9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 08b9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 08c9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 08d9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 08e9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 08f9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0909  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0919  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0929  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0939  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0949  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0959  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0969  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0979  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0989  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0999  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 09a9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 09b9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 09c9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 09d9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 09e9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 09f9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0a09  ................
	defb 000h,000h	; 0a19

; ======================================================================
; CODIGO 0x0a1b..0x0e7f  (1124 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Cada canal ocupa 0x28 bytes (IX). Los 9 primeros (11 con FM) vienen del sonido al empezar (prog2:1A7F):
; +00 estado (0 = parado; bits 0-1 tono/ruido, 1 tambien percusion, 3 la nota es el periodo del ruido,
; 2 y 3 respetan lo que otro canal puso, 4 ligado, 5 manda sobre los canales de antes, 6 no se puede quitar)  +01 volumen 0-15 (bit 4 envolvente del PSG)
; +02 envolvente (prog2:1DDD; con bit 4 de +01, la forma del PSG)  +03 vibrato (prog2:1D9F)  +04 transporte
; +05 tempo (0 = cada cuadro)  +06 el canal del chip (PSG 0-2, FM 0-8)  +07/08 por donde va  +09 instrumento FM
; +0A mas del FM (bit 5 sostenido; 0-7 la percusion)  +0B banderas (E')  +0C banderas (C')  +0D cuadros de la nota
; +0E su duracion  +0F acumulador del tempo  +10/11 contadores de repeticion  +12 volumen FM  +13 nota
; +14 el numero del sonido  +15 cuanto suena (staccato)  +16/17 frecuencia  +18/19/1A rampa de volumen
; +1B nota del barrido  +1C/1D destino del portamento (o ruido)  +1E paso de la envolvente  +1F paso del vibrato
; +20 velocidad del portamento / barrido  +21 afinacion  +22/23 la segunda voz  +24/25 periodo de la envolvente
; del PSG  +26/27 la vuelta de la subrutina. E' = +0B: 0 segunda voz, 1 rampa acabada, 2 la nota suena,
; 3 con el fundido, 4 rampa hacia abajo, 5 rampa, 6 sentido del barrido, 7 barrido. C' = +0C: 0 portamento,
; 1 callado, 2 el mismo sonido otra vez. D' = +00.
; ----------------------------------------------------------------------
cuadro_sonido:		; Cada interrupcion (por 0xC700): avanza los 13 canales de musica (o el de efectos) y vuelca a los chips
	ld hl,0078dh		;0a1b   ; el estado del motor
	bit 2,(hl)		;0a1e   ; bit 2 de 0x078D: ya esta dentro (la interrupcion no entra dos veces)
	ret nz			;0a20   ; ya dentro: vuelve
	call corta_efectos		;0a21   ; corta los sonidos que se pidieron parar
	call salidas_a_cero		;0a24   ; las salidas a cero: cada canal las rellena
	set 2,(hl)		;0a27   ; dentro
	bit 0,(hl)		;0a29   ; bit 0: callarlo todo (la pausa, prog2:19AF)
	jp z,L_0A4D		;0a2b   ; no
	res 0,(hl)		;0a2e   ; una sola vez
	push hl			;0a30
	sub a			;0a31   ; A = 0: el sonido 0...
	call arranca		;0a32   ; ... arrancado (el silencio)
	ld hl,007f7h		;0a35   ; el +0C del primer canal
	ld de,00028h		;0a38   ; 0x28 bytes cada uno
	ld b,00eh		;0a3b   ; los 14 (con el de efectos)
L_0A3D:
	set 1,(hl)		;0a3d   ; callado: vuelve a sonar con su nota siguiente
	add hl,de			;0a3f   ; el siguiente
	djnz L_0A3D		;0a40   ; todos
	pop hl			;0a42   ; el estado
	jr L_0A4D		;0a43   ; sigue
L_0A45:
	ld b,001h		;0a45   ; el canal de efectos (0x09F3) cuando suena uno
	ld ix,009f3h		;0a47
	jr L_0A5D		;0a4b   ; uno solo
L_0A4D:
	bit 1,(hl)		;0a4d   ; bit 1: en pausa?
	jr nz,L_0A45		;0a4f   ; si: solo el canal de efectos
	ld a,(009f3h)		;0a51   ; suena el canal de efectos?
	and a			;0a54
	jr nz,L_0A45		;0a55   ; si: solo el (los demas no avanzan)
	ld b,00dh		;0a57   ; 13 canales de 0x28 bytes desde 0x07EB
	ld ix,007ebh		;0a59
L_0A5D:
	ld a,(ix+000h)		;0a5d   ; el estado del canal
	and a			;0a60   ; parado?
	jp z,L_0B0B		;0a61   ; si: el siguiente
	ld d,a			;0a64   ; D' = estado
	ld e,(ix+00bh)		;0a65   ; E' = banderas +0B
	ld c,(ix+00ch)		;0a68   ; C' = banderas +0C
	exx			;0a6b   ; a las de siempre
	ld a,(ix+005h)		;0a6c   ; el tempo
	and a			;0a6f   ; 0: cada cuadro
	jr z,L_0A7A		;0a70
	add a,(ix+00fh)		;0a72   ; + el acumulador
	ld (ix+00fh),a		;0a75
	jr nc,L_0AA0		;0a78   ; sin acarreo: este cuadro no avanza la nota
L_0A7A:
	ld b,(ix+00dh)		;0a7a   ; los cuadros de la nota
	exx			;0a7d
	bit 2,e		;0a7e   ; la nota suena?
	exx			;0a80
	jr z,L_0A95		;0a81   ; no
	ld a,(ix+015h)		;0a83   ; cuanto suena (staccato)
	and a			;0a86   ; 0: toda la duracion
	jr z,L_0A95		;0a87
	cp b			;0a89   ; ya?
	jr z,L_0A8E		;0a8a   ; justo
	jr nc,L_0A95		;0a8c   ; aun no
L_0A8E:
	exx			;0a8e
	res 2,e		;0a8f   ; se suelta la nota
	ld (ix+00bh),e		;0a91
	exx			;0a94
L_0A95:
	inc b			;0a95   ; un cuadro mas
	ld (ix+00dh),b		;0a96
	ld a,b			;0a99
	cp (ix+00eh)		;0a9a   ; la duracion?
	call z,siguiente		;0a9d   ; si: lo siguiente de la musica (prog2:0F2A)
L_0AA0:
	ld a,(ix+002h)		;0aa0   ; la envolvente
	add a,a			;0aa3   ; x 2
	jr z,L_0AAD		;0aa4   ; ninguna: el volumen tal cual
	bit 4,(ix+001h)		;0aa6   ; la del PSG?
	jp z,L_0AB6		;0aaa   ; no: la de la tabla
L_0AAD:
	ld a,(ix+001h)		;0aad   ; el volumen
	ld (007eah),a		;0ab0   ; 0x07EA: el volumen de salida del canal
	jp L_0AB9		;0ab3   ; sigue
L_0AB6:
	call paso_envolvente		;0ab6   ; un paso de la envolvente (prog2:1362)
L_0AB9:
	exx			;0ab9
	bit 0,c		;0aba   ; portamento?
	exx			;0abc
	call nz,paso_portamento		;0abd   ; si: prog2:1428
	ld a,(ix+003h)		;0ac0   ; el vibrato
	and 03fh		;0ac3
	add a,a			;0ac5   ; x 2
	call nz,paso_vibrato		;0ac6   ; si hay: prog2:13CC
	exx			;0ac9
	bit 1,d		;0aca   ; percusion?
	exx			;0acc
	call nz,paso_ruido		;0acd   ; si: prog2:14C7 (el ruido)
	exx			;0ad0
	bit 7,e		;0ad1   ; barrido?
	exx			;0ad3
	call nz,barrido		;0ad4   ; si: prog2:0E9A
	call salida		;0ad7   ; la nota y el volumen a los registros (prog2:152B)
	exx			;0ada
	bit 5,e		;0adb   ; rampa de volumen?
	jp z,L_0B08		;0add   ; no
	ld a,(ix+018h)		;0ae0   ; su paso
	add a,(ix+019h)		;0ae3   ; + el acumulador
	ld (ix+019h),a		;0ae6
	jr nc,L_0B08		;0ae9   ; sin acarreo: aun no
	ld a,(ix+001h)		;0aeb   ; el volumen
	cp (ix+01ah)		;0aee   ; el de destino?
	jp nz,L_0AF9		;0af1   ; no
	set 1,e		;0af4   ; si: rampa acabada
	jp L_0B08		;0af6
L_0AF9:
	res 1,e		;0af9   ; aun no
	ld a,(ix+001h)		;0afb   ; el volumen
	dec a			;0afe   ; - 1
	bit 4,e		;0aff   ; hacia abajo?
	jr nz,L_0B05		;0b01   ; si
	add a,002h		;0b03   ; no: + 1
L_0B05:
	ld (ix+001h),a		;0b05   ; el nuevo volumen
L_0B08:
	ld (ix+00bh),e		;0b08   ; las banderas, guardadas
L_0B0B:
	ld a,(0078dh)		;0b0b   ; el estado del motor
	and 03fh		;0b0e   ; sin los bits 6-7 (los de este canal)
	ld (0078dh),a		;0b10
	ld de,00028h		;0b13   ; 0x28
	add ix,de		;0b16   ; el canal siguiente
	dec b			;0b18
	jp nz,L_0A5D		;0b19   ; todos
	call corta_efectos		;0b1c   ; los que se pidieron parar mientras
	ld hl,0078dh		;0b1f   ; el estado
	bit 5,(hl)		;0b22   ; bit 5: fundido?
	jr z,L_0B4D		;0b24   ; no
	ld de,(0079fh)		;0b26   ; E = acumulador (0x079F), D = el volumen de destino (0x07A0)
	ld a,(0079eh)		;0b2a   ; la velocidad
	add a,e			;0b2d   ; + el acumulador
	ld (0079fh),a		;0b2e
	jr nc,L_0B4D		;0b31   ; sin acarreo: aun no
	ld a,(007a1h)		;0b33   ; el volumen general
	cp d			;0b36   ; el de destino?
	jr z,L_0B4D		;0b37   ; ya: no se mueve
	bit 4,(hl)		;0b39   ; bit 4: hacia abajo?
	jr nz,L_0B49		;0b3b   ; si
	inc a			;0b3d   ; no: + 1
	ld (007a1h),a		;0b3e
	cp d			;0b41   ; el de destino?
	jr nz,L_0B4D		;0b42   ; no
	call L_110E		;0b44   ; si: fundido acabado (prog2:110E)
	jr L_0B4D		;0b47
L_0B49:
	dec a			;0b49   ; - 1
	ld (007a1h),a		;0b4a
L_0B4D:
	ld hl,0078dh		;0b4d   ; el estado
	res 2,(hl)		;0b50   ; fuera: la interrupcion puede volver a entrar
vuelca_fm:		; 0x07E8: bit 7 = hay FM; bit 5 = MSX-AUDIO (Y8950, puertos 0xC0/0xC1), si no MSX-MUSIC (OPLL, 0x7C/0x7D); bit 6 = 9 canales sin percusion (si no, 6 + percusion)
	ld a,(007e8h)		;0b52   ; 0x07E8: los chips
	and a			;0b55
	jp p,vuelca_psg		;0b56   ; sin FM: solo el PSG
	ld bc,01ca7h		;0b59   ; los instrumentos: 8 bytes cada uno desde prog2:1CA7
	bit 5,a		;0b5c   ; MSX-AUDIO?
	jp z,vuelca_opll		;0b5e   ; no: MSX-MUSIC
	push bc			;0b61   ; la tabla de instrumentos
	ld d,000h		;0b62   ; D = canal
	ld e,000h		;0b64   ; E = el primer operador del canal
	ld ix,007a2h		;0b66   ; los registros FM de cada canal
	exx			;0b6a
	ld de,007d1h		;0b6b   ; DE' = la copia de 0xA0 (frecuencia)
	ld hl,007dah		;0b6e   ; HL' = la copia de 0xB0 (bloque y tecla)
	ld b,006h		;0b71   ; 6 canales (con percusion)
	bit 6,a		;0b73   ; 9 sin percusion?
	jr z,L_0B79		;0b75
	ld b,009h		;0b77   ; 9
L_0B79:
	exx			;0b79
L_0B7A:
	ld a,(ix+01bh)		;0b7a   ; el instrumento del canal (0x07BD + canal)
	ld l,a			;0b7d
	ld h,000h		;0b7e
	add hl,hl			;0b80   ; x 8
	add hl,hl			;0b81
	add hl,hl			;0b82
	cp 010h		;0b83   ; del 0x10 en adelante...
	jp nc,L_0B8E		;0b85   ; ... de la tabla apilada
	ld bc,01ca7h		;0b88   ; los primeros: la de prog2:1CA7
	jp L_0B90		;0b8b
L_0B8E:
	pop bc			;0b8e   ; la apilada
	push bc			;0b8f
L_0B90:
	add hl,bc			;0b90   ; + el instrumento x 8
	push hl			;0b91
	pop iy		;0b92   ; IY = sus 8 bytes
	cp (ix+024h)		;0b94   ; el mismo que se puso (0x07C6 + canal)?
	jp z,L_0C28		;0b97   ; si: solo el volumen y la nota
	ld (ix+024h),a		;0b9a   ; el nuevo
	ld a,e			;0b9d   ; 0x20 + operador: modulador
	or 020h		;0b9e
	out (0c0h),a		;0ba0
	ld a,(iy+000h)		;0ba2   ; byte 0
	out (0c1h),a		;0ba5
	call espera_fm		;0ba7
	ld a,e			;0baa   ; 0x23 + operador: portador
	or 020h		;0bab
	add a,003h		;0bad
	out (0c0h),a		;0baf
	ld a,(iy+001h)		;0bb1   ; byte 1
	out (0c1h),a		;0bb4
	call L_0E83		;0bb6
	bit 5,(iy+003h)		;0bb9   ; bit 5 del byte 3: el volumen va tambien al modulador
	jp nz,L_0BCF		;0bbd   ; si: su 0x40 lo pone el volumen
	ld a,e			;0bc0   ; 0x40 + operador: el nivel del modulador
	or 040h		;0bc1
	out (0c0h),a		;0bc3
	ld a,(iy+002h)		;0bc5   ; byte 2
	out (0c1h),a		;0bc8
	call espera_fm		;0bca
	add a,000h		;0bcd   ; (relleno)
L_0BCF:
	ld a,e			;0bcf   ; 0x60 + operador: ataque y caida del modulador
	or 060h		;0bd0
	out (0c0h),a		;0bd2
	ld a,(iy+004h)		;0bd4   ; byte 4
	out (0c1h),a		;0bd7
	call espera_fm		;0bd9
	ld a,e			;0bdc   ; 0x63: los del portador
	or 060h		;0bdd
	add a,003h		;0bdf
	out (0c0h),a		;0be1
	ld a,(iy+005h)		;0be3   ; byte 5
	out (0c1h),a		;0be6
	call espera_fm		;0be8
	ld a,e			;0beb   ; 0x80 + operador: sostenido y relajacion del modulador
	or 080h		;0bec
	add a,000h		;0bee
	out (0c0h),a		;0bf0
	ld a,(iy+006h)		;0bf2   ; byte 6
	out (0c1h),a		;0bf5
	bit 5,(ix+009h)		;0bf7   ; bit 5 de 0x07AB + canal: nota sostenida?
	ld a,(iy+007h)		;0bfb   ; byte 7: los del portador
	jp z,L_0C05		;0bfe   ; no
	and 0f0h		;0c01   ; si: relajacion 5
	or 005h		;0c03
L_0C05:
	ld b,a			;0c05
	ld a,e			;0c06   ; 0x83 + operador
	or 080h		;0c07
	add a,003h		;0c09
	out (0c0h),a		;0c0b
	ld a,b			;0c0d
	out (0c1h),a		;0c0e
	ld a,(iy+003h)		;0c10   ; byte 3
	add a,a			;0c13   ; la realimentacion (bits 1-3)...
	bit 6,a		;0c14   ; bit 6: la conexion
	jr z,L_0C1A		;0c16
	or 001h		;0c18   ; ... al bit 0
L_0C1A:
	and 00fh		;0c1a
	ld b,a			;0c1c
	ld a,d			;0c1d   ; 0xC0 + canal
	or 0c0h		;0c1e
	out (0c0h),a		;0c20
	ld a,b			;0c22
	out (0c1h),a		;0c23
	nop			;0c25   ; (espera)
	and 000h		;0c26
L_0C28:
	ld a,(ix+009h)		;0c28   ; el 0xB0 del canal
	and a			;0c2b   ; 0: callado
	jr nz,L_0C38		;0c2c   ; no
	exx			;0c2e
	cp (hl)			;0c2f   ; ya estaba callado?
	jp z,L_0CD7		;0c30   ; si: el canal siguiente
	exx			;0c33
	ld (ix+012h),00fh		;0c34   ; volumen 15: el minimo
L_0C38:
	ld a,e			;0c38   ; 0x43 + operador: el nivel del portador
	or 040h		;0c39
	add a,003h		;0c3b
	out (0c0h),a		;0c3d
	ld a,(ix+012h)		;0c3f   ; el volumen (0 = el mas alto)
	add a,a			;0c42   ; x 4
	add a,a			;0c43
	cp 03ch		;0c44   ; 15?
	jr nz,L_0C4A		;0c46   ; no
	add a,003h		;0c48   ; si: 0x3F, el silencio
L_0C4A:
	ld c,a			;0c4a
	ld a,(iy+003h)		;0c4b   ; byte 3: la escala por tecla...
	and 0c0h		;0c4e   ; ... bits 6-7
	or c			;0c50   ; + el nivel
	out (0c1h),a		;0c51
	bit 5,(iy+003h)		;0c53   ; el modulador tambien?
	jp z,L_0C6D		;0c57   ; no
	ld a,(iy+002h)		;0c5a   ; byte 2
	and 0c0h		;0c5d   ; su escala
	or c			;0c5f   ; + el nivel
	ld c,a			;0c60
	ld a,e			;0c61   ; 0x40 + operador
	or 040h		;0c62
	out (0c0h),a		;0c64
	ld a,c			;0c66
	out (0c1h),a		;0c67
	push hl			;0c69   ; (espera)
	pop hl			;0c6a
	bit 0,a		;0c6b
L_0C6D:
	ld a,(ix+000h)		;0c6d   ; 0xA0: la frecuencia
	ld b,(ix+009h)		;0c70   ; 0xB0: bloque, tecla y bit 8
	add a,a			;0c73   ; el bit 7 de la frecuencia...
	rl b		;0c74   ; ... al B (el registro del Y8950 lleva 10 bits)
	jp nc,L_0C91		;0c76   ; sin el...
	ld c,a			;0c79   ; C = los 8 bits bajos
	exx			;0c7a
	ex de,hl			;0c7b   ; DE' = la copia
	cp (hl)			;0c7c   ; la misma?
	ld (hl),a			;0c7d   ; la nueva
	ex de,hl			;0c7e
	exx			;0c7f
	jp z,L_0C91		;0c80   ; si: no se escribe
	ld a,d			;0c83   ; 0xA0 + canal
	or 0a0h		;0c84
	out (0c0h),a		;0c86
	ld a,c			;0c88
	out (0c1h),a		;0c89
	bit 0,a		;0c8b   ; (espera)
	bit 0,a		;0c8d
	and 000h		;0c8f
L_0C91:
	ld a,b			;0c91   ; el 0xB0
	exx			;0c92
	cp (hl)			;0c93   ; el mismo de antes?
	jp z,L_0CD7		;0c94   ; si: el canal siguiente
	exx			;0c97
	ld a,d			;0c98   ; 0xB0 + canal
	or 0b0h		;0c99
	out (0c0h),a		;0c9b
	ld a,b			;0c9d
	bit 7,a		;0c9e   ; bit 7: soltar y golpear otra vez?
	jp z,L_0CD1		;0ca0   ; no
	and 0dfh		;0ca3   ; sin la tecla: suelta
	out (0c1h),a		;0ca5
	and 040h		;0ca7   ; bit 6: sostenido
	ld a,(iy+007h)		;0ca9   ; la relajacion del portador
	jr z,L_0CB2		;0cac   ; no
	and 0f0h		;0cae   ; si: relajacion 5
	or 005h		;0cb0
L_0CB2:
	ld c,a			;0cb2
	ld a,b			;0cb3
	and 03fh		;0cb4   ; sin los bits 6-7
	exx			;0cb6
	ld (hl),a			;0cb7   ; a la copia
	out (0c1h),a		;0cb8   ; golpea
	exx			;0cba
	ld a,e			;0cbb   ; 0x83 + operador
	or 080h		;0cbc
	add a,003h		;0cbe
	call L_0E83		;0cc0   ; (espera)
	bit 0,a		;0cc3
	and 0ffh		;0cc5
	out (0c0h),a		;0cc7
	ld a,c			;0cc9   ; la relajacion
	out (0c1h),a		;0cca
	nop			;0ccc   ; (espera)
	exx			;0ccd
	jp L_0CD7		;0cce   ; el canal siguiente
L_0CD1:
	out (0c1h),a		;0cd1   ; tal cual
	and 03fh		;0cd3   ; sin los bits 6-7
	exx			;0cd5
	ld (hl),a			;0cd6   ; a la copia
L_0CD7:
	inc de			;0cd7   ; las copias...
	inc hl			;0cd8
	inc ix		;0cd9   ; ... y los registros del canal siguiente
	dec b			;0cdb
	jp z,L_0CFA		;0cdc   ; todos
	exx			;0cdf
	inc d			;0ce0   ; el canal siguiente
	inc e			;0ce1   ; y su operador: 0, 1, 2...
	ld a,e			;0ce2
	cp 003h		;0ce3   ; tras el 2...
	jp nz,L_0CED		;0ce5
	ld e,008h		;0ce8   ; ... el 8 (los operadores del Y8950 saltan de 3 en 3 y de 8 en 8)
	jp L_0B7A		;0cea
L_0CED:
	jp c,L_0B7A		;0ced
	cp 00bh		;0cf0   ; tras el 10...
	jp nz,L_0B7A		;0cf2
	ld e,010h		;0cf5   ; ... el 16
	jp L_0B7A		;0cf7
L_0CFA:
	pop bc			;0cfa   ; la tabla
	ld a,0bdh		;0cfb   ; el registro 0xBD del Y8950: la percusion (0x07D0)
	out (0c0h),a		;0cfd
	ld a,(007d0h)		;0cff   ; la percusion sin golpes
	ld c,a			;0d02
	or 0c0h		;0d03   ; + profundidades
	out (0c1h),a		;0d05
	ld a,(007cfh)		;0d07   ; con los golpes (0x07CF)
	cp c			;0d0a   ; distinta?
	jp z,L_0D18		;0d0b   ; no
	or 0c0h		;0d0e   ; + profundidades
	call L_0E83		;0d10   ; (espera)
	nop			;0d13
	out (0c1h),a		;0d14   ; golpea
	and 03fh		;0d16
L_0D18:
	and a			;0d18   ; hay percusion?
	jp z,vuelca_psg		;0d19   ; no: el PSG
	ld bc,00350h		;0d1c   ; B = 3 registros desde 0x50
	ld de,007bah		;0d1f   ; los volumenes de la percusion (0x07BA)
	ld hl,007e3h		;0d22   ; y su copia (0x07E3)
L_0D25:
	ld a,(de)			;0d25   ; el volumen
	cp (hl)			;0d26   ; el mismo?
	jr z,L_0D5A		;0d27   ; si: el siguiente
	ld a,c			;0d29   ; 0x53 + n
	add a,003h		;0d2a
	out (0c0h),a		;0d2c
	ld a,(de)			;0d2e   ; los 4 bits bajos...
	add a,a			;0d2f
	add a,a			;0d30   ; ... x 4
	and 03ch		;0d31
	cp 03ch		;0d33   ; 15?
	jr nz,L_0D39		;0d35   ; no
	add a,003h		;0d37   ; si: el silencio
L_0D39:
	out (0c1h),a		;0d39
	ld a,c			;0d3b   ; el primero (0x50)?
	cp 050h		;0d3c
	ld a,(de)			;0d3e
	jp nz,L_0D47		;0d3f   ; no: los 4 bits altos
	add a,a			;0d42   ; si: los bajos x 4
	add a,a			;0d43
	jp L_0D49		;0d44
L_0D47:
	rrca			;0d47   ; los altos / 4
	rrca			;0d48
L_0D49:
	and 03ch		;0d49
	cp 03ch		;0d4b   ; 15?
	jr nz,L_0D51		;0d4d
	add a,003h		;0d4f   ; el silencio
L_0D51:
	ex af,af'			;0d51
	ld a,c			;0d52   ; 0x50 + n
	out (0c0h),a		;0d53
	ex af,af'			;0d55
	out (0c1h),a		;0d56
	ld a,(de)			;0d58   ; a la copia
	ld (hl),a			;0d59
L_0D5A:
	inc c			;0d5a   ; el siguiente
	inc de			;0d5b
	inc hl			;0d5c
	djnz L_0D25		;0d5d   ; los tres
	jp vuelca_psg		;0d5f   ; el PSG
vuelca_opll:		; MSX-MUSIC: el instrumento propio (0x07E6 con bit 7: sus 8 bytes de prog2:1CA7 a los registros 0-7), y por canal 0x30 (instrumento y volumen), 0x20 (clave y bloque), 0x10 (frecuencia)
	ld hl,007e6h		;0d62   ; el instrumento propio
	bit 7,(hl)		;0d65   ; por cambiar?
	jr z,L_0D86		;0d67   ; no
	res 7,(hl)		;0d69   ; una vez
	ld a,(hl)			;0d6b   ; su numero
	ld l,a			;0d6c
	ld h,000h		;0d6d
	add hl,hl			;0d6f   ; x 8
	add hl,hl			;0d70
	add hl,hl			;0d71
	add hl,bc			;0d72   ; + la tabla
	ld bc,00800h		;0d73   ; 8 registros desde el 0
L_0D76:
	ld a,c			;0d76   ; el registro
	out (07ch),a		;0d77
	ld a,(hl)			;0d79   ; el valor
	out (07dh),a		;0d7a
	inc c			;0d7c   ; el siguiente
	inc hl			;0d7d
	push hl			;0d7e   ; (espera)
	pop hl			;0d7f
	bit 0,a		;0d80
	bit 0,a		;0d82
	djnz L_0D76		;0d84   ; los 8
L_0D86:
	ld hl,007a2h		;0d86   ; HL = 0x1x de cada canal (frecuencia)
	ld de,007abh		;0d89   ; DE = 0x2x (bloque y tecla)
	ld bc,007b4h		;0d8c   ; BC = 0x3x (instrumento y volumen)
	exx			;0d8f
	ld de,007d1h		;0d90   ; DE' = la copia del 0x1x
	ld hl,007dah		;0d93   ; HL' = la copia del 0x2x
	ld c,000h		;0d96   ; C' = canal
	ld b,006h		;0d98   ; 6 canales
	bit 6,a		;0d9a   ; 9 sin percusion?
	jr z,L_0DA0		;0d9c
	ld b,009h		;0d9e
L_0DA0:
	ld a,c			;0da0   ; 0x30 + canal
	or 030h		;0da1
	exx			;0da3
	out (07ch),a		;0da4
	ld a,(de)			;0da6   ; el 0x2x
	and a			;0da7   ; 0: callado
	jr nz,L_0DCF		;0da8   ; no
	ld a,01fh		;0daa   ; instrumento 1, volumen 15 (el minimo)
	out (07dh),a		;0dac
	ld a,(de)			;0dae   ; 0
	inc bc			;0daf   ; los siguientes
	inc de			;0db0
	inc hl			;0db1
	exx			;0db2
	cp (hl)			;0db3   ; ya estaba asi?
	jr z,L_0DC7		;0db4   ; si
	ld (hl),a			;0db6   ; a la copia
	ld a,c			;0db7   ; 0x20 + canal
	or 020h		;0db8
	out (07ch),a		;0dba
	ld a,(hl)			;0dbc   ; 0: suelta
	out (07dh),a		;0dbd
	nop			;0dbf   ; (espera)
	nop			;0dc0
	jp L_0DC7		;0dc1
L_0DC4:
	inc de			;0dc4   ; los siguientes
	inc hl			;0dc5
	exx			;0dc6
L_0DC7:
	inc de			;0dc7   ; las copias siguientes
	inc hl			;0dc8
	inc c			;0dc9   ; el canal siguiente
	djnz L_0DA0		;0dca   ; todos
	jp L_0E12		;0dcc   ; la percusion
L_0DCF:
	ld a,(bc)			;0dcf   ; instrumento y volumen
	out (07dh),a		;0dd0
	inc bc			;0dd2
	ld a,(de)			;0dd3   ; el 0x2x
	exx			;0dd4
	cp (hl)			;0dd5   ; el mismo?
	jp z,L_0DF7		;0dd6   ; si: solo la frecuencia
	bit 6,a		;0dd9   ; bit 6: golpear otra vez?
	ex af,af'			;0ddb
	ld a,c			;0ddc   ; 0x20 + canal
	set 5,a		;0ddd
	exx			;0ddf
	out (07ch),a		;0de0
	ex af,af'			;0de2
	jr z,L_0DF1		;0de3   ; no
	and 0efh		;0de5   ; si: primero sin la tecla
	out (07dh),a		;0de7
	or 010h		;0de9   ; y con ella
	call espera_fm		;0deb   ; (espera)
	and 0ffh		;0dee
	nop			;0df0
L_0DF1:
	out (07dh),a		;0df1
	and 09fh		;0df3   ; sin los bits 5-6...
	exx			;0df5
	ld (hl),a			;0df6   ; ... a la copia
L_0DF7:
	ld a,(de)			;0df7   ; la copia del 0x1x
	exx			;0df8
	cp (hl)			;0df9   ; la misma?
	jp z,L_0DC4		;0dfa   ; si: el canal siguiente
	exx			;0dfd
	ld a,c			;0dfe   ; 0x10 + canal
	or 010h		;0dff
	exx			;0e01
	out (07ch),a		;0e02
	ld a,(hl)			;0e04   ; la frecuencia
	out (07dh),a		;0e05
	inc de			;0e07
	inc hl			;0e08
	exx			;0e09
	ld (de),a			;0e0a   ; a la copia
	inc de			;0e0b
	inc hl			;0e0c
	inc c			;0e0d   ; el canal siguiente
	dec b			;0e0e
	jp nz,L_0DA0		;0e0f   ; todos
L_0E12:
	ld a,00eh		;0e12   ; el registro 0x0E del OPLL: la percusion
	out (07ch),a		;0e14
	ld a,(007d0h)		;0e16   ; la percusion sin golpes
	out (07dh),a		;0e19
	ld c,a			;0e1b
	ld a,(007cfh)		;0e1c   ; con los golpes
	cp c			;0e1f   ; distinta?
	jp z,L_0E2B		;0e20   ; no
	push hl			;0e23   ; (espera)
	pop hl			;0e24
	and 0ffh		;0e25
	and 0ffh		;0e27
	out (07dh),a		;0e29   ; golpea
L_0E2B:
	and a			;0e2b   ; hay percusion?
	jr z,vuelca_psg		;0e2c   ; no: el PSG
	ld bc,00336h		;0e2e   ; 3 registros desde 0x36: los volumenes de la percusion
	ld de,007bah		;0e31   ; los nuevos
	ld hl,007e3h		;0e34   ; la copia
L_0E37:
	ld a,(de)			;0e37   ; el nuevo
	cp (hl)			;0e38   ; el mismo?
	jr z,L_0E43		;0e39   ; si
	ex af,af'			;0e3b
	ld a,c			;0e3c   ; 0x36 + n
	out (07ch),a		;0e3d
	ex af,af'			;0e3f
	out (07dh),a		;0e40
	ld (hl),a			;0e42   ; a la copia
L_0E43:
	inc c			;0e43   ; el siguiente
	inc de			;0e44
	inc hl			;0e45
	djnz L_0E37		;0e46   ; los tres
vuelca_psg:		; Los registros 0-10 del PSG desde 0x078E; y la envolvente (13, 11, 12) si 0x079C la pide
	ld hl,0078eh		;0e48   ; los registros del PSG
	sub a			;0e4b   ; A = 0: el registro 0
L_0E4C:
	di			;0e4c   ; sin interrupciones
	out (0a0h),a		;0e4d   ; el registro
	push af			;0e4f
	ld a,(hl)			;0e50   ; el valor
	out (0a1h),a		;0e51
	ei			;0e53   ; con interrupciones
	pop af			;0e54
	inc hl			;0e55   ; el siguiente
	inc a			;0e56
	cp 00bh		;0e57   ; hasta el 10
	jp nz,L_0E4C		;0e59
	ld a,(hl)			;0e5c   ; 0x079C: la forma de la envolvente
	and a			;0e5d   ; 0: ninguna
	ret z			;0e5e   ; vuelve
	res 7,a		;0e5f   ; sin el bit 7...
	ld (0079ch),a		;0e61   ; ... la siguiente vez no se repite
	jp m,L_0E6E		;0e64   ; con bit 7 solo el periodo
	ld a,00dh		;0e67   ; el registro 13: la forma (la reinicia)
	out (0a0h),a		;0e69
	ld a,(hl)			;0e6b
	out (0a1h),a		;0e6c
L_0E6E:
	inc hl			;0e6e
	ld a,00bh		;0e6f   ; el registro 11: el periodo
	out (0a0h),a		;0e71
	ld a,(hl)			;0e73
	out (0a1h),a		;0e74
	inc hl			;0e76
	ld a,00ch		;0e77   ; el registro 12
	out (0a0h),a		;0e79
	ld a,(hl)			;0e7b
	out (0a1h),a		;0e7c
	ret			;0e7e   ; vuelve

; ----------------------------------------------------------------------
; DATOS espera_larga: push hl / pop hl que nadie ejecuta: la espera de
;   prog2:0E81 tuvo dos vueltas
;   0x0e7f..0x0e81  (2 bytes)
DATA_espera_larga:
	defb 0e5h,0e1h	; 0e7f

; ======================================================================
; CODIGO 0x0e81..0x0f51  (208 bytes)
; ======================================================================


espera_fm:		; push hl / pop hl / ret: tiempo para el chip FM entre escrituras
	push hl			;0e81   ; el tiempo...
	pop hl			;0e82   ; ... para el chip FM
L_0E83:
	ret			;0e83   ; vuelve
corta_efectos:		; Si 0x078B o 0x078C piden parar, prog2:1948
	ld a,(0078bh)		;0e84   ; el primero que se pidio parar
	and a			;0e87
	call nz,suena		;0e88   ; si hay: lo corta (prog2:1948)
	ld a,(0078ch)		;0e8b   ; el segundo
	and a			;0e8e
	call nz,suena		;0e8f   ; si hay: lo corta
	sub a			;0e92
	ld (0078bh),a		;0e93   ; ya no hay
	ld (0078ch),a		;0e96
	ret			;0e99   ; vuelve
barrido:		; E' bit 7: +20 >= 0x40, de nota en nota (+20 - 0x40 notas cada cuadro, por las tablas de frecuencias); si no, la frecuencia se corre +20 bits a la derecha y se suma o resta
	ld a,(ix+020h)		;0e9a   ; la velocidad
	cp 040h		;0e9d   ; de nota en nota?
	jp c,L_0EFC		;0e9f   ; no: por frecuencia
	and 03fh		;0ea2   ; las notas por cuadro
	ld c,a			;0ea4   ; en C
	ld a,(0078dh)		;0ea5   ; el estado
	bit 7,a		;0ea8   ; bit 7: nota nueva en este cuadro?
	jr z,L_0EB9		;0eaa   ; no: un paso
	ld a,(ix+013h)		;0eac   ; la nota
	and a			;0eaf   ; silencio?
	jr z,L_0EB5		;0eb0   ; si: 0
	add a,(ix+004h)		;0eb2   ; + el transporte
L_0EB5:
	ld (ix+01bh),a		;0eb5   ; la nota del barrido
	ret			;0eb8   ; vuelve
L_0EB9:
	ld a,(ix+01bh)		;0eb9   ; la nota del barrido
	and a			;0ebc   ; 0: nada
	ret z			;0ebd   ; vuelve
	exx			;0ebe
	bit 6,e		;0ebf   ; el sentido
	exx			;0ec1
	jr nz,L_0EC7		;0ec2   ; bit 6: hacia arriba
	sub c			;0ec4   ; hacia abajo
	jr L_0EC8		;0ec5
L_0EC7:
	add a,c			;0ec7   ; hacia arriba
L_0EC8:
	jr z,L_0EF2		;0ec8   ; 0: silencio
	ld b,(ix+009h)		;0eca   ; el instrumento FM
	rlc b		;0ecd   ; 0: el PSG
	jr z,L_0ED8		;0ecf
	ld hl,01acdh		;0ed1   ; FM: la tabla de prog2:1ACD...
	cp 061h		;0ed4   ; ... de 0x60 notas
	jr L_0EDD		;0ed6
L_0ED8:
	ld hl,01b8dh		;0ed8   ; PSG: la de prog2:1B8D...
	cp 079h		;0edb   ; ... de 0x78
L_0EDD:
	jr nc,L_0EF1		;0edd   ; fuera de la tabla: silencio
	ld (ix+01bh),a		;0edf   ; la nota nueva
	add a,a			;0ee2   ; x 2
	ld e,a			;0ee3
	ld d,000h		;0ee4
	add hl,de			;0ee6   ; + la tabla
	ld e,(hl)			;0ee7   ; su frecuencia
	inc hl			;0ee8
	ld d,(hl)			;0ee9
	ld (ix+016h),e		;0eea   ; a la del canal
	ld (ix+017h),d		;0eed
	ret			;0ef0   ; vuelve
L_0EF1:
	sub a			;0ef1   ; 0
L_0EF2:
	ld (ix+01bh),a		;0ef2   ; sin nota...
	ld (ix+016h),a		;0ef5   ; ... ni frecuencia
	ld (ix+017h),a		;0ef8
	ret			;0efb   ; vuelve
L_0EFC:
	ld l,(ix+016h)		;0efc   ; la frecuencia
	ld h,(ix+017h)		;0eff
	ld b,h			;0f02   ; en BC
	ld c,l			;0f03
L_0F04:
	srl b		;0f04   ; / 2...
	rr c		;0f06
	dec a			;0f08   ; ... tantas veces como diga +20
	jp nz,L_0F04		;0f09
	exx			;0f0c
	bit 6,e		;0f0d   ; el sentido
	exx			;0f0f
	jr nz,L_0F1B		;0f10   ; bit 6: resta
	add hl,bc			;0f12   ; suma
	ld a,h			;0f13
	cp 010h		;0f14   ; pasa de 0x0FFF?
	jr c,L_0F23		;0f16   ; no
	jp L_0F20		;0f18   ; si: 0
L_0F1B:
	and a			;0f1b   ; resta
	sbc hl,bc		;0f1c
	jr nc,L_0F23		;0f1e   ; sin pasar de 0
L_0F20:
	ld hl,00000h		;0f20   ; la frecuencia a 0
L_0F23:
	ld (ix+016h),l		;0f23   ; la nueva
	ld (ix+017h),h		;0f26
	ret			;0f29   ; vuelve
siguiente:		; Lee la musica del canal desde +07/08: ordenes 0x80-0xAC (tabla prog2:0F51) hasta una nota (0x00-0x7F), un instrumento con su nota (0xC0-0xDD) o repetir la nota (0xDE-0xFF)
	ld e,(ix+007h)		;0f2a   ; por donde va
	ld d,(ix+008h)		;0f2d
	jp L_0F34		;0f30
L_0F33:
	inc de			;0f33   ; el byte siguiente
L_0F34:
	ld a,(de)			;0f34   ; el byte
	and a			;0f35
	jp p,L_1287		;0f36   ; 0x00-0x7F: una nota
	cp 0c0h		;0f39
	jp nc,instrumento_nota		;0f3b   ; 0xC0-0xFF: instrumento o repetir
	inc de			;0f3e   ; el parametro
	ld hl,l0f33h		;0f3f   ; la vuelta: prog2:0F33, a leer otro
	push hl			;0f42
	ld hl,00f51h		;0f43   ; la tabla de las ordenes
	ld b,000h		;0f46
	add a,a			;0f48   ; (orden - 0x80) x 2
	ld c,a			;0f49
	add hl,bc			;0f4a
	ld a,(hl)			;0f4b   ; la rutina
	inc hl			;0f4c
	ld h,(hl)			;0f4d
	ld l,a			;0f4e
	ld a,(de)			;0f4f   ; A = el parametro
	jp (hl)			;0f50   ; a ella

; ----------------------------------------------------------------------
; DATOS tabla_ordenes: Las rutinas de las ordenes 0x80-0xAC (2 bytes cada
;   una); las dos ultimas, 0xAB y 0xAC, las pone la musica (prog2:17DA):
;   codigo suyo
;   0x0f51..0x0fab  (90 bytes)
DATA_tabla_ordenes:
	defb 0abh,00fh,0b2h,00fh,0cfh,00fh,0d9h,00fh,0e1h,00fh,0d3h,010h,0c9h,00fh,038h,010h	; 0f51  ..............8.
	defb 0ddh,00fh,0f5h,00fh,022h,010h,048h,019h,0b0h,00fh,005h,010h,00eh,010h,012h,010h	; 0f61  ....".H.........
	defb 01eh,010h,053h,010h,08bh,011h,06ch,010h,091h,010h,0adh,010h,0ddh,010h,06eh,011h	; 0f71  ..S...l.......n.
	defb 0ffh,010h,0e1h,010h,0ebh,010h,0f8h,010h,059h,010h,003h,011h,0b6h,010h,007h,011h	; 0f81  ........Y.......
	defb 075h,011h,0bfh,010h,0c9h,010h,0cfh,011h,0dah,011h,0deh,011h,0e9h,011h,0f2h,011h	; 0f91  u...............
	defb 0fah,011h,004h,012h,03ch,010h,08fh,01dh,08fh,01dh	; 0fa1  ....<.....

; ======================================================================
; CODIGO 0x0fab..0x1706  (1883 bytes)
; ======================================================================


orden_salta:		; 0x80 nn nn: sigue en esa direccion
	ld l,a			;0fab   ; el byte bajo
	inc de			;0fac
	ld a,(de)			;0fad   ; el alto
	ld h,a			;0fae
	ex de,hl			;0faf   ; a DE
L_0FB0:
	dec de			;0fb0   ; uno antes (prog2:0F33 suma uno)...
	ret			;0fb1   ; ... y sigue. Tambien la orden 0x8C: nada
orden_repite:		; 0x81 n nn nn: resta 1 al contador +10 (+11 si n = 0x11); si no es 0 salta, si no sigue
	inc de			;0fb2   ; la direccion
	cp 011h		;0fb3   ; el segundo contador?
	jr z,L_0FC0		;0fb5   ; si
	dec (ix+010h)		;0fb7   ; uno menos
	ld a,(de)			;0fba
	jp nz,orden_salta		;0fbb   ; quedan: salta
	inc de			;0fbe   ; no: sigue
	ret			;0fbf
L_0FC0:
	dec (ix+011h)		;0fc0   ; uno menos
	ld a,(de)			;0fc3
	jp nz,orden_salta		;0fc4   ; quedan: salta
	inc de			;0fc7   ; no: sigue
	ret			;0fc8
orden_fin_aviso:		; 0x86: el canal acaba y deja su numero de sonido en 0x0789 (el juego lo lee por prog:0130)
	ld a,(ix+014h)		;0fc9   ; el numero del sonido
	ld (00789h),a		;0fcc   ; aviso
orden_fin:		; 0x82: el canal se para
	ld (ix+000h),000h		;0fcf   ; parado
	pop hl			;0fd3   ; sin la vuelta a prog2:0F33...
	pop hl			;0fd4   ; ... ni a prog2:0A9D
	exx			;0fd5
	jp L_0B0B		;0fd6   ; el canal siguiente
orden_vibrato:		; 0x83 n: el vibrato n (prog2:1D9F; bit 7 al reves, bit 6 limitado)
	ld (ix+003h),a		;0fd9
	ret			;0fdc
orden_envolvente:		; 0x88 n: la envolvente n (prog2:1DDD)
	ld (ix+002h),a		;0fdd
	ret			;0fe0
orden_portamento:		; 0x84 n: portamento a la velocidad n (0 lo quita)
	and a			;0fe1   ; 0?
	jr z,L_0FF0		;0fe2   ; si: fuera
	ld (ix+020h),a		;0fe4   ; la velocidad
	set 0,(ix+00ch)		;0fe7   ; portamento
	ld (ix+013h),000h		;0feb   ; sin nota: la siguiente empieza de golpe
	ret			;0fef
L_0FF0:
	res 0,(ix+00ch)		;0ff0   ; sin portamento
	ret			;0ff4
orden_transporte:		; 0x89 n: transporte + n (0x80 lo pone a 0)
	cp 080h		;0ff5   ; 0x80?
	jr z,L_1000		;0ff7   ; si
	add a,(ix+004h)		;0ff9   ; + el de ahora
	ld (ix+004h),a		;0ffc
	ret			;0fff
L_1000:
	ld (ix+004h),000h		;1000   ; a 0
	ret			;1004
orden_pon:		; 0x8D n v: el byte +n del canal = v
	ld c,a			;1005   ; n
	push ix		;1006   ; el canal
	pop hl			;1008
	add hl,bc			;1009   ; + n
	inc de			;100a
	ld a,(de)			;100b   ; v
	ld (hl),a			;100c
	ret			;100d
orden_1c:		; 0x8E n: +1C = n (destino del portamento o paso del ruido)
	ld (ix+01ch),a		;100e
	ret			;1011
orden_ruido:		; 0x8F n: +1D (el periodo del ruido) + n, de 0 a 31; 0 lo pone a 0
	and a			;1012   ; 0?
	jr z,L_101A		;1013   ; si: a 0
	add a,(ix+01dh)		;1015   ; + el de ahora
	and 01fh		;1018   ; 0-31
L_101A:
	ld (ix+01dh),a		;101a
	ret			;101d
orden_estado:		; 0x90 n: el estado del canal (+00) = n
	ld (ix+000h),a		;101e
	ret			;1021
orden_volumen_mas:		; 0x8A n: volumen + n, de 0 a 15
	ld c,(ix+001h)		;1022   ; el de ahora
	and a			;1025   ; hacia abajo?
	jp p,L_1031		;1026   ; no
	add a,c			;1029   ; + n (negativo)
	jr c,L_1038		;102a   ; sin pasar de 0
	ld (ix+001h),000h		;102c   ; 0
	ret			;1030
L_1031:
	add a,c			;1031   ; + n
	cp 010h		;1032   ; pasa de 15?
	jr c,L_1038		;1034   ; no
	ld a,00fh		;1036   ; 15
L_1038:
	ld (ix+001h),a		;1038   ; 0x87 n: el volumen = n (y el final de 0x8A)
	ret			;103b
orden_para:		; 0xAA n: pide parar el sonido n en el cuadro (0x078B, o 0x078C si ya hay uno)
	ld b,a			;103c   ; n
	ld a,(0078bh)		;103d   ; el primer hueco
	and a			;1040   ; libre?
	jr nz,L_1048		;1041   ; no
	ld a,b			;1043
	ld (0078bh),a		;1044   ; n
	ret			;1047
L_1048:
	ld a,(0078ch)		;1048   ; el segundo
	and a			;104b   ; libre?
	jr nz,L_1052		;104c   ; no: se pierde
	ld a,b			;104e
	ld (0078ch),a		;104f   ; n
L_1052:
	ret			;1052
orden_aviso:		; 0x91 n: 0x0789 |= n (avisos para el juego)
	ld hl,00789h		;1053
	or (hl)			;1056   ; + n
	ld (hl),a			;1057
	ret			;1058
orden_tabla:		; 0x9C n nn nn: transporte + la tabla nn[n - contador +10] (un arpegio que cambia en cada vuelta)
	sub (ix+010h)		;1059   ; n - el contador
	ld c,a			;105c
	inc de			;105d   ; la tabla
	ld a,(de)			;105e
	ld l,a			;105f
	inc de			;1060
	ld a,(de)			;1061
	ld h,a			;1062
	add hl,bc			;1063   ; + el indice
	ld a,(hl)			;1064   ; el valor
	add a,(ix+004h)		;1065   ; + el transporte
	ld (ix+004h),a		;1068
	ret			;106b
orden_rampa:		; 0x93 n v: rampa de volumen hasta n (bits 0-3; bit 7 hacia abajo) a la velocidad v (0 la quita)
	ld c,(ix+00bh)		;106c   ; las banderas
	res 1,c		;106f   ; sin acabar
	res 4,c		;1071   ; hacia arriba
	and a			;1073   ; bit 7?
	jp p,L_1079		;1074   ; no
	set 4,c		;1077   ; hacia abajo
L_1079:
	and 00fh		;1079   ; el destino
	ld (ix+01ah),a		;107b
	inc de			;107e   ; la velocidad
	ld a,(de)			;107f
	ld (ix+018h),a		;1080
	ld (ix+019h),b		;1083   ; el acumulador a 0
	set 5,c		;1086   ; rampa
	and a			;1088   ; velocidad 0?
	jr nz,L_108D		;1089   ; no
	res 5,c		;108b   ; si: sin rampa
L_108D:
	ld (ix+00bh),c		;108d
	ret			;1090
orden_barrido:		; 0x94 n: barrido a la velocidad n (bits 0-6; bit 7 el sentido); 0 lo quita. Tambien desde los instrumentos (prog2:127D)
	ld b,(ix+00bh)		;1091   ; las banderas
	res 6,b		;1094   ; un sentido
	and a			;1096   ; bit 7?
	jp p,L_109C		;1097   ; no
	set 6,b		;109a   ; el otro
L_109C:
	set 7,b		;109c   ; barrido
	and 07fh		;109e   ; la velocidad
	jr z,L_10A9		;10a0   ; 0: sin barrido
	ld (ix+020h),a		;10a2
L_10A5:
	ld (ix+00bh),b		;10a5
	ret			;10a8
L_10A9:
	res 7,b		;10a9   ; sin barrido
	jr L_10A5		;10ab
orden_si_rampa:		; 0x95 nn nn: salta si la rampa de volumen no ha acabado
	bit 1,(ix+00bh)		;10ad   ; acabada?
	jp z,orden_salta		;10b1   ; no: salta
	inc de			;10b4   ; si: sigue
	ret			;10b5
orden_si_otra_vez:		; 0x9E nn nn: salta si el sonido se volvio a pedir mientras sonaba
	bit 2,(ix+00ch)		;10b6   ; otra vez?
	jp nz,orden_salta		;10ba   ; si: salta
	inc de			;10bd   ; no: sigue
	ret			;10be
orden_si_fm:		; 0xA1 nn nn: salta si hay FM
	ld a,(007e8h)		;10bf   ; los chips
	and a			;10c2
	ld a,(de)			;10c3
	jp m,orden_salta		;10c4   ; FM: salta
	inc de			;10c7   ; no: sigue
	ret			;10c8
orden_si_psg:		; 0xA2 nn nn: salta si no hay FM
	ld a,(007e8h)		;10c9   ; los chips
	and a			;10cc
	ld a,(de)			;10cd
	jp p,orden_salta		;10ce   ; sin FM: salta
	inc de			;10d1
	ret			;10d2
orden_si_no_audio:		; 0x85 nn nn: salta si no es el MSX-AUDIO
	ld a,(007e8h)		;10d3   ; los chips
	bit 5,a		;10d6   ; MSX-AUDIO?
	jp nz,orden_salta		;10d8   ; no: salta
	inc de			;10db   ; si: sigue
	ret			;10dc
orden_tempo:		; 0x96 n: el tempo (+05)
	ld (ix+005h),a		;10dd
	ret			;10e0
orden_ligado:		; 0x99: cambia el ligado (bit 4 del estado); sin parametro
	ld a,(ix+000h)		;10e1   ; el estado
	xor 010h		;10e4   ; el bit 4, al reves
	ld (ix+000h),a		;10e6
	dec de			;10e9   ; sin parametro
	ret			;10ea
orden_llama:		; 0x9A nn nn: subrutina (un nivel; la vuelta en +26/27)
	ld c,a			;10eb   ; el byte bajo
	inc de			;10ec
	ld a,(de)			;10ed   ; el alto
	ld (ix+026h),e		;10ee   ; donde volver
	ld (ix+027h),d		;10f1
	ld e,c			;10f4
	ld d,a			;10f5
	dec de			;10f6   ; uno antes
	ret			;10f7
orden_vuelve:		; 0x9B: vuelve de la subrutina
	ld e,(ix+026h)		;10f8
	ld d,(ix+027h)		;10fb
	ret			;10fe
orden_canal:		; 0x98 n: el canal del chip (+06) = n
	ld (ix+006h),a		;10ff
	ret			;1102
orden_staccato:		; 0x9D n: la nota se suelta a los n cuadros (+15)
	ld (ix+015h),a		;1103
	ret			;1106
orden_fundido:		; 0x9F c v s g: fundido de los canales de c (bits 4-7 el primero, 0-3 cuantos mas) hasta v (bit 7 hacia abajo) a la velocidad s, desde g (si no es negativo); 0x9F 0xFF lo quita
	ld hl,0078dh		;1107   ; el estado
	cp 0ffh		;110a   ; 0xFF?
	jr nz,L_1124		;110c   ; no: uno nuevo
L_110E:
	res 5,(hl)		;110e   ; sin fundido
	ld a,00fh		;1110   ; el volumen general, al maximo
	ld (007a1h),a		;1112
	ld bc,00028h		;1115
	ld hl,007f6h		;1118   ; el +0B del primer canal
	ld a,00dh		;111b   ; los 13
L_111D:
	res 3,(hl)		;111d   ; sin el fundido
	add hl,bc			;111f
	dec a			;1120
	jr nz,L_111D		;1121
	ret			;1123   ; vuelve
L_1124:
	ld c,a			;1124   ; c
	inc de			;1125
	ld a,(de)			;1126   ; v
	ld b,a			;1127
	and 00fh		;1128   ; el destino
	ld (007a0h),a		;112a
	res 4,(hl)		;112d   ; hacia arriba
	set 5,(hl)		;112f   ; fundido
	bit 7,b		;1131   ; bit 7?
	jr z,L_1137		;1133   ; no
	set 4,(hl)		;1135   ; hacia abajo
L_1137:
	sub a			;1137   ; el acumulador a 0
	ld (0079fh),a		;1138
	inc de			;113b   ; s
	ld a,(de)			;113c
	ld (0079eh),a		;113d   ; la velocidad
	inc de			;1140   ; g
	ld a,(de)			;1141
	and a			;1142   ; negativo?
	jp m,L_1149		;1143   ; si: desde el de ahora
	ld (007a1h),a		;1146   ; desde g
L_1149:
	push de			;1149
	ld a,c			;114a   ; c
	and 00fh		;114b   ; cuantos mas
	ld b,a			;114d
	ld a,c			;114e   ; el primero...
	rrca			;114f
	rrca			;1150
	rrca			;1151
	and 01eh		;1152   ; ... x 2
	ld e,a			;1154
	ld d,000h		;1155
	ld hl,01ab3h		;1157   ; la tabla de los canales
	add hl,de			;115a
	ld e,(hl)			;115b   ; el primero
	inc hl			;115c
	ld d,(hl)			;115d
	ld hl,0000bh		;115e   ; su +0B
	add hl,de			;1161
	ld de,00028h		;1162   ; 0x28
L_1165:
	set 3,(hl)		;1165   ; con el fundido
	add hl,de			;1167   ; el siguiente
	dec b			;1168
	jp p,L_1165		;1169   ; todos
	pop de			;116c
	ret			;116d
orden_afina:		; 0x97 n: afinacion + n (+21)
	add a,(ix+021h)		;116e
	ld (ix+021h),a		;1171
	ret			;1174
orden_segunda_voz:		; 0xA0 n i d s: una segunda voz en otro canal, a n de volumen, con el instrumento i, d de desafinado y s de desplazamiento (prog2:156D); 0xA0 0 la quita
	and a			;1175   ; 0?
	jr nz,L_117D		;1176   ; no
	res 0,(ix+00bh)		;1178   ; sin segunda voz
	ret			;117c
L_117D:
	set 0,(ix+00bh)		;117d   ; con segunda voz
	ld (ix+022h),e		;1181   ; sus 4 bytes, aqui mismo
	ld (ix+023h),d		;1184
	inc de			;1187   ; saltados
	inc de			;1188
	inc de			;1189
	ret			;118a
orden_ritmo:		; 0x92 n: con FM, n = 6 vuelve la percusion; otro, 9 canales de melodia sin percusion
	ld hl,007e8h		;118b   ; los chips
	bit 7,(hl)		;118e
	ret p			;1190   ; sin FM: nada
	cp 006h		;1191   ; 6?
	jr z,L_11BF		;1193   ; si: la percusion
	bit 6,(hl)		;1195   ; ya sin percusion?
	ret nz			;1197   ; si: nada
	set 6,(hl)		;1198   ; 9 canales
	ld c,016h		;119a   ; 0x16: los registros de los canales 6-8 del OPLL
	ld a,0ffh		;119c
	ld (007c3h),a		;119e   ; sus volumenes...
	ld (007c4h),a		;11a1
	ld (007c5h),a		;11a4   ; ... al minimo
	bit 5,(hl)		;11a7   ; MSX-AUDIO?
	jr z,L_11AD		;11a9   ; no
	ld c,0a6h		;11ab   ; 0xA6: los suyos
L_11AD:
	push de			;11ad
	ld de,007d7h		;11ae   ; las copias
	ld hl,007e0h		;11b1
	ld b,003h		;11b4   ; 3 canales
	call L_18C4		;11b6   ; a 0 (prog2:18C4)
	pop de			;11b9
	sub a			;11ba
	ld (007cfh),a		;11bb   ; sin golpes
	ret			;11be
L_11BF:
	bit 6,(hl)		;11bf   ; con percusion ya?
	ret z			;11c1   ; si: nada
	res 6,(hl)		;11c2   ; con percusion
	push de			;11c4
	call pon_percusion		;11c5   ; sus registros (prog2:184C)
	pop de			;11c8
	ld a,020h		;11c9   ; 0x20: el modo percusion
	ld (007cfh),a		;11cb
	ret			;11ce
orden_instrumento:		; 0xA3 n: con FM, el instrumento n (+09)
	ld hl,007e8h		;11cf   ; los chips
	bit 7,(hl)		;11d2
	jr z,L_11D9		;11d4   ; sin FM: nada
	ld (ix+009h),a		;11d6
L_11D9:
	ret			;11d9
orden_fm_extra:		; 0xA4 n: +0A = n (bit 5 sostenido; 0-7 el golpe de percusion)
	ld (ix+00ah),a		;11da
	ret			;11dd
orden_salta_si_fm:		; 0xA5: con FM se salta los dos bytes siguientes; sin FM no hace nada
	ld a,(007e8h)		;11de   ; los chips
	and a			;11e1
	jp p,L_11E7		;11e2   ; sin FM
L_11E5:
	inc de			;11e5   ; saltados
	ret			;11e6
L_11E7:
	dec de			;11e7   ; sin parametro
	ret			;11e8
orden_salta_si_psg:		; 0xA6: sin FM se salta los dos bytes siguientes
	ld a,(007e8h)		;11e9   ; los chips
	and a			;11ec
	jp p,L_11E5		;11ed   ; sin FM: saltados
	jr L_11E7		;11f0   ; con FM: sin parametro
orden_si_canal:		; 0xA7 n: si no va por el canal n del chip, se salta los dos bytes siguientes
	cp (ix+006h)		;11f2   ; el canal
	jr z,L_11F9		;11f5   ; si: sigue
	inc de			;11f7   ; no: saltados
	inc de			;11f8
L_11F9:
	ret			;11f9
orden_salta_canal:		; 0xA8 n nn nn: salta si va por el canal n del chip
	inc de			;11fa
	cp (ix+006h)		;11fb   ; el canal
	ld a,(de)			;11fe
	jp z,orden_salta		;11ff   ; si: salta
	inc de			;1202   ; no: sigue
	ret			;1203
orden_envolvente_psg:		; 0xA9 f pp pp: la envolvente del PSG con la forma f y el periodo pp; 0xA9 0 e: la quita y pone la envolvente e
	and a			;1204   ; 0?
	jp z,L_121A		;1205   ; si: fuera
	ld (ix+002h),a		;1208   ; la forma
	set 4,(ix+001h)		;120b   ; con la del PSG
	inc de			;120f
	ld a,(de)			;1210   ; el periodo
	ld (ix+024h),a		;1211
	inc de			;1214
	ld a,(de)			;1215
	ld (ix+025h),a		;1216
	ret			;1219
L_121A:
	res 4,(ix+001h)		;121a   ; sin la del PSG
	inc de			;121e
	ld a,(de)			;121f   ; la de la tabla
	ld (ix+002h),a		;1220
	inc de			;1223
	ret			;1224
repite_nota:		; 0xDE-0xFF: la misma nota otra vez; el byte es ya su duracion
	ld a,(ix+013h)		;1225   ; la nota de antes
	jp nota		;1228   ; sin avanzar: el byte es la duracion
instrumento_nota:		; 0xC0-0xDD: el instrumento (0xC0 + n) de prog2:1D3F (PSG) o prog2:1D67 (FM), 8 bytes: +09, +02, vibrato o barrido, ruido y tono/ruido, y su nota
	cp 0deh		;122b   ; 0xDE en adelante...
	jp nc,repite_nota		;122d   ; ... repetir
	sub 0c0h		;1230   ; n
	jr c,repite_nota		;1232   ; (no pasa)
	add a,a			;1234   ; x 8
	add a,a			;1235
	add a,a			;1236
	ld c,a			;1237
	ld b,000h		;1238
	ld a,(ix+009h)		;123a   ; el instrumento FM
	and a			;123d   ; 0: el PSG
	jr z,L_1246		;123e
	ld hl,01d67h		;1240   ; FM: la tabla de prog2:1D67
	jp L_1249		;1243
L_1246:
	ld hl,01d3fh		;1246   ; PSG: la de prog2:1D3F
L_1249:
	add hl,bc			;1249   ; + n x 8
	ld a,(hl)			;124a   ; byte 0
	ld (ix+009h),a		;124b   ; el instrumento FM
	inc hl			;124e   ; byte 1
	ld a,(hl)			;124f   ; la envolvente
	ld (ix+002h),a		;1250
	inc hl			;1253   ; byte 2
	ld a,(hl)			;1254
	ld c,a			;1255   ; en C
	inc hl			;1256   ; byte 3
	ld a,(hl)			;1257
	ld b,a			;1258   ; en B
	and 01fh		;1259   ; bits 0-4...
	ld (ix+01dh),a		;125b   ; ... el periodo del ruido
	ld (ix+00ah),a		;125e   ; ... y +0A
	ld a,b			;1261   ; bits 5-6...
	and 060h		;1262
	rlca			;1264   ; ... a los bits 0-1
	rlca			;1265
	rlca			;1266
	ld b,a			;1267
	ld a,(ix+000h)		;1268   ; el estado
	and 0fch		;126b   ; sin tono ni ruido
	or b			;126d   ; + los suyos
	ld (ix+000h),a		;126e
	bit 7,(hl)		;1271   ; bit 7: el byte 2 es un barrido?
	jr nz,L_127C		;1273   ; si
	res 7,(ix+00bh)		;1275   ; no: sin barrido
	jp L_1282		;1279
L_127C:
	ld a,c			;127c   ; el barrido
	call orden_barrido		;127d   ; (prog2:1091)
	ld c,000h		;1280   ; sin vibrato
L_1282:
	ld (ix+003h),c		;1282   ; el vibrato (o 0)
	inc hl			;1285   ; byte 4
	ld a,(hl)			;1286   ; la nota
L_1287:
	inc de			;1287   ; el byte siguiente: la duracion
nota:		; Toca la nota A: su frecuencia (prog2:1326), el portamento, la duracion (0xDE-0xFF) y el golpe; guarda por donde va
	ex af,af'			;1288   ; la nota, aparte
	ld a,(ix+013h)		;1289   ; la de antes
	and a			;128c   ; silencio?
	ex af,af'			;128d   ; la nueva otra vez (y en la otra, si la de antes era silencio)
	ld (ix+013h),a		;128e   ; la nueva
	call frecuencia		;1291   ; BC = su frecuencia
	ld a,(ix+013h)		;1294
	and a			;1297   ; silencio?
	jr z,L_12AF		;1298   ; si
	bit 0,(ix+00ch)		;129a   ; portamento?
	jr z,L_12AF		;129e   ; no
	ld (ix+01dh),b		;12a0   ; si: la frecuencia es el destino
	ld (ix+01ch),c		;12a3
	ex af,af'			;12a6   ; la de antes era silencio?
	jp z,L_12AE		;12a7   ; si: de golpe
	ex af,af'			;12aa
	jp L_12B5		;12ab   ; no: se desliza desde la de ahora
L_12AE:
	ex af,af'			;12ae
L_12AF:
	ld (ix+017h),b		;12af   ; la frecuencia
	ld (ix+016h),c		;12b2
L_12B5:
	ld hl,01d8eh		;12b5   ; la tabla de duraciones
	ld a,(de)			;12b8   ; el byte siguiente
	sub 0efh		;12b9   ; 0xEF?
	jp c,L_12D9		;12bb   ; menos: 0xDE-0xEE
	jp nz,L_12C6		;12be   ; mas: 0xF0-0xFF
	inc de			;12c1   ; 0xEF: la nota suena...
	ld a,(de)			;12c2   ; ... lo que diga el byte siguiente
	jp L_12CB		;12c3
L_12C6:
	ld c,a			;12c6   ; 0xF0-0xFF: la de la tabla
	ld b,000h		;12c7
	add hl,bc			;12c9
	ld a,(hl)			;12ca
L_12CB:
	inc de			;12cb
	ld (ix+015h),a		;12cc   ; cuanto suena (staccato)
	ex de,hl			;12cf
	add a,(hl)			;12d0   ; + el byte siguiente: lo que calla
	ex de,hl			;12d1
	ld (ix+00eh),a		;12d2   ; la duracion
	inc de			;12d5
	jp L_12F1		;12d6
L_12D9:
	sub 0efh		;12d9   ; - 0xDE
	jr z,L_12E3		;12db   ; 0xDE: la duracion en el byte siguiente
	jp nc,L_12E8		;12dd   ; 0xDF-0xEE: la de la tabla
	jp L_12F1		;12e0   ; menos: la misma duracion de antes (el byte es lo siguiente)
L_12E3:
	inc de			;12e3
	ld a,(de)			;12e4
	jp L_12ED		;12e5
L_12E8:
	ld c,a			;12e8
	ld b,000h		;12e9
	add hl,bc			;12eb
	ld a,(hl)			;12ec
L_12ED:
	inc de			;12ed
	ld (ix+00eh),a		;12ee   ; la duracion
L_12F1:
	ld hl,0078dh		;12f1   ; el estado del motor
	sub a			;12f4
	ld (ix+00dh),a		;12f5   ; la nota empieza
	ld (ix+01fh),a		;12f8   ; y el vibrato
	ex af,af'			;12fb   ; la de antes era silencio?
	jr z,L_1304		;12fc   ; si: golpe
	bit 4,(ix+000h)		;12fe   ; ligado?
	jr nz,L_130E		;1302   ; si: sin golpe
L_1304:
	ld (ix+01eh),000h		;1304   ; la envolvente desde el principio
	set 2,(ix+00bh)		;1308   ; la nota suena
	set 6,(hl)		;130c   ; bit 6: golpe en este cuadro
L_130E:
	res 1,(ix+00ch)		;130e   ; ya no callado
	set 7,(hl)		;1312   ; bit 7: nota nueva en este cuadro
	ld (ix+008h),d		;1314   ; por donde va
	ld (ix+007h),e		;1317
	exx			;131a
	ld d,(ix+000h)		;131b   ; D' = estado
	ld e,(ix+00bh)		;131e   ; E' = +0B
	ld c,(ix+00ch)		;1321   ; C' = +0C
	exx			;1324
	ret			;1325   ; vuelve
frecuencia:		; BC = la frecuencia de la nota A (+ transporte; tabla FM prog2:1ACD o PSG prog2:1B8D) + la afinacion; con el bit 3 del estado, la nota es el periodo del ruido
	ld bc,00000h		;1326   ; silencio: 0
	and a			;1329
	ret z			;132a   ; vuelve
	bit 3,(ix+000h)		;132b   ; ruido?
	jr nz,L_1359		;132f   ; si
	add a,(ix+004h)		;1331   ; + el transporte
	add a,a			;1334   ; x 2
	ld c,a			;1335
	ld a,(ix+009h)		;1336   ; el instrumento FM
	and a			;1339   ; 0: PSG
	jr z,L_1342		;133a
	ld hl,01acdh		;133c   ; FM
	jp L_1345		;133f
L_1342:
	ld hl,01b8dh		;1342   ; PSG
L_1345:
	add hl,bc			;1345   ; + la nota x 2
	ld c,(hl)			;1346   ; la frecuencia
	inc hl			;1347
	ld b,(hl)			;1348
	ld a,(ix+021h)		;1349   ; la afinacion
	and a			;134c   ; 0: nada
	ret z			;134d   ; vuelve
	ld h,000h		;134e
	jp p,L_1354		;1350   ; positiva?
	dec h			;1353   ; negativa: H = 0xFF
L_1354:
	ld l,a			;1354
	add hl,bc			;1355   ; + la frecuencia
	ld c,l			;1356
	ld b,h			;1357
	ret			;1358   ; vuelve
L_1359:
	ld c,a			;1359   ; C = la nota
	add a,(ix+004h)		;135a   ; + el transporte
	dec a			;135d
	ld (ix+01dh),a		;135e   ; el periodo del ruido
	ret			;1361   ; vuelve
paso_envolvente:		; La envolvente A/2 de la tabla prog2:1DDD (0-15 por cuadro; 0x80 se queda, 0x81 n vuelve n atras, 0x82 desde el principio, 0x83 se queda mientras suena, 0x84 n vuelve mientras suena) al volumen: 0x07EA = valor + volumen - 15
	ld hl,01dddh		;1362   ; la tabla de envolventes
	ld c,a			;1365
	ld b,000h		;1366
	add hl,bc			;1368   ; + A
	ld e,(hl)			;1369   ; la envolvente
	inc hl			;136a
	ld d,(hl)			;136b
	ex de,hl			;136c
	ld c,(ix+01eh)		;136d   ; el paso
	add hl,bc			;1370
	ld a,(hl)			;1371   ; el valor
	and a			;1372
	jp p,L_1382		;1373   ; 0-15
	cp 080h		;1376   ; 0x80?
	jr nz,L_137F		;1378   ; no: las otras marcas
	dec hl			;137a   ; se queda...
	ld a,(hl)			;137b   ; ... en el de antes, sin avanzar
	jp L_1386		;137c
L_137F:
	call marcas		;137f   ; las marcas (prog2:1393)
L_1382:
	inc c			;1382   ; el paso siguiente
	ld (ix+01eh),c		;1383
L_1386:
	add a,(ix+001h)		;1386   ; + el volumen
	sub 00fh		;1389   ; - 15
	jp nc,L_138F		;138b
	sub a			;138e   ; menos de 0: 0
L_138F:
	ld (007eah),a		;138f   ; el volumen de salida
	ret			;1392   ; vuelve
marcas:		; Las marcas 0x81-0x84 de envolventes y vibratos: HL al valor y C al paso que toca
	cp 081h		;1393   ; 0x81?
	jp nz,L_13A2		;1395   ; no
L_1398:
	inc hl			;1398   ; n
	ld a,c			;1399   ; el paso
	ld c,(hl)			;139a
	sbc hl,bc		;139b   ; n atras
	sub c			;139d
	ld c,a			;139e
	dec hl			;139f
	ld a,(hl)			;13a0   ; el valor
	ret			;13a1   ; vuelve
L_13A2:
	cp 082h		;13a2   ; 0x82?
	jp nz,L_13AD		;13a4   ; no
	sbc hl,bc		;13a7   ; al principio
	ld a,(hl)			;13a9   ; el primero
	ld c,000h		;13aa   ; paso 0
	ret			;13ac   ; vuelve
L_13AD:
	cp 083h		;13ad   ; 0x83?
	jp nz,L_13C0		;13af   ; no
	exx			;13b2
	bit 2,e		;13b3   ; la nota suena?
	exx			;13b5
	jr z,L_13BC		;13b6   ; no: sigue
	dec hl			;13b8   ; si: se queda en el de antes
	ld a,(hl)			;13b9
	dec c			;13ba
	ret			;13bb   ; vuelve
L_13BC:
	inc c			;13bc   ; el siguiente
	inc hl			;13bd
	ld a,(hl)			;13be
	ret			;13bf   ; vuelve
L_13C0:
	exx			;13c0   ; 0x84: la nota suena?
	bit 2,e		;13c1
	exx			;13c3
	jr nz,L_1398		;13c4   ; si: n atras
	inc c			;13c6   ; no: se salta la marca y la n
	inc c			;13c7
	inc hl			;13c8
	inc hl			;13c9
	ld a,(hl)			;13ca
	ret			;13cb   ; vuelve
paso_vibrato:		; El vibrato A/2 de la tabla prog2:1D9F (desplazamientos con signo por cuadro, marcas 0x81-0x84) a la frecuencia; bit 7 de +03 al reves, bit 6 sin cambiar el byte alto
	ld hl,01d9fh		;13cc   ; la tabla de vibratos
	ld c,a			;13cf
	ld b,000h		;13d0
	add hl,bc			;13d2   ; + A
	ld e,(hl)			;13d3   ; el vibrato
	inc hl			;13d4
	ld d,(hl)			;13d5
	ex de,hl			;13d6
	ld c,(ix+01fh)		;13d7   ; el paso
	add hl,bc			;13da
	ld a,(hl)			;13db   ; el valor
	and a			;13dc
	jp p,L_13E8		;13dd   ; positivo: tal cual
	cp 085h		;13e0   ; 0x81-0x84?
	jp nc,L_13E8		;13e2   ; no: negativo tal cual
	call marcas		;13e5   ; las marcas
L_13E8:
	inc c			;13e8   ; el paso siguiente
	ld (ix+01fh),c		;13e9
	ld e,(ix+003h)		;13ec   ; +03
	bit 7,e		;13ef   ; bit 7?
	jp z,L_13F6		;13f1   ; no
	cpl			;13f4   ; si: al reves
	inc a			;13f5
L_13F6:
	and a			;13f6   ; 0?
	ret z			;13f7   ; vuelve
	ld b,000h		;13f8   ; BC = con signo
	ld c,a			;13fa
	jp p,L_13FF		;13fb
	dec b			;13fe
L_13FF:
	ld l,(ix+016h)		;13ff   ; la frecuencia
	ld h,(ix+017h)		;1402
	ld a,h			;1405   ; 0?
	or l			;1406
	ret z			;1407   ; si: nada
	ld a,h			;1408   ; el byte alto
	sbc hl,bc		;1409   ; - el desplazamiento
	bit 6,e		;140b   ; sin cambiar el byte alto?
	jp z,L_1421		;140d   ; no: tal cual
	cp h			;1410   ; cambio?
	jr z,L_1421		;1411   ; no
	bit 7,b		;1413   ; se paso hacia abajo?
	jr z,L_141C		;1415   ; no
	ld (ix+016h),0ffh		;1417   ; si: 0xFF
	ret			;141b   ; vuelve
L_141C:
	ld (ix+016h),000h		;141c   ; 0
	ret			;1420   ; vuelve
L_1421:
	ld (ix+016h),l		;1421   ; la nueva
	ld (ix+017h),h		;1424
	ret			;1427   ; vuelve
paso_portamento:		; La frecuencia hacia el destino +1C/1D a +20 por cuadro, sin pasarse; con FM el byte alto es el bloque: al salir del byte bajo cambia de bloque (H +/- 2)
	ld h,(ix+017h)		;1428   ; la frecuencia
	ld l,(ix+016h)		;142b
	ld a,l			;142e   ; 0?
	or h			;142f
	ret z			;1430   ; si: nada
	ld b,(ix+01dh)		;1431   ; el destino
	ld c,(ix+01ch)		;1434
	ld a,(ix+009h)		;1437   ; FM?
	and a			;143a
	jp nz,L_1476		;143b   ; si
	push hl			;143e
	sbc hl,bc		;143f   ; comparada
	pop hl			;1441
	ret z			;1442   ; ya: nada
	jr c,L_1450		;1443   ; por debajo
	ld a,l			;1445   ; por encima: - la velocidad
	sub (ix+020h)		;1446
	ld l,a			;1449
	jr nc,L_1468		;144a
	dec h			;144c
	jp L_1468		;144d
L_1450:
	ld a,l			;1450   ; + la velocidad
	add a,(ix+020h)		;1451
	ld l,a			;1454
	jr nc,L_1458		;1455
	inc h			;1457
L_1458:
	push hl			;1458   ; se paso?
	and a			;1459
	sbc hl,bc		;145a
	pop hl			;145c
	jr z,L_146F		;145d   ; no
	jr c,L_146F		;145f   ; no
L_1461:
	ld (ix+017h),b		;1461   ; si: el destino
	ld (ix+016h),c		;1464
	ret			;1467   ; vuelve
L_1468:
	push hl			;1468   ; se paso?
	and a			;1469
	sbc hl,bc		;146a
	pop hl			;146c
	jr c,L_1461		;146d   ; si: el destino
L_146F:
	ld (ix+017h),h		;146f   ; la nueva
	ld (ix+016h),l		;1472
L_1475:
	ret			;1475   ; vuelve
L_1476:
	ld a,h			;1476   ; FM: el mismo bloque?
	cp b			;1477
	jr nz,L_1498		;1478   ; no
	ld a,l			;147a   ; el byte bajo
	cp c			;147b   ; el mismo?
	jr z,L_1475		;147c   ; ya
	jr c,L_148C		;147e   ; por debajo
	sub (ix+020h)		;1480   ; - la velocidad
	jr c,L_1488		;1483   ; se salio
L_1485:
	cp c			;1485   ; se paso?
	jr nc,L_1494		;1486   ; no
L_1488:
	ld (ix+016h),c		;1488   ; el destino
	ret			;148b   ; vuelve
L_148C:
	add a,(ix+020h)		;148c   ; + la velocidad
	jr c,L_1488		;148f   ; se salio
L_1491:
	cp c			;1491   ; se paso?
	jr nc,L_1488		;1492   ; si
L_1494:
	ld (ix+016h),a		;1494   ; la nueva
	ret			;1497   ; vuelve
L_1498:
	ld a,l			;1498   ; otro bloque
	jr c,L_14B2		;1499   ; por debajo?
	sub (ix+020h)		;149b   ; - la velocidad
	jr z,L_14A2		;149e
	jr nc,L_1494		;14a0   ; sin salir del byte
L_14A2:
	sub 001h		;14a2   ; al bloque de abajo...
	ld l,a			;14a4
	dec h			;14a5
	dec h			;14a6   ; ... (H - 2)
	ld (ix+017h),h		;14a7
	ld a,h			;14aa
	cp b			;14ab
	jr nz,L_14C3		;14ac   ; no
	ld a,l			;14ae   ; si: comparar el byte bajo
	jp L_1485		;14af
L_14B2:
	add a,(ix+020h)		;14b2   ; + la velocidad
	jr nc,L_1494		;14b5   ; sin salir del byte
	inc a			;14b7   ; al bloque de arriba...
	ld l,a			;14b8
	inc h			;14b9
	inc h			;14ba   ; ... (H + 2)
	ld (ix+017h),h		;14bb
	ld a,h			;14be   ; el del destino?
	cp b			;14bf
	ld a,l			;14c0
	jr z,L_1491		;14c1   ; si: comparar
L_14C3:
	ld (ix+016h),l		;14c3   ; el byte bajo
	ret			;14c6   ; vuelve
paso_ruido:		; Percusion: el periodo del ruido +1D cambia +1C cada cuadro; con +1C negativo sigue a la frecuencia (bits 2-6)
	ld a,(ix+01ch)		;14c7   ; el paso
	and a			;14ca   ; 0?
	ret z			;14cb   ; vuelve
	jp m,L_14D6		;14cc   ; negativo?
	add a,(ix+01dh)		;14cf   ; + el periodo
	ld (ix+01dh),a		;14d2
	ret			;14d5   ; vuelve
L_14D6:
	ld a,(ix+016h)		;14d6   ; la frecuencia
	rrca			;14d9   ; / 4
	rrca			;14da
	and 01fh		;14db   ; 0-31
	ld (ix+01dh),a		;14dd   ; el periodo
	ret			;14e0   ; vuelve
salidas_a_cero:		; Al empezar cada cuadro (y si un canal manda, bit 5): el PSG con los tonos y sin ruido, sin volumen ni envolvente; con FM las teclas sueltas y la percusion callada
	ld a,0b8h		;14e1   ; R#7: tonos si, ruido no
	ld (00795h),a		;14e3
	sub a			;14e6
	ld (00796h),a		;14e7   ; los volumenes A, B, C...
	ld (00797h),a		;14ea
	ld (00798h),a		;14ed
	ld (00799h),a		;14f0   ; ... y la envolvente
	ld a,(007e8h)		;14f3   ; los chips
	and a			;14f6
	ret p			;14f7   ; sin FM: ya
	and 040h		;14f8   ; con percusion?
	xor 040h		;14fa
	srl a		;14fc   ; 0x20 (el modo percusion) o 0
	ld (007cfh),a		;14fe   ; sin golpes
	ld (007d0h),a		;1501
	sub a			;1504
	ld (007abh),a		;1505   ; los 0x2x de los 9 canales: sueltos
	ld (007ach),a		;1508
	ld (007adh),a		;150b
	ld (007aeh),a		;150e
	ld (007afh),a		;1511
	ld (007b0h),a		;1514
	ld (007b1h),a		;1517
	ld (007b2h),a		;151a
	ld (007b3h),a		;151d
	dec a			;1520   ; 0xFF
	ld (007bah),a		;1521   ; los volumenes de la percusion: al minimo
	ld (007bbh),a		;1524
	ld (007bch),a		;1527
	ret			;152a   ; vuelve
salida:		; La nota del canal a sus registros: el volumen (con el fundido), la segunda voz (+22/23) y prog2:15FD
	exx			;152b
	ld a,d			;152c   ; el estado
	exx			;152d
	ld b,a			;152e   ; en B
	bit 5,a		;152f   ; manda?
	call nz,salidas_a_cero		;1531   ; si: borra lo de los canales de antes
	exx			;1534
	ld a,e			;1535   ; las banderas
	bit 1,c		;1536   ; callado?
	exx			;1538
	ret nz			;1539   ; si: nada
	bit 3,a		;153a   ; con el fundido?
	jr z,L_155D		;153c   ; no
	ld de,(007a1h)		;153e   ; E = el volumen general
	ld a,(007eah)		;1542   ; el de salida
	cp 010h		;1545   ; con la envolvente del PSG?
	jr c,L_1554		;1547   ; no
	ld a,(007a1h)		;1549   ; el general
	cp 00fh		;154c   ; al maximo?
	jp c,L_155D		;154e   ; no: callado
	jp L_1559		;1551   ; si: tal cual
L_1554:
	add a,e			;1554   ; + el general
	sub 00fh		;1555   ; - 15
	jr nc,L_155A		;1557
L_1559:
	sub a			;1559   ; 0
L_155A:
	ld (007eah),a		;155a   ; el de salida
L_155D:
	ld e,(ix+016h)		;155d   ; DE = la frecuencia
	ld d,(ix+017h)		;1560
	ld c,(ix+006h)		;1563   ; C = el canal del chip
	exx			;1566
	bit 0,e		;1567   ; segunda voz?
	exx			;1569
	jp z,a_registros		;156a   ; no: a los registros
	ld a,(ix+013h)		;156d   ; la nota
	and a			;1570   ; silencio?
	ret z			;1571   ; vuelve
	push bc			;1572   ; estado y canal
	ld h,(ix+009h)		;1573   ; el instrumento
	ld a,(007eah)		;1576   ; y el volumen
	ld l,a			;1579
	push hl			;157a   ; guardados
	ld l,(ix+022h)		;157b   ; los 4 bytes de la segunda voz
	ld h,(ix+023h)		;157e
	push hl			;1581
	ld a,(hl)			;1582   ; su volumen
	and a			;1583
	jp p,L_159E		;1584   ; positivo: la primera con el volumen de salida
	exx			;1587
	bit 3,e		;1588   ; con el fundido?
	exx			;158a
	ld a,(ix+001h)		;158b   ; negativo: la primera con el volumen del canal...
	jp z,L_159B		;158e
	ld hl,(007a1h)		;1591   ; ... y el general
	add a,l			;1594
	sub 00fh		;1595   ; - 15
	jp nc,L_159B		;1597
	sub a			;159a   ; 0
L_159B:
	ld (007eah),a		;159b
L_159E:
	push de			;159e
	call a_registros		;159f   ; la primera voz
	pop de			;15a2
	pop hl			;15a3   ; los 4 bytes
	pop bc			;15a4   ; el instrumento y el volumen
	ld a,(hl)			;15a5   ; su volumen
	add a,c			;15a6   ; + el de salida
	and 07fh		;15a7
	sub 00fh		;15a9   ; - 15
	jr nc,L_15AE		;15ab
	sub a			;15ad   ; 0
L_15AE:
	ld (007eah),a		;15ae   ; el de la segunda
	inc hl			;15b1
	ld a,(hl)			;15b2   ; su instrumento
	ld (ix+009h),a		;15b3
	inc hl			;15b6
	ld c,(hl)			;15b7   ; C = el desafinado
	inc hl			;15b8
	and a			;15b9   ; FM?
	ld a,(hl)			;15ba   ; el desplazamiento
	jp nz,L_15DB		;15bb   ; si
	and 0f0h		;15be   ; PSG: bits 4-7, octavas
	jr z,L_15E4		;15c0   ; ninguna
	jp m,L_15D0		;15c2   ; negativas: hacia abajo
L_15C5:
	srl d		;15c5   ; el periodo / 2: una octava arriba
	rr e		;15c7
	sub 010h		;15c9
	jr nz,L_15C5		;15cb
	jp L_15E4		;15cd
L_15D0:
	sla e		;15d0   ; el periodo x 2: una octava abajo
	rl d		;15d2
	add a,010h		;15d4
	jr nz,L_15D0		;15d6
	jp L_15E4		;15d8
L_15DB:
	and 0f0h		;15db   ; FM: bits 4-7...
	rrca			;15dd
	rrca			;15de
	rrca			;15df
	add a,d			;15e0   ; ... al bloque (el byte alto)
	and 00fh		;15e1
	ld d,a			;15e3
L_15E4:
	ld a,b			;15e4   ; el instrumento de la primera
	ld b,000h		;15e5
	bit 7,c		;15e7   ; desafinado negativo?
	jr z,L_15EC		;15e9   ; no
	dec b			;15eb
L_15EC:
	ex de,hl			;15ec   ; + el desafinado
	add hl,bc			;15ed
	ex de,hl			;15ee
	pop bc			;15ef   ; estado y canal
	push af			;15f0
	ld a,(hl)			;15f1   ; bits 0-3: el canal de la segunda
	and 00fh		;15f2
	ld c,a			;15f4
	call a_registros		;15f5   ; la segunda voz
	pop af			;15f8
	ld (ix+009h),a		;15f9   ; el instrumento de la primera otra vez
	ret			;15fc   ; vuelve
a_registros:		; DE (frecuencia) y 0x07EA (volumen) al canal C: con +09 = 0 al PSG (prog2:170B); con FM a 0x07A2/AB/B4 + C, o a la percusion
	ld a,(ix+009h)		;15fd   ; el instrumento FM
	and a			;1600   ; 0: PSG
	jp z,L_170B		;1601
	bit 0,b		;1604   ; con tono?
	jp z,L_1675		;1606   ; no: solo la percusion
	ld hl,007a2h		;1609   ; los registros FM
	ld b,000h		;160c
	add hl,bc			;160e   ; + el canal
	ld c,009h		;160f   ; de 9 en 9
	ld a,d			;1611   ; frecuencia 0?
	or e			;1612
	jr nz,L_161E		;1613   ; no
	add hl,bc			;1615   ; 0x07AB + canal
	ld (hl),000h		;1616   ; suelto
	add hl,bc			;1618   ; 0x07B4 + canal
	ld (hl),01fh		;1619   ; al minimo
	jp L_1675		;161b
L_161E:
	ld (hl),e			;161e   ; el byte bajo: 0x07A2 + canal
	add hl,bc			;161f
	ld a,(ix+00ah)		;1620   ; sostenido?
	and 020h		;1623
	or d			;1625   ; + bloque
	or 080h		;1626   ; + 0x80: en uso
	exx			;1628
	bit 2,e		;1629   ; la nota suena?
	exx			;162b
	jr z,L_1630		;162c   ; no
	set 4,a		;162e   ; tecla
L_1630:
	ld (hl),a			;1630   ; 0x07AB + canal
	ld a,(0078dh)		;1631   ; el estado del motor
	bit 7,a		;1634   ; nota nueva...
	jr z,L_163E		;1636
	bit 6,a		;1638   ; ... con golpe?
	jr z,L_163E		;163a
	set 6,(hl)		;163c   ; si: soltar y golpear (bit 6)
L_163E:
	add hl,bc			;163e   ; 0x07B4 + canal
	ld a,(007e8h)		;163f   ; los chips
	bit 5,a		;1642   ; MSX-AUDIO?
	jp z,L_1652		;1644   ; no
	push hl			;1647
	add hl,bc			;1648   ; 0x07BD + canal...
	ld a,(ix+009h)		;1649   ; ... el instrumento
	ld (hl),a			;164c
	pop hl			;164d
	ld c,b			;164e   ; C = 0
	jp L_166E		;164f
L_1652:
	ld a,(ix+009h)		;1652   ; MSX-MUSIC: el instrumento
	ld b,a			;1655
	cp 010h		;1656   ; de los 15 de la ROM?
	jr c,L_165B		;1658   ; si
	sub a			;165a   ; no: el 0, el propio
L_165B:
	rlca			;165b   ; a los bits 4-7
	rlca			;165c
	rlca			;165d
	rlca			;165e
	ld c,a			;165f
	jr nz,L_166E		;1660   ; de la ROM: listo
	ld a,(007e6h)		;1662   ; el propio de ahora
	cp b			;1665   ; el mismo?
	jr z,L_166E		;1666   ; si
	ld a,b			;1668   ; no: cambiarlo...
	set 7,a		;1669
	ld (007e6h),a		;166b   ; ... en el cuadro (prog2:0D62)
L_166E:
	ld a,(007eah)		;166e   ; el volumen
	xor 00fh		;1671   ; al reves (0 el mas alto)
	or c			;1673   ; + el instrumento
	ld (hl),a			;1674   ; 0x07B4 + canal
L_1675:
	exx			;1675
	bit 1,d		;1676   ; percusion?
	exx			;1678
	ret z			;1679   ; no: ya
	ld a,(ix+00ah)		;167a   ; +0A
	and 007h		;167d   ; el golpe
	cp 005h		;167f   ; 5-7: el ruido del PSG
	ld b,000h		;1681
	jr c,L_1698		;1683   ; 0-4: de la percusion FM
	sub 005h		;1685   ; el canal del PSG
	ld c,a			;1687
	ld a,e			;1688   ; frecuencia 0?
	or d			;1689
	jr nz,L_1692		;168a   ; no
	ld (007eah),a		;168c   ; callado
	jp L_178E		;168f
L_1692:
	ld de,00000h		;1692   ; sin tono
	jp L_1799		;1695   ; con ruido
L_1698:
	ld c,a			;1698   ; el golpe
	ld hl,01706h		;1699   ; su bit (prog2:1706)
	add hl,bc			;169c
	ld a,e			;169d   ; frecuencia 0?
	or d			;169e
	jr nz,L_16B8		;169f   ; no
	call L_16A9		;16a1   ; sin el
	ld e,00fh		;16a4   ; volumen al minimo
	jp L_16DF		;16a6
L_16A9:
	ld a,(hl)			;16a9   ; el bit...
	xor 0ffh		;16aa   ; ... al reves
	ld b,a			;16ac
	ld a,(007cfh)		;16ad   ; sin el...
	and b			;16b0
	ld (007cfh),a		;16b1   ; ... en los dos
	ld (007d0h),a		;16b4
	ret			;16b7   ; vuelve
L_16B8:
	exx			;16b8
	bit 2,e		;16b9   ; la nota suena?
	exx			;16bb
	jr nz,L_16C4		;16bc   ; si
	call L_16A9		;16be   ; no: sin el
	jp L_16D9		;16c1
L_16C4:
	ld a,(007cfh)		;16c4   ; con el golpe
	or (hl)			;16c7
	ld (007cfh),a		;16c8
	ld a,(0078dh)		;16cb   ; nota nueva?
	bit 7,a		;16ce
	jr nz,L_16D9		;16d0   ; si: solo en 0x07CF (suelta y golpea)
	ld a,(007d0h)		;16d2   ; no: tambien sin soltar
	or (hl)			;16d5
	ld (007d0h),a		;16d6
L_16D9:
	ld a,(007eah)		;16d9   ; el volumen
	xor 00fh		;16dc   ; al reves
	ld e,a			;16de
L_16DF:
	ld hl,007bah		;16df   ; los volumenes de la percusion
	ld a,c			;16e2   ; el golpe
	cp 003h		;16e3   ; platillo o tom?
	jr c,L_16E8		;16e5   ; no
	inc hl			;16e7   ; 0x07BC
L_16E8:
	cp 001h		;16e8   ; caja o charles?
	jr c,L_16EE		;16ea   ; no: bombo
	inc hl			;16ec   ; 0x07BB
	inc a			;16ed
L_16EE:
	and 001h		;16ee   ; par: los 4 bits bajos
	jr nz,L_16F8		;16f0
	ld a,(hl)			;16f2
	and 0f0h		;16f3
	or e			;16f5   ; + el volumen
	ld (hl),a			;16f6
	ret			;16f7   ; vuelve
L_16F8:
	ld a,(hl)			;16f8   ; impar: los altos
	and 00fh		;16f9
	rlc e		;16fb   ; x 16
	rlc e		;16fd
	rlc e		;16ff
	rlc e		;1701
	or e			;1703   ; + el volumen
	ld (hl),a			;1704
	ret			;1705   ; vuelve

; ----------------------------------------------------------------------
; DATOS golpes_ritmo: El bit de cada golpe en el registro de la percusion:
;   0x10 bombo, 0x08 caja, 0x01 charles, 0x02 platillo, 0x04 tom
;   0x1706..0x170b  (5 bytes)
DATA_golpes_ritmo:
	defb 010h,008h,001h,002h,004h	; 1706

; ======================================================================
; CODIGO 0x170b..0x17d4  (201 bytes)
; ======================================================================


L_170B:
	ld a,e			;170b   ; frecuencia 0?
	or d			;170c
	jr nz,L_171A		;170d   ; no
	exx			;170f
	bit 2,d		;1710   ; respeta lo de otro?
	exx			;1712
	ret nz			;1713   ; si: nada
	ld (007eah),a		;1714   ; callado
	jp L_1725		;1717
L_171A:
	ld a,(007eah)		;171a   ; el volumen
	and a			;171d
	jr nz,L_1725		;171e   ; con volumen
	exx			;1720
	bit 2,d		;1721   ; sin volumen: respeta lo de otro?
	exx			;1723
	ret nz			;1724   ; si: nada
L_1725:
	bit 4,a		;1725   ; con la envolvente del PSG?
	jp z,L_1781		;1727   ; no
	bit 2,(ix+00bh)		;172a   ; la nota suena?
	jr z,L_1767		;172e   ; no: callado
	ld a,(0079ch)		;1730   ; la forma que suena
	xor (ix+002h)		;1733   ; la suya?
	and 07fh		;1736
	jr nz,L_1755		;1738   ; no
	ld a,(0079dh)		;173a   ; de que sonido es
	cp (ix+014h)		;173d   ; de este?
	ld a,(ix+002h)		;1740   ; la suya
	jr nz,L_1758		;1743   ; no
	bit 7,a		;1745   ; bit 7: la toma siempre
	jp nz,L_176C		;1747
	ld hl,0078dh		;174a   ; nota nueva?
	bit 7,(hl)		;174d
	jp nz,L_176C		;174f   ; si: la toma
	jp L_1781		;1752   ; no: la deja
L_1755:
	ld a,(ix+002h)		;1755   ; la suya
L_1758:
	bit 7,a		;1758   ; bit 7: la toma siempre
	res 7,a		;175a
	jp nz,L_176C		;175c
	ld hl,0078dh		;175f   ; nota nueva?
	bit 7,(hl)		;1762
	jp nz,L_176C		;1764   ; si: la toma
L_1767:
	set 1,(ix+00ch)		;1767   ; no: el canal se calla (la envolvente es de otro)
	ret			;176b   ; vuelve
L_176C:
	ld (00799h),a		;176c   ; la forma
	ld a,(ix+024h)		;176f   ; el periodo
	ld (0079ah),a		;1772
	ld a,(ix+025h)		;1775
	ld (0079bh),a		;1778
	ld a,(ix+014h)		;177b   ; de que sonido
	ld (0079dh),a		;177e
L_1781:
	bit 0,b		;1781   ; con tono?
	jr nz,L_1788		;1783   ; si
	ld de,00000h		;1785   ; no: periodo 0
L_1788:
	bit 1,b		;1788   ; con ruido?
	ld b,000h		;178a
	jr nz,L_1799		;178c   ; si
L_178E:
	ld hl,017d7h		;178e   ; sin ruido: su bit de R#7 a 1
	add hl,bc			;1791   ; + el canal
	ld a,(00795h)		;1792   ; R#7
	or (hl)			;1795
	jp L_17A7		;1796
L_1799:
	ld a,(ix+01dh)		;1799   ; el periodo del ruido
	ld (00794h),a		;179c   ; R#6
	ld hl,017d4h		;179f   ; con ruido: su bit de R#7 a 0
	add hl,bc			;17a2   ; + el canal
	ld a,(00795h)		;17a3   ; R#7
	and (hl)			;17a6
L_17A7:
	push af			;17a7   ; R#7, aparte
	ld hl,00796h		;17a8   ; el volumen del canal (R#8-10)
	add hl,bc			;17ab
	ld a,(hl)			;17ac   ; ya lo puso otro?
	and a			;17ad
	ld a,(007eah)		;17ae   ; el volumen
	jr z,L_17C5		;17b1   ; no
	exx			;17b3
	bit 3,d		;17b4   ; respeta...
	exx			;17b6
	jr z,L_17C5		;17b7   ; no
	exx			;17b9
	bit 2,d		;17ba   ; ... del todo?
	exx			;17bc
	jr z,L_17C5		;17bd   ; no
	ld (hl),a			;17bf   ; si: solo el volumen
	pop af			;17c0
	ld (00795h),a		;17c1   ; y R#7
	ret			;17c4   ; vuelve
L_17C5:
	ld (hl),a			;17c5   ; el volumen
	ld hl,0078eh		;17c6   ; los registros del tono
	sla c		;17c9   ; canal x 2
	add hl,bc			;17cb
	ld (hl),e			;17cc   ; el periodo
	inc hl			;17cd
	ld (hl),d			;17ce
	pop af			;17cf
	ld (00795h),a		;17d0   ; R#7
	ret			;17d3   ; vuelve

; ----------------------------------------------------------------------
; DATOS ruido_si: R#7 and esto: el ruido del canal A, B o C encendido
;   0x17d4..0x17d7  (3 bytes)
DATA_ruido_si:
	defb 0f7h,0efh,0dfh	; 17d4

; ----------------------------------------------------------------------
; DATOS ruido_no: R#7 or esto: el ruido apagado
;   0x17d7..0x17da  (3 bytes)
DATA_ruido_no:
	defb 008h,010h,020h	; 17d7

; ----------------------------------------------------------------------
; DATOS operandos_musica: Los 10 sitios del motor que pone cada musica
;   (prog2:1802 con A = 3): sonidos (19DB), envolventes (1363), vibratos
;   (13CD), duraciones (12B6), instrumentos PSG (1247) y FM (1241), las
;   ordenes 0xAB y 0xAC (0FA7/0FA9), instrumentos del chip FM (0B5A) y su
;   puesta en marcha (184D)
;   0x17da..0x17ee  (20 bytes)
DATA_operandos_musica:
	defb 0dbh,019h,063h,013h,0cdh,013h,0b6h,012h,047h,012h,041h,012h,0a7h,00fh,0a9h,00fh	; 17da  ..c.....G.A.....
	defb 05ah,00bh,04dh,018h	; 17ea

; ----------------------------------------------------------------------
; DATOS operandos_fabrica: Lo que ponen si la musica trae 0 (o con A = 1): las
;   tablas del propio motor (0xAB y 0xAC a prog2:1D8F, datos: no se usan)
;   0x17ee..0x1802  (20 bytes)
DATA_operandos_fabrica:
	defb 09fh,01dh,0ddh,01dh,09fh,01dh,08eh,01dh,03fh,01dh,067h,01dh,08fh,01dh,08fh,01dh	; 17ee  ........?.g.....
	defb 0a7h,01ch,07fh,01ch	; 17fe

; ======================================================================
; CODIGO 0x1802..0x19e8  (486 bytes)
; ======================================================================


pon_musica:		; prog:012A. A bit 0 = 0: A son los chips (0 PSG, 0x80 MSX-MUSIC, 0xA0 MSX-AUDIO; bit 6 sin percusion) y los pone en marcha; A = 1: las tablas de fabrica; A = 3: las de la musica que empieza en HL (10 palabras)
	bit 0,a		;1802   ; bit 0: tablas?
	jr z,L_183C		;1804   ; no: los chips
	bit 1,a		;1806   ; bit 1: las de HL?
	jr nz,L_180D		;1808   ; si
	ld hl,017eeh		;180a   ; no: las de fabrica
L_180D:
	ld de,017eeh		;180d   ; las de fabrica, por si la musica trae 0
	exx			;1810
	ld bc,00000h		;1811   ; C = 0
L_1814:
	ld hl,017dah		;1814   ; la lista de sitios
	add hl,bc			;1817   ; + C
	ld e,(hl)			;1818   ; el sitio
	inc hl			;1819
	ld d,(hl)			;181a
	ex de,hl			;181b
	exx			;181c
	ld c,(hl)			;181d   ; la palabra de la musica
	inc hl			;181e
	ld b,(hl)			;181f
	inc hl			;1820
	ld a,b			;1821   ; 0?
	or c			;1822
	ld a,(de)			;1823   ; la de fabrica
	inc de			;1824
	jr nz,L_182A		;1825   ; no: la de la musica
	ld c,a			;1827   ; si: la de fabrica
	ld a,(de)			;1828
	ld b,a			;1829
L_182A:
	inc de			;182a
	push bc			;182b
	exx			;182c
	pop de			;182d   ; DE = la palabra
	ld (hl),e			;182e   ; al sitio
	inc hl			;182f
	ld (hl),d			;1830
	ld a,c			;1831   ; el siguiente
	add a,002h		;1832
	ld c,a			;1834
	cp 014h		;1835   ; los 10
	jr nz,L_1814		;1837
	ld a,(007e8h)		;1839   ; los chips de antes
L_183C:
	ld (007e8h),a		;183c   ; los chips
	and a			;183f
	jp z,L_18FD		;1840   ; ninguno FM: a callar
	ld b,009h		;1843   ; 9 pares
	bit 6,a		;1845   ; con percusion?
	call z,pon_percusion		;1847   ; si: sus registros
	jr L_18AE		;184a   ; los canales FM a cero
pon_percusion:		; Las frecuencias de los canales de la percusion (6 pares de prog2:1C7F para el OPLL, de prog2:1C8B para el Y8950) y, en el Y8950, los 6 operadores (prog2:1C97)
	ld hl,01c7fh		;184c   ; la tabla
	ld bc,0067ch		;184f   ; 6 pares, al OPLL (0x7C)
	bit 5,a		;1852   ; MSX-AUDIO?
	jr z,L_185C		;1854   ; no
	ld de,0000ch		;1856   ; la suya: 12 bytes despues
	add hl,de			;1859
	ld c,0c0h		;185a   ; al Y8950 (0xC0)
L_185C:
	ld a,(hl)			;185c   ; el registro
	inc hl			;185d
	out (c),a		;185e
	inc c			;1860
	ld a,(hl)			;1861   ; el valor
	out (c),a		;1862
	inc hl			;1864
	dec c			;1865
	call espera_fm		;1866
	djnz L_185C		;1869   ; los 6
	ld a,c			;186b   ; OPLL?
	cp 07ch		;186c
	jr z,L_1896		;186e   ; si: los volumenes
L_1870:
	ld c,030h		;1870   ; 0x30: multiplicador...
L_1872:
	ld a,b			;1872   ; ... + operador
	or c			;1873
	out (0c0h),a		;1874
	ld a,(hl)			;1876
	out (0c1h),a		;1877
	inc hl			;1879
	and 000h		;187a   ; (espera)
	and 000h		;187c
	ld a,c			;187e   ; 0x30, 0x50, 0x70, 0x90
	add a,020h		;187f
	ld c,a			;1881
	cp 0b0h		;1882   ; los cuatro?
	jr nz,L_1872		;1884
	inc b			;1886   ; el operador siguiente
	ld a,b			;1887
	cp 006h		;1888   ; los 6 (0x10-0x15)
	jr nz,L_1870		;188a
	ld hl,0ffffh		;188c   ; 0xFF
	ld (007e3h),hl		;188f   ; las copias de los volumenes de la percusion
	ld (007e4h),hl		;1892
	ret			;1895   ; vuelve
L_1896:
	ld bc,00336h		;1896   ; los 3 volumenes de la percusion del OPLL (0x36-0x38)
	ld hl,007e3h		;1899   ; su copia
L_189C:
	ld a,c			;189c
	out (07ch),a		;189d
	ld a,0ffh		;189f   ; al minimo
	out (07dh),a		;18a1
	ld (hl),a			;18a3
	inc c			;18a4   ; el siguiente
	inc hl			;18a5
	call espera_fm		;18a6
	djnz L_189C		;18a9   ; los 3
	ld b,006h		;18ab   ; B = 6
	ret			;18ad   ; vuelve
L_18AE:
	call frecuencias_a_cero		;18ae   ; las frecuencias a 0
	jr L_18E2		;18b1   ; y el resto
frecuencias_a_cero:		; Los registros de frecuencia de los B canales a 0 (0xA0 del Y8950 o 0x10 del OPLL), y sus copias
	ld a,(007e8h)		;18b3   ; los chips
	bit 5,a		;18b6
	ld c,0a0h		;18b8   ; 0xA0
	jr nz,L_18BE		;18ba   ; MSX-AUDIO
	ld c,010h		;18bc   ; 0x10
L_18BE:
	ld de,007d1h		;18be   ; las copias
	ld hl,007dah		;18c1
L_18C4:
	ld a,c			;18c4   ; el registro
	cp 019h		;18c5   ; del Y8950 (desde 0xA0)?
	jp c,L_18D1		;18c7   ; no
	out (0c0h),a		;18ca
	sub a			;18cc   ; 0
	out (0c1h),a		;18cd
	jr L_18D6		;18cf
L_18D1:
	out (07ch),a		;18d1
	sub a			;18d3   ; 0
	out (07dh),a		;18d4
L_18D6:
	ld (de),a			;18d6   ; la copia del byte bajo
	ld (hl),0ffh		;18d7   ; y la del alto: 0xFF, distinta
	inc de			;18d9
	inc hl			;18da
	inc c			;18db   ; el siguiente
	call L_0E83		;18dc   ; (espera)
	djnz L_18C4		;18df   ; todos
	ret			;18e1   ; vuelve
L_18E2:
	ld a,(007e8h)		;18e2   ; los chips
	bit 5,a		;18e5   ; MSX-AUDIO?
	jr z,L_18FD		;18e7   ; no
	ld hl,007bdh		;18e9   ; los instrumentos de cada canal...
	ld de,007beh		;18ec
	ld bc,00011h		;18ef   ; 18 bytes
	ld (hl),0ffh		;18f2   ; ... a 0xFF: distintos, se escribiran
	ldir		;18f4
	ld a,001h		;18f6   ; el registro 1 del Y8950
	out (0c0h),a		;18f8
	sub a			;18fa   ; 0
	out (0c1h),a		;18fb
L_18FD:
	sub a			;18fd
	ld (007e6h),a		;18fe   ; sin instrumento propio
	sub a			;1901
	ld (0078dh),a		;1902   ; el estado del motor
	ld (0079ch),a		;1905   ; sin envolvente del PSG
	dec a			;1908   ; 0xFF
	ld (00797h),a		;1909   ; en 0x0797
calla:		; prog:0124: para los 14 canales, quita el fundido y lo vuelca a los chips
	push ix		;190c
	ld ix,007ebh		;190e   ; el primer canal
	ld de,00028h		;1912   ; 0x28
	ld b,00eh		;1915   ; los 14
	sub a			;1917   ; 0
L_1918:
	ld (ix+000h),a		;1918   ; parado
	add ix,de		;191b
	djnz L_1918		;191d
	pop ix		;191f
	ld a,(0078dh)		;1921   ; el estado
	res 5,a		;1924   ; sin fundido
	ld (0078dh),a		;1926
	ld a,00fh		;1929   ; el volumen general al maximo
	ld (007a1h),a		;192b
	sub a			;192e
	ld (0078bh),a		;192f   ; ninguno por parar
	ld (0078ch),a		;1932
	di			;1935   ; sin interrupciones
	call salidas_a_cero		;1936   ; las salidas a cero
	push ix		;1939
	push iy		;193b
	call vuelca_fm		;193d   ; a los chips
	pop iy		;1940
	pop ix		;1942
	ld a,(007e8h)		;1944   ; los chips
	ret			;1947   ; vuelve
suena:		; prog:012D: arranca el sonido A (prog2:19D5) sin interrupciones
	push bc			;1948
	push de			;1949
	push hl			;194a
	push ix		;194b
	di			;194d   ; sin interrupciones
	call arranca		;194e   ; arranca
	ei			;1951   ; con interrupciones
	pop ix		;1952
	pop hl			;1954
	pop de			;1955
	pop bc			;1956
	ret			;1957   ; vuelve
fundido:		; prog:0127: fundido de los B primeros canales a la velocidad A; C = el volumen de destino (bit 7 hacia abajo, desde 15; si no, desde 0)
	di			;1958   ; sin interrupciones
	push de			;1959
	push hl			;195a
	push ix		;195b
	ld (0079eh),a		;195d   ; la velocidad
	sub a			;1960
	ld (0079fh),a		;1961   ; el acumulador a 0
	ld ix,007ebh		;1964   ; el primer canal
L_1968:
	ld e,a			;1968
	ld a,(ix+000h)		;1969   ; suena?
	and a			;196c
	ld a,e			;196d
	jr z,L_1977		;196e   ; no
	or (ix+00bh)		;1970   ; junta sus banderas de antes
	set 3,(ix+00bh)		;1973   ; con el fundido
L_1977:
	ld de,00028h		;1977   ; 0x28
	add ix,de		;197a   ; el siguiente
	djnz L_1968		;197c   ; los B
	pop ix		;197e
	push af			;1980   ; las banderas juntadas
	ld hl,0078dh		;1981   ; el estado
	bit 7,c		;1984   ; bit 7: hacia abajo?
	res 7,c		;1986
	jr nz,L_1994		;1988   ; si
	res 4,(hl)		;198a   ; hacia arriba
	ld a,c			;198c
	ld (007a0h),a		;198d   ; el destino
	ld c,000h		;1990   ; desde 0
	jr L_199C		;1992
L_1994:
	set 4,(hl)		;1994   ; hacia abajo
	ld a,c			;1996
	ld (007a0h),a		;1997   ; el destino
	ld c,00fh		;199a   ; desde 15
L_199C:
	pop af			;199c
	bit 5,(hl)		;199d   ; ya habia fundido?
	set 5,(hl)		;199f   ; fundido
	jr z,L_19A7		;19a1   ; no: desde el principio
	bit 3,a		;19a3   ; alguno ya estaba en el?
	jr nz,L_19AB		;19a5   ; si: sigue desde donde iba
L_19A7:
	ld a,c			;19a7   ; el volumen general
	ld (007a1h),a		;19a8
L_19AB:
	pop hl			;19ab
	pop de			;19ac
	ei			;19ad   ; con interrupciones
	ret			;19ae   ; vuelve
pausa:		; prog:0130: A = 0 pausa (solo el canal de efectos), 1 sigue (los canales vuelven con su nota siguiente), 2 borra el aviso; otro: A = el aviso (0x0789) y lo borra
	and a			;19af   ; 0?
	jr nz,L_19BC		;19b0   ; no
	ld a,003h		;19b2   ; pausa: callar todo y solo efectos
L_19B4:
	ld (0078dh),a		;19b4
	ret			;19b7   ; vuelve
L_19B8:
	ld a,001h		;19b8   ; callar todo una vez
	jr L_19B4		;19ba
L_19BC:
	cp 001h		;19bc   ; 1?
	jr z,L_19B8		;19be   ; si: sigue
	cp 002h		;19c0   ; 2?
	jr nz,L_19C9		;19c2   ; no
	sub a			;19c4   ; si: el aviso a 0
	ld (00789h),a		;19c5
	ret			;19c8   ; vuelve
L_19C9:
	di			;19c9   ; sin interrupciones
	ld a,(00789h)		;19ca   ; el aviso
	push af			;19cd
	sub a			;19ce   ; borrado
	ld (00789h),a		;19cf
	pop af			;19d2   ; A = el aviso
	ei			;19d3   ; con interrupciones
	ret			;19d4   ; vuelve
arranca:		; El sonido A de la tabla (prog2:1D9F, o la que ponga la musica): 0 = es codigo, se salta a el; si no, prog2:1A15
	ld c,a			;19d5   ; C = el numero
	add a,a			;19d6   ; x 2
	ld e,a			;19d7
	ld d,000h		;19d8
	ld hl,01d9fh		;19da   ; la tabla de sonidos (la pone la musica)
	add hl,de			;19dd
	ld e,(hl)			;19de   ; el sonido
	inc hl			;19df
	ld d,(hl)			;19e0
	ex de,hl			;19e1
	ld a,(hl)			;19e2   ; el primer byte
	inc hl			;19e3
	and a			;19e4   ; 0?
	jr nz,$+48		;19e5   ; no: sus canales (prog2:1A15)
	jp (hl)			;19e7   ; si: el sonido es codigo

; ----------------------------------------------------------------------
; DATOS sin_uso_arranca: Codigo que nadie ejecuta detras del jr de 0x19E5:
;   otra forma de arrancar (con +11 = 0xFF, el mismo sonido y sonando, pone el
;   estado a 1); la de ahora esta en prog2:1A15
;   0x19e8..0x1a15  (45 bytes)
DATA_sin_uso_arranca:
	defb 0e1h,07eh,087h,05fh,016h,000h,023h,0e5h,021h,0b3h,01ah,019h,05eh,023h,056h,0d5h	; 19e8  .~._..#.!...^#V.
	defb 0ddh,0e1h,0ddh,07eh,011h,0feh,0ffh,020h,010h,0ddh,07eh,014h,0b9h,020h,00ah,0ddh	; 19f8  ...~... ..~.. ..
	defb 07eh,000h,0a7h,028h,004h,0ddh,036h,000h,001h,0e1h,07eh,023h,0a7h	; 1a08  ~..(..6...~#.

; ======================================================================
; CODIGO 0x1a15..0x1ab3  (158 bytes)
; ======================================================================


arranca_canales:		; A = cuantos canales (bit 7: con version FM aparte); por cada uno, su numero, y 9 bytes de cabecera (11 con FM) copiados al canal: lo pone a sonar
	ld b,a			;1a15   ; B = cuantos
	jp p,L_1A31		;1a16   ; sin version FM
	ld a,(007e8h)		;1a19   ; los chips
	and a			;1a1c
	jp p,L_1A24		;1a1d   ; sin FM: la otra version
	inc hl			;1a20   ; con FM: aqui mismo...
	jp L_1A29		;1a21   ; ... (se salta el puntero)
L_1A24:
	ld a,(hl)			;1a24   ; el puntero de la version PSG
	inc hl			;1a25
	ld h,(hl)			;1a26
	ld l,a			;1a27
	ld b,(hl)			;1a28   ; B = sus canales
L_1A29:
	inc hl			;1a29
	ld a,b			;1a2a   ; cuantos
	and 07fh		;1a2b
	jp nz,L_1A31		;1a2d   ; alguno
	jp (hl)			;1a30   ; ninguno: es codigo
L_1A31:
	ld a,(hl)			;1a31   ; el numero de canal
	inc hl			;1a32
	push hl			;1a33
	add a,a			;1a34   ; x 2
	ld e,a			;1a35
	ld d,000h		;1a36
	ld hl,01ab3h		;1a38   ; la tabla de canales
	add hl,de			;1a3b
	ld e,(hl)			;1a3c   ; DE = el canal
	inc hl			;1a3d
	ld d,(hl)			;1a3e
	pop hl			;1a3f
	ld a,(hl)			;1a40   ; su estado
	and a			;1a41   ; 0?
	jr z,L_1AA9		;1a42   ; si: parar el canal
	ld a,(de)			;1a44   ; el del canal
	bit 6,a		;1a45   ; bit 6: no se puede quitar
	ret nz			;1a47   ; vuelve
	push de			;1a48
	pop ix		;1a49   ; IX = el canal
	ld (ix+00ch),000h		;1a4b   ; sus banderas a 0
	and a			;1a4f   ; parado?
	jr z,L_1A5F		;1a50   ; si
	ld a,c			;1a52   ; el numero del sonido
	cp (ix+014h)		;1a53   ; el mismo que suena?
	jr nz,L_1A5F		;1a56   ; no
	set 2,(ix+00ch)		;1a58   ; si: otra vez
	jp L_1A62		;1a5c
L_1A5F:
	ld (ix+014h),c		;1a5f   ; el numero
L_1A62:
	ld a,(007e8h)		;1a62   ; los chips
	and a			;1a65
	jp m,L_1A76		;1a66   ; FM
L_1A69:
	ld (ix+009h),000h		;1a69   ; sin instrumento FM
	ld (ix+00ah),000h		;1a6d
	ld c,009h		;1a71   ; 9 bytes
	jp L_1A7C		;1a73
L_1A76:
	bit 7,b		;1a76   ; version FM?
	jr z,L_1A69		;1a78   ; no
	ld c,00bh		;1a7a   ; 11 bytes
L_1A7C:
	ld a,b			;1a7c
	ld b,000h		;1a7d
	ldir		;1a7f   ; la cabecera al canal
	ld b,a			;1a81
	ld c,(ix+014h)		;1a82   ; el numero
	ld a,(ix+005h)		;1a85   ; el tempo
	cpl			;1a88
	inc a			;1a89   ; negado: el primer cuadro ya avanza
	ld (ix+00fh),a		;1a8a
	sub a			;1a8d   ; 0
	ld (ix+00bh),a		;1a8e   ; sin banderas
	ld (ix+00dh),a		;1a91   ; ni cuadros
	ld (ix+015h),a		;1a94   ; ni staccato
	ld (ix+021h),a		;1a97   ; ni afinacion
	ld (ix+013h),a		;1a9a   ; ni nota
	ld (ix+01ch),a		;1a9d   ; ni portamento
	ld (ix+01dh),a		;1aa0
	inc a			;1aa3   ; duracion 1: lee ya
	ld (ix+00eh),a		;1aa4
	jr L_1AAB		;1aa7
L_1AA9:
	ld (de),a			;1aa9   ; parado
	inc hl			;1aaa
L_1AAB:
	dec b			;1aab   ; uno menos
	ld a,b			;1aac
	and 07fh		;1aad
	jp nz,L_1A31		;1aaf   ; quedan
	ret			;1ab2   ; vuelve

; ----------------------------------------------------------------------
; DATOS canales: Los 14 canales: 0x07EB + n x 0x28 (el ultimo, 0x09F3, el de
;   efectos)
;   0x1ab3..0x1acf  (28 bytes)
DATA_canales:
	defb 0ebh,007h,013h,008h,03bh,008h,063h,008h,08bh,008h,0b3h,008h,0dbh,008h,003h,009h	; 1ab3  ......c.........
	defb 02bh,009h,053h,009h,07bh,009h,0a3h,009h,0cbh,009h,0f3h,009h	; 1ac3  +.S.{.......

; ----------------------------------------------------------------------
; DATOS frecuencias_fm: Las notas 1-0x60 del FM: el byte bajo de la frecuencia
;   y el alto con el bloque (bloque x 2 + bit 8). La 0x60 es a la vez la 0 de
;   prog2:1B8D
;   0x1acf..0x1b8f  (192 bytes)
DATA_frecuencias_fm:
	defb 001h,001h,010h,001h,020h,001h,031h,001h,043h,001h,057h,001h,06bh,001h,081h,001h	; 1acf  .... .1.C.W.k...
	defb 098h,001h,0b0h,001h,0cah,001h,0e5h,001h,001h,003h,010h,003h,020h,003h,031h,003h	; 1adf  ............ .1.
	defb 043h,003h,057h,003h,06bh,003h,081h,003h,098h,003h,0b0h,003h,0cah,003h,0e5h,003h	; 1aef  C.W.k...........
	defb 001h,005h,010h,005h,020h,005h,031h,005h,043h,005h,057h,005h,06bh,005h,081h,005h	; 1aff  .... .1.C.W.k...
	defb 098h,005h,0b0h,005h,0cah,005h,0e5h,005h,001h,007h,010h,007h,020h,007h,031h,007h	; 1b0f  ............ .1.
	defb 043h,007h,057h,007h,06bh,007h,081h,007h,098h,007h,0b0h,007h,0cah,007h,0e5h,007h	; 1b1f  C.W.k...........
	defb 001h,009h,010h,009h,020h,009h,031h,009h,043h,009h,057h,009h,06bh,009h,081h,009h	; 1b2f  .... .1.C.W.k...
	defb 098h,009h,0b0h,009h,0cah,009h,0e5h,009h,001h,00bh,010h,00bh,020h,00bh,031h,00bh	; 1b3f  ............ .1.
	defb 043h,00bh,057h,00bh,06bh,00bh,081h,00bh,098h,00bh,0b0h,00bh,0cah,00bh,0e5h,00bh	; 1b4f  C.W.k...........
	defb 001h,00dh,010h,00dh,020h,00dh,031h,00dh,043h,00dh,057h,00dh,06bh,00dh,081h,00dh	; 1b5f  .... .1.C.W.k...
	defb 098h,00dh,0b0h,00dh,0cah,00dh,0e5h,00dh,001h,00fh,010h,00fh,020h,00fh,031h,00fh	; 1b6f  ............ .1.
	defb 043h,00fh,057h,00fh,06bh,00fh,081h,00fh,098h,00fh,0b0h,00fh,0cah,00fh,0e5h,00fh	; 1b7f  C.W.k...........

; ----------------------------------------------------------------------
; DATOS periodos_psg: Las notas 1-0x78 del PSG: el periodo de tono (R#0-5), de
;   0x0FFC a 0x0004
;   0x1b8f..0x1c7f  (240 bytes)
DATA_periodos_psg:
	defb 0fch,00fh,01ch,00fh,040h,00eh,074h,00dh,0b4h,00ch,0fch,00bh,050h,00bh,0ach,00ah	; 1b8f  ....@.t.....P...
	defb 014h,00ah,084h,009h,0fch,008h,078h,008h,0feh,007h,08eh,007h,020h,007h,0bah,006h	; 1b9f  ......x..... ...
	defb 05ah,006h,0feh,005h,0a8h,005h,056h,005h,00ah,005h,0c2h,004h,07eh,004h,03ch,004h	; 1baf  Z.....V.....~.<.
	defb 0ffh,003h,0c7h,003h,090h,003h,05dh,003h,02dh,003h,0ffh,002h,0d4h,002h,0abh,002h	; 1bbf  ......].-.......
	defb 085h,002h,061h,002h,03fh,002h,01eh,002h,0ffh,001h,0e3h,001h,0c8h,001h,0aeh,001h	; 1bcf  ..a.?...........
	defb 096h,001h,07fh,001h,06ah,001h,055h,001h,042h,001h,030h,001h,01fh,001h,00fh,001h	; 1bdf  ....j.U.B.0.....
	defb 0ffh,000h,0f1h,000h,0e4h,000h,0d7h,000h,0cbh,000h,0bfh,000h,0b5h,000h,0aah,000h	; 1bef  ................
	defb 0a1h,000h,098h,000h,08fh,000h,087h,000h,07fh,000h,078h,000h,072h,000h,06bh,000h	; 1bff  ..........x.r.k.
	defb 065h,000h,05fh,000h,05ah,000h,055h,000h,050h,000h,04ch,000h,047h,000h,043h,000h	; 1c0f  e._.Z.U.P.L.G.C.
	defb 03fh,000h,03ch,000h,039h,000h,035h,000h,032h,000h,02fh,000h,02dh,000h,02ah,000h	; 1c1f  ?.<.9.5.2./.-.*.
	defb 028h,000h,026h,000h,023h,000h,021h,000h,01fh,000h,01eh,000h,01ch,000h,01ah,000h	; 1c2f  (.&.#.!.........
	defb 019h,000h,017h,000h,016h,000h,015h,000h,014h,000h,013h,000h,011h,000h,010h,000h	; 1c3f  ................
	defb 00fh,000h,00fh,000h,00eh,000h,00dh,000h,00ch,000h,00bh,000h,00bh,000h,00ah,000h	; 1c4f  ................
	defb 00ah,000h,009h,000h,008h,000h,008h,000h,007h,000h,007h,000h,007h,000h,006h,000h	; 1c5f  ................
	defb 006h,000h,005h,000h,005h,000h,005h,000h,005h,000h,004h,000h,004h,000h,004h,000h	; 1c6f  ................

; ----------------------------------------------------------------------
; DATOS ritmo_opll: Las frecuencias de los canales de la percusion del OPLL: 6
;   pares registro, valor (0x16-0x18, 0x26-0x28)
;   0x1c7f..0x1c8b  (12 bytes)
DATA_ritmo_opll:
	defb 016h,020h,017h,050h,018h,0c0h,026h,005h,027h,005h,028h,001h	; 1c7f  . .P..&.'.(.

; ----------------------------------------------------------------------
; DATOS ritmo_audio: Lo mismo para el Y8950 (0xA6-0xA8, 0xB6-0xB8)
;   0x1c8b..0x1c97  (12 bytes)
DATA_ritmo_audio:
	defb 0a6h,080h,0a7h,060h,0a8h,013h,0b6h,000h,0b7h,000h,0b8h,010h	; 1c8b  ...`........

; ----------------------------------------------------------------------
; DATOS operadores_ritmo: Los 6 operadores de la percusion del Y8950: 0x30,
;   0x50, 0x70, 0x90 de cada uno. Sus 8 ultimos bytes son a la vez el
;   instrumento 0 de prog2:1CA7
;   0x1c97..0x1caf  (24 bytes)
DATA_operadores_ritmo:
	defb 002h,03fh,0f8h,046h,00eh,03fh,0f8h,046h,00fh,03fh,0f8h,047h,008h,03fh,0f8h,046h	; 1c97  .?.F.?.F.?.G.?.F
	defb 000h,03fh,0f8h,046h,000h,03fh,0f8h,045h	; 1ca7  .?.F.?.E

; ----------------------------------------------------------------------
; DATOS instrumentos_fm: Los instrumentos FM de fabrica 1-18 (8 bytes: 0x20,
;   0x23, 0x40, nivel y realimentacion, 0x60, 0x63, 0x80, 0x83); la musica del
;   juego puede traer los suyos
;   0x1caf..0x1d3f  (144 bytes)
DATA_instrumentos_fm:
	defb 061h,021h,014h,047h,0ffh,051h,024h,016h,003h,041h,05fh,047h,0f4h,0e4h,0d5h,032h	; 1caf  a!.G.Q$..A_G...2
	defb 003h,011h,064h,005h,0d3h,0b2h,0e1h,0f6h,071h,071h,024h,005h,05ch,043h,018h,026h	; 1cbf  ..d.....qq$.\C.&
	defb 022h,021h,01dh,005h,099h,063h,004h,016h,031h,033h,008h,002h,07ah,052h,03fh,01ah	; 1ccf  "!...c..13..zR?.
	defb 061h,021h,01ch,007h,073h,072h,016h,007h,023h,021h,065h,047h,0fah,061h,008h,006h	; 1cdf  a!..sr..#!eG.a..
	defb 061h,061h,01ah,046h,065h,072h,010h,009h,061h,061h,04ch,007h,0e5h,094h,030h,016h	; 1cef  aa.Fer..aaL...0.
	defb 013h,002h,048h,041h,0f0h,0e4h,0f0h,0c4h,0b9h,0d1h,026h,002h,0ffh,0f1h,030h,0e1h	; 1cff  ..HA......&...0.
	defb 051h,050h,04ah,005h,0f7h,0f5h,001h,033h,011h,011h,017h,004h,0c2h,0c1h,0f0h,051h	; 1d0f  QPJ....3.......Q
	defb 061h,045h,014h,002h,0e3h,0ddh,05ch,013h,030h,030h,00bh,017h,0f0h,0e0h,002h,0ffh	; 1d1f  aE....\.00......
	defb 000h,000h,005h,002h,0f0h,0e0h,002h,0ffh,047h,0b2h,086h,002h,0f4h,0f3h,0c0h,0d4h	; 1d2f  ........G.......

; ----------------------------------------------------------------------
; DATOS instrumentos_psg: Las notas con instrumento 0xC0-0xC4 de fabrica para
;   el PSG (8 bytes); la musica trae las suyas
;   0x1d3f..0x1d67  (40 bytes)
DATA_instrumentos_psg:
	defb 000h,002h,000h,044h,019h,000h,000h,000h,000h,00eh,000h,04fh,019h,000h,000h,000h	; 1d3f  ...D.......O....
	defb 000h,00eh,000h,044h,019h,000h,000h,000h,000h,00eh,000h,04fh,019h,000h,000h,000h	; 1d4f  ...D.......O....
	defb 000h,00eh,000h,044h,019h,000h,000h,000h	; 1d5f  ...D....

; ----------------------------------------------------------------------
; DATOS instrumentos_fm2: Lo mismo para el FM
;   0x1d67..0x1d8f  (40 bytes)
DATA_instrumentos_fm2:
	defb 005h,000h,000h,041h,019h,000h,000h,000h,005h,000h,000h,040h,019h,000h,000h,000h	; 1d67  ...A.......@....
	defb 005h,000h,000h,042h,019h,000h,000h,000h,005h,000h,000h,043h,019h,000h,000h,000h	; 1d77  ...B.......C....
	defb 005h,000h,000h,044h,019h,000h,000h,000h	; 1d87  ...D....

; ----------------------------------------------------------------------
; DATOS duraciones: Las duraciones de 0xDF-0xEE y 0xF0-0xFF: 1 2 3 4 6 8 12 16
;   24 32 48 9 18 30 36 42 cuadros. La musica puede traer otra
;   0x1d8f..0x1d9f  (16 bytes)
DATA_duraciones:
	defb 001h,002h,003h,004h,006h,008h,00ch,010h,018h,020h,030h,009h,012h,01eh,024h,02ah	; 1d8f  ......... 0...$*

; ----------------------------------------------------------------------
; DATOS vibratos: 4 punteros de fabrica (el 0, 0x1F92, apunta a basura); la
;   musica pone los suyos; y tambien la tabla de sonidos
;   0x1d9f..0x1da7  (8 bytes)
DATA_vibratos:
	defb 092h,01fh,0a7h,01dh,0b0h,01dh,0d2h,01dh	; 1d9f  ........

; ----------------------------------------------------------------------
; DATOS datos_vibrato: Los 3 vibratos de fabrica: desplazamientos con signo y
;   marcas 0x81/0x82
;   0x1da7..0x1ddf  (56 bytes)
DATA_datos_vibrato:
	defb 002h,001h,000h,0ffh,0feh,0ffh,000h,001h,082h,000h,000h,000h,000h,000h,000h,000h	; 1da7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1db7  ................
	defb 000h,000h,001h,000h,000h,0feh,000h,000h,001h,081h,008h,000h,000h,000h,001h,000h	; 1dc7  ................
	defb 000h,000h,000h,000h,0ffh,000h,000h,082h	; 1dd7  ........

; ----------------------------------------------------------------------
; DATOS envolventes: Las 16 envolventes de fabrica (la 0 no se lee: 0x1DDD);
;   la musica trae las suyas
;   0x1ddf..0x1dff  (32 bytes)
DATA_envolventes:
	defb 0ffh,01dh,01ch,01eh,027h,01eh,030h,01eh,058h,01eh,067h,01eh,08bh,01eh,0b6h,01eh	; 1ddf  ....'.0.X.g.....
	defb 0c3h,01eh,0feh,01eh,00bh,01fh,00eh,01fh,059h,01fh,064h,01fh,07bh,01fh,082h,01fh	; 1def  ........Y.d.{...

; ----------------------------------------------------------------------
; DATOS datos_envolventes: Sus pasos: volumenes 0-15 y marcas 0x80-0x84
;   0x1dff..0x1f92  (403 bytes)
DATA_datos_envolventes:
	defb 000h,00fh,083h,00eh,00eh,00dh,00dh,00ch,00ch,00bh,00bh,00bh,00ah,00ah,00ah,00ah	; 1dff  ................
	defb 009h,009h,009h,009h,008h,008h,008h,007h,007h,005h,005h,000h,080h,00fh,00eh,00dh	; 1e0f  ................
	defb 00ch,00bh,00ah,008h,006h,004h,000h,080h,00fh,00dh,00bh,00ah,00ah,00ah,008h,000h	; 1e1f  ................
	defb 080h,00fh,00fh,00eh,00eh,00dh,00dh,00ch,00ch,00ch,00bh,00bh,00bh,00bh,00bh,00bh	; 1e2f  ................
	defb 00bh,00bh,00ah,00ah,00ah,009h,009h,009h,008h,008h,008h,007h,007h,007h,006h,006h	; 1e3f  ................
	defb 006h,005h,005h,004h,004h,003h,003h,000h,080h,00dh,00eh,00fh,00fh,00eh,00eh,00dh	; 1e4f  ................
	defb 00dh,00ch,00ch,00bh,00ah,009h,008h,080h,000h,00fh,083h,00fh,00eh,00eh,00eh,00dh	; 1e5f  ................
	defb 00dh,00dh,00ch,00ch,00bh,00bh,00ah,00ah,00ah,00ah,00ah,009h,009h,009h,009h,008h	; 1e6f  ................
	defb 008h,008h,007h,007h,007h,005h,004h,003h,002h,001h,000h,080h,008h,00ch,00eh,00fh	; 1e7f  ................
	defb 083h,00eh,00eh,00dh,00dh,00ch,00ch,00bh,00bh,00bh,00ah,00ah,00ah,00ah,00ah,009h	; 1e8f  ................
	defb 009h,009h,009h,009h,008h,008h,008h,008h,008h,007h,007h,007h,006h,006h,005h,005h	; 1e9f  ................
	defb 004h,004h,003h,002h,001h,000h,080h,008h,00bh,00dh,00eh,00fh,00fh,00fh,00eh,00dh	; 1eaf  ................
	defb 00ch,00bh,00ah,080h,00fh,00fh,00fh,00fh,00eh,00eh,00eh,00eh,00dh,00dh,00dh,00dh	; 1ebf  ................
	defb 00dh,00ch,00ch,00ch,00ch,00ch,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00ah,00ah	; 1ecf  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,009h,009h,009h,009h,009h,007h,007h,007h,007h	; 1edf  ................
	defb 007h,005h,005h,005h,005h,005h,003h,003h,003h,002h,002h,002h,002h,000h,080h,00ah	; 1eef  ................
	defb 00ch,00eh,00fh,00fh,00fh,00eh,00eh,00eh,00dh,00dh,00ch,080h,00fh,000h,080h,000h	; 1eff  ................
	defb 00fh,00fh,00fh,00eh,00eh,00eh,00dh,00dh,00dh,00ch,00ch,00ch,00bh,00bh,00bh,00bh	; 1f0f  ................
	defb 00bh,00bh,00ah,00ah,00ah,000h,00ch,00ch,00bh,00bh,00ah,00ah,009h,009h,009h,008h	; 1f1f  ................
	defb 008h,008h,008h,008h,008h,008h,008h,007h,007h,007h,000h,009h,009h,009h,009h,009h	; 1f2f  ................
	defb 009h,009h,009h,008h,008h,008h,007h,007h,007h,006h,006h,006h,005h,005h,005h,004h	; 1f3f  ................
	defb 004h,004h,003h,003h,002h,002h,001h,001h,000h,080h,00fh,00fh,00fh,00eh,00eh,00dh	; 1f4f  ................
	defb 00ch,00bh,00ah,000h,080h,00fh,00fh,00eh,00eh,00dh,00dh,00ch,00ch,00ch,00bh,00bh	; 1f5f  ................
	defb 00bh,00ah,00ah,00ah,009h,008h,007h,006h,005h,004h,000h,080h,00ch,00bh,008h,006h	; 1f6f  ................
	defb 004h,000h,080h,00ch,00dh,00eh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 1f7f  ................
	defb 00fh,00eh,080h	; 1f8f

; ----------------------------------------------------------------------
; DATOS restos_fin: Lo que queda tras el motor: unos bytes que nadie lee y
;   ceros hasta el final del programa (sector 1423); los 15 sectores que
;   siguen, hasta 0x3EFF, son relleno del formateo
;   0x1f92..0x2100  (366 bytes)
DATA_restos_fin:
	defb 001h,00dh,001h,00fh,000h,000h,000h,000h,000h,09dh,01fh,0a6h,0a3h,00ch,094h,0c3h	; 1f92  ................
	defb 038h,0e3h,030h,038h,030h,0e4h,082h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1fa2  8.080...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1fb2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1fc2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1fd2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1fe2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ff2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2002  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2012  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2022  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2032  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2042  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2052  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2062  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2072  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2082  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2092  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 20a2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 20b2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 20c2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 20d2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 20e2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 20f2  ..............
