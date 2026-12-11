; ==========================================================================
; Gorby no Pipeline Daisakusen - Compile (1991) - MSX2 - disquete de 720 KB - modulo prog
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x00100


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l0210h:	equ 0x00210

; ======================================================================
; CODIGO 0x0100..0x0103  (3 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  El programa residente  =====
; El arranque (arr:C03E) lo lee de los sectores 0x580-0x59E a 0x0100 y salta aqui. Vive en la pagina 0,
; que va y viene: con el programa (RAM) o con la BIOS (prog:0398), segun quien este trabajando.
; ----------------------------------------------------------------------
inicio:		; Salta al arranque del programa (prog:0145)
	jp arranque		;0100

; ----------------------------------------------------------------------
; DATOS hueco_0103: Ceros hasta la tabla de saltos
;   0x0103..0x0115  (18 bytes)
DATA_hueco_0103:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0103  ................
	defb 000h,000h	; 0113

; ======================================================================
; CODIGO 0x0115..0x0118  (3 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; La tabla de saltos que usan los modulos, con la RAM del programa puesta en la pagina 0 (ram:C00C):
; ----------------------------------------------------------------------
a_bios:		; La BIOS a la pagina 0 y vuelve (prog:0398)
	jp a_bios_pag0		;0115

; ----------------------------------------------------------------------
; DATOS api_vacias: Tres entradas de la tabla sin usar (0x0118, 0x011B,
;   0x011E): ceros, nop
;   0x0118..0x0121  (9 bytes)
DATA_api_vacias:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0118  .........

; ======================================================================
; CODIGO 0x0121..0x0136  (21 bytes)
; ======================================================================


api_0121:		; -> prog2:0A1B
	jp 00a1bh		;0121
api_0124:		; -> prog2:190C
	jp 0190ch		;0124
api_0127:		; -> prog2:1958
	jp 01958h		;0127
api_012A:		; -> prog2:1802
	jp 01802h		;012a
api_012D:		; -> prog2:1948
	jp 01948h		;012d
api_0130:		; -> prog2:19AF
	jp 019afh		;0130
api_0133:		; -> prog2:0231 (prog:0231, el gancho de la interrupcion)
	jp gancho_juego		;0133

; ----------------------------------------------------------------------
; DATOS api_hueco: Dos ceros: el final de la tabla antes de los nop de 0x0138
;   0x0136..0x0138  (2 bytes)
DATA_api_hueco:
	defb 000h,000h	; 0136

; ======================================================================
; CODIGO 0x0138..0x02d4  (412 bytes)
; ======================================================================


hueco_0138:		; Diez nop: con la BIOS en la pagina 0 aqui esta RSLREG (0x0138) y SNSMAT (0x0141), que los modulos llaman
	nop			;0138   ; RSLREG cuando la BIOS esta en la pagina 0 (busca_audio la llama asi)
	nop			;0139   ; relleno: con el programa en la pagina 0, la BIOS no esta
	nop			;013a   ; relleno: con el programa en la pagina 0, la BIOS no esta
	nop			;013b   ; relleno: con el programa en la pagina 0, la BIOS no esta
	nop			;013c   ; relleno: con el programa en la pagina 0, la BIOS no esta
	nop			;013d   ; relleno: con el programa en la pagina 0, la BIOS no esta
	nop			;013e   ; relleno: con el programa en la pagina 0, la BIOS no esta
	nop			;013f   ; relleno: con el programa en la pagina 0, la BIOS no esta
	nop			;0140   ; relleno: con el programa en la pagina 0, la BIOS no esta
L_0141:
	nop			;0141   ; el ultimo nop: con la BIOS aqui esta SNSMAT
api_0142:		; Comprueba el disco (prog:0348)
	jp lee_etiqueta		;0142
arranque:		; Pila en 0xD000, el gancho de la interrupcion, la copia de las rutinas a 0xC000 y el primer modulo, el del bloque 1
	di			;0145   ; sin interrupciones
	ld sp,0d000h		;0146   ; la pila, debajo de la RAM de las rutinas
	call pon_gancho		;0149   ; H.TIMI al gancho del juego (0xC700)
	ld a,(0c100h)		;014c   ; 0xC100: un byte que dejo el arranque; se guarda en ram:C0F7 (el operando de prog:0663 antes de copiarse)
	ld (00663h),a		;014f   ; en el ld a,n de ram:C0F6 (prog:0662), que se copia ahora
L_0152:
	call copia_ram		;0152   ; las rutinas a 0xC000, el slot de la RAM, el FM y el VDP
	ld a,001h		;0155   ; el bloque 1: el primer modulo
	ld (0c023h),a		;0157   ; 0xC023: el bloque de ahora
	jp arranca_modulo		;015a   ; carga el modulo y salta a el
vuelve_al_primero:		; Por ram:C003: la pila otra vez, el gancho del juego y desde copia_ram (sin volver a guardar el gancho viejo)
	ld sp,0d000h		;015d   ; la pila
	call gancho_juego		;0160   ; H.TIMI al del juego
	jr L_0152		;0163   ; y como al arrancar
copia_ram:		; Copia prog:056C-077B (0x210 bytes) a 0xC000 y busca el slot de la RAM de la pagina 3 (0xC018); con el en la pagina 1 detecta el FM y pone el VDP
	di			;0165   ; sin interrupciones
	ld hl,0056ch		;0166   ; de prog:056C
	ld de,0c000h		;0169   ; a 0xC000
	ld bc,l0210h		;016c   ; 0x210 bytes: la RAM de las rutinas (modulo ram)
	ldir		;016f   ; copiados
	in a,(0a8h)		;0171   ; el slot primario de la pagina 3 (puerto 0xA8, bits 0-1)
	and 003h		;0173   ; el primario
	ld e,a			;0175   ; en E
	ld d,000h		;0176   ; DE = slot
	ld hl,0fcc1h		;0178   ; EXPTBL
	add hl,de			;017b   ; + slot
	bit 7,(hl)		;017c   ; 0xFCC1 + slot: EXPTBL, bit 7 = slot expandido; el subslot de la pagina 3 en 0xFCC5 + slot (SLTTBL)
	jr z,L_018C		;017e   ; no expandido: solo el primario
	inc hl			;0180   ; SLTTBL (0xFCC5 + slot)
	inc hl			;0181
	inc hl			;0182
	inc hl			;0183
	ld a,(hl)			;0184   ; el subslot de cada pagina
	add a,a			;0185   ; el de la pagina 3 (bits 6-7)...
	add a,a			;0186
	and 00ch		;0187   ; ... a los bits 2-3
	or e			;0189   ; + el primario
	or 080h		;018a   ; + 0x80: expandido
L_018C:
	ld (0c018h),a		;018c   ; 0xC018: el slot de la RAM (con subslot si lo tiene)
	ld b,a			;018f   ; en B
	and 003h		;0190   ; el primario
	ld c,a			;0192   ; en C
	ld a,(0fcc1h)		;0193   ; el slot de la BIOS
	and 003h		;0196   ; su primario
	cp c			;0198   ; el mismo?
	ld a,000h		;0199   ; 0xC019: 1 si la RAM esta en el mismo slot primario que la BIOS (0xFCC1)
	jr nz,L_019E		;019b   ; no: 0
	inc a			;019d   ; si: 1
L_019E:
	ld (0c019h),a		;019e   ; a 0xC019
	ld a,b			;01a1   ; el slot de la RAM
	di			;01a2   ; sin interrupciones
	ld h,040h		;01a3   ; la RAM en la pagina 1 (ENASLT con H = 0x40)
	call 00024h		;01a5   ; BIOS ENASLT - Switches to specified slot and page definitively
	call 0c17ah		;01a8   ; ram:C17A: los puertos del VDP (0x0006 de la BIOS) a 0xC016
	xor a			;01ab   ; A = 0
	call busca_fm		;01ac   ; prog:0241 busca el FM; A = 0xA0 MSX-AUDIO, 0x80 MSX-MUSIC, 0 nada
	call 01802h		;01af   ; prog2:1802 con el FM encontrado
	ld a,001h		;01b2   ; A = 1
	call 01802h		;01b4   ; prog2:1802 otra vez
	di			;01b7   ; el VDP (puerto en 0xC017): registros 0x11 y 0x0E por el puerto de registros indirectos
	ld a,(0c017h)		;01b8   ; el puerto de escritura del VDP
	ld c,a			;01bb   ; en C
	inc c			;01bc   ; + 1: el de los registros
	xor a			;01bd   ; 0...
	out (c),a		;01be
	ld a,091h		;01c0   ; ... a R#17: el puntero al R#0, con autoincremento
	out (c),a		;01c2
	inc c			;01c4   ; + 2: el puerto de registros indirectos (0x9B)
	inc c			;01c5
	ld a,00ah		;01c6   ; R#0 = 0x0A: SCREEN 7 (G6); los modulos lo cambian a SCREEN 5
	out (c),a		;01c8
	ld (0f3dfh),a		;01ca   ; y en RG0SAV (0xF3DF)
	ld a,0a2h		;01cd   ; R#1 = 0xA2: pantalla apagada, IE0, sprites 16 x 16
	out (c),a		;01cf
	ld (0f3e0h),a		;01d1   ; y en RG1SAV
	ld a,01fh		;01d4   ; R#2 = 0x1F: el mapa en 0x0000
	out (c),a		;01d6
	ld (0f3e1h),a		;01d8   ; y en RG2SAV
	dec c			;01db   ; el de los registros otra vez
	dec c			;01dc
	ld a,005h		;01dd   ; 5...
	out (c),a		;01df
	ld a,091h		;01e1   ; ... a R#17: el puntero al R#5, con autoincremento
	out (c),a		;01e3
	inc c			;01e5   ; los indirectos
	inc c			;01e6
	ld a,0ffh		;01e7   ; R#5 = 0xFF
	out (c),a		;01e9
	ld a,(0f3e5h)		;01eb   ; R#6 = el de antes (RG6SAV)
	out (c),a		;01ee   ; R#7 = 0: el borde negro
	xor a			;01f0   ; R#7
	out (c),a		;01f1
	ld (0f3e6h),a		;01f3   ; y en RG7SAV
	ld a,(0ffe7h)		;01f6   ; RG8SAV
	or 002h		;01f9   ; + SPD: sin sprites
	out (c),a		;01fb   ; R#8
	ld (0ffe7h),a		;01fd   ; y en RG8SAV
	ld a,(0ffe8h)		;0200   ; RG9SAV
	and 07fh		;0203   ; sin LN: 192 lineas
	out (c),a		;0205   ; R#9
	ld (0ffe8h),a		;0207   ; y en RG9SAV
	xor a			;020a   ; R#10 = 0
	out (c),a		;020b
	ld (0ffe9h),a		;020d   ; y en RG10SAV
L_0210:
	xor a			;0210   ; R#11 = 0
	out (c),a		;0211
	ld (0ffeah),a		;0213   ; y en su copia (0xFFEA)
	ei			;0216   ; con interrupciones
	ret			;0217   ; vuelve
pon_gancho:		; Copia prog:077C (13 bytes) a 0xC700, guarda el gancho H.TIMI (0xFD9F, 5 bytes) en 0xC70D y lo hace saltar a 0xC700
	di			;0218   ; sin interrupciones
	ld hl,0077ch		;0219   ; de prog:077C
	ld de,0c700h		;021c   ; a 0xC700
	ld bc,0000dh		;021f   ; 13 bytes: el gancho del juego
	ldir		;0222   ; copiados (DE queda en 0xC70D)
	ld hl,0fd9fh		;0224   ; H.TIMI
	ld bc,00005h		;0227   ; sus 5 bytes...
	ldir		;022a   ; ... a 0xC70D
	ld a,0c3h		;022c   ; jp
	ld (0fd9fh),a		;022e   ; a H.TIMI
gancho_juego:		; H.TIMI salta a 0xC700 (el del juego)
	di			;0231
	ld hl,0c700h		;0232   ; 0xC700
	ld (0fda0h),hl		;0235   ; a donde salta H.TIMI
	ret			;0238   ; vuelve
gancho_viejo:		; H.TIMI salta a 0xC70D (la copia del de antes)
	di			;0239
	ld hl,0c70dh		;023a   ; 0xC70D
	ld (0fda0h),hl		;023d   ; a donde salta H.TIMI
	ret			;0240   ; vuelve
busca_fm:		; A |= 0xA0 si hay MSX-AUDIO (EXTBIO), A |= 0x80 si hay MSX-MUSIC (firma APRLOPLL en un slot); si no, A = 0
	push af			;0241   ; A de entrada
	call busca_audio		;0242   ; MSX-AUDIO?
	jr c,L_024B		;0245   ; no
	pop af			;0247   ; si:
	or 0a0h		;0248   ; + 0xA0
	ret			;024a   ; vuelve
L_024B:
	call busca_opll		;024b   ; MSX-MUSIC?
	jr c,L_0254		;024e   ; no
	pop af			;0250   ; si:
	or 080h		;0251   ; + 0x80
	ret			;0253   ; vuelve
L_0254:
	pop af			;0254   ; ni uno ni otro
	sub a			;0255   ; A = 0
	ret			;0256   ; vuelve
busca_opll:		; Busca en los slots "APRLOPLL" en 0x4018 (MSX-MUSIC de la placa) o "OPLL" en 0x401C (FM-PAC, que se enciende escribiendo 1 en su 0x7FF6)
	ld ix,002d4h		;0257   ; "APRLOPLL"
	ld hl,04018h		;025b   ; en 0x4018
	ld b,008h		;025e   ; 8 bytes
	call busca_slots		;0260   ; en algun slot?
	scf			;0263   ; NC...
	ccf			;0264   ; ... y con Z vuelve: MSX-MUSIC
	ei			;0265
	ret z			;0266
	ld ix,002d8h		;0267   ; "OPLL"
	ld hl,0401ch		;026b   ; en 0x401C
	ld b,004h		;026e   ; 4 bytes
	call busca_slots		;0270   ; en algun slot?
	scf			;0273   ; C: no lo hay
	ei			;0274
	ret nz			;0275   ; vuelve sin FM
	ld hl,07ff6h		;0276   ; el FM-PAC: su 0x7FF6...
	ld e,001h		;0279   ; ... a 1: enciende el OPLL
	call 00014h		;027b   ; BIOS WRSLT - Writes a value to an address in another slot
	or 0ffh		;027e   ; NZ y NC: hay
	ei			;0280   ; con interrupciones
	ret			;0281   ; vuelve
busca_slots:		; Recorre los 4 slots (y sus subslots si estan expandidos, 0xFCC1) leyendo B bytes de HL con RDSLT contra IX
	ld de,0fcc1h		;0282   ; EXPTBL
	ld c,000h		;0285   ; C = slot 0
L_0287:
	ld a,(de)			;0287   ; el slot
	and a			;0288   ; expandido?
	jp m,L_0293		;0289   ; si: los cuatro subslots
	ld a,c			;028c   ; no: el primario
	call compara_slot		;028d   ; esta ahi?
	ret z			;0290   ; si: Z
	jr L_02AF		;0291   ; el siguiente
L_0293:
	ld a,c			;0293   ; el subslot 0
	or 080h		;0294
	call compara_slot		;0296   ; esta ahi?
	ret z			;0299   ; si
	ld a,c			;029a   ; el subslot 1
	or 084h		;029b
	call compara_slot		;029d   ; esta ahi?
	ret z			;02a0   ; si
	ld a,c			;02a1   ; el subslot 2
	or 088h		;02a2
	call compara_slot		;02a4   ; esta ahi?
	ret z			;02a7   ; si
	ld a,c			;02a8   ; el subslot 3
	or 08ch		;02a9
	call compara_slot		;02ab   ; esta ahi?
	ret z			;02ae   ; si
L_02AF:
	inc de			;02af   ; EXPTBL del siguiente
	inc c			;02b0   ; el slot siguiente
	ld a,c			;02b1
	cp 004h		;02b2   ; los cuatro?
	jr nz,L_0287		;02b4   ; no: otro
	and a			;02b6   ; NZ: no esta
	ret			;02b7   ; vuelve
compara_slot:		; Z si los B bytes de HL en el slot A son los de IX
	push bc			;02b8   ; lo de quien llama
	push de			;02b9
	push hl			;02ba
	push ix		;02bb
L_02BD:
	ld c,a			;02bd   ; el slot en C
	push bc			;02be   ; B y C
	call 0000ch		;02bf   ; BIOS RDSLT - Reads the value of an address in another slot | RDSLT: el byte de HL en el slot A
	pop bc			;02c2   ; B y C
	cp (ix+000h)		;02c3   ; igual que la firma?
	jr nz,L_02CE		;02c6   ; no: NZ
	inc hl			;02c8   ; el siguiente
	inc ix		;02c9   ; de la firma
	ld a,c			;02cb   ; el slot otra vez
	djnz L_02BD		;02cc   ; todos
L_02CE:
	pop ix		;02ce   ; lo de quien llamo
	pop hl			;02d0
	pop de			;02d1
	pop bc			;02d2
	ret			;02d3   ; vuelve con Z si es igual

; ----------------------------------------------------------------------
; DATOS firma_opll: "APRLOPLL": la firma de las ROM de MSX-MUSIC
;   0x02d4..0x02dc  (8 bytes)
DATA_firma_opll:
	defb 041h,050h,052h,04ch,04fh,050h,04ch,04ch	; 02d4  APRLOPLL

; ======================================================================
; CODIGO 0x02dc..0x038b  (175 bytes)
; ======================================================================


busca_audio:		; Con la BIOS extendida (0xFB20 bit 0) pregunta por EXTBIO (0xFFCA, D = 0x0A) con los ganchos de interrupcion callados; NC si contesta
	ld a,(0fb20h)		;02dc   ; HOKVLD (0xFB20)
	and 001h		;02df   ; bit 0: hay BIOS extendida?
	scf			;02e1   ; C: no
	ret z			;02e2   ; no hay: vuelve
	ld hl,(0fd9ah)		;02e3   ; L = el primer byte de H.KEYI
	ld a,(0fd9fh)		;02e6   ; el de H.TIMI
	ld h,a			;02e9   ; a H
	ld a,0c9h		;02ea   ; ret
	ld (0fd9ah),a		;02ec   ; H.KEYI callado
	ld (0fd9fh),a		;02ef   ; H.TIMI callado
	push hl			;02f2   ; tres palabras de sitio en la pila
	push hl			;02f3
	push hl			;02f4
	ld hl,00000h		;02f5   ; HL = 0
	add hl,sp			;02f8   ; + SP
	push hl			;02f9   ; SP apilado: alli escribira EXTBIO
	ld a,h			;02fa   ; H: la pagina de la pila
	rlca			;02fb   ; a los bits 0-1
	rlca			;02fc
	and 003h		;02fd   ; la pagina (3)
	ld d,a			;02ff   ; en D
	ld e,a			;0300   ; y en E
	call hueco_0138		;0301   ; RSLREG (con la BIOS aqui): los slots primarios
L_0304:
	dec d			;0304   ; hasta la pagina
	jp m,L_030C		;0305   ; ya
	rrca			;0308   ; la siguiente pagina
	rrca			;0309
	jr L_0304		;030a   ; otra vez
L_030C:
	and 003h		;030c   ; el primario de la pagina de la pila
	ld c,a			;030e   ; en BC
	ld b,000h		;030f
	ld hl,0fcc1h		;0311   ; EXPTBL
	add hl,bc			;0314   ; + slot
	ld a,(hl)			;0315   ; expandido?
	and 080h		;0316   ; el bit 7
	or c			;0318   ; + el primario
	ld c,a			;0319   ; en C
	inc hl			;031a   ; SLTTBL
	inc hl			;031b
	inc hl			;031c
	inc hl			;031d
	ld a,(hl)			;031e   ; sus subslots
L_031F:
	dec e			;031f   ; hasta la pagina
	jp m,L_0327		;0320   ; ya
	rrca			;0323   ; la siguiente
	rrca			;0324
	jr L_031F		;0325   ; otra vez
L_0327:
	rlca			;0327   ; el subslot...
	rlca			;0328
	and 00ch		;0329   ; ... a los bits 2-3
	or c			;032b   ; + el primario
	ld b,a			;032c   ; B = slot de la pila
	pop hl			;032d   ; HL = el sitio de la pila: alli escribe EXTBIO su ficha
	push hl			;032e   ; otra vez
	ld d,00ah		;032f   ; D = 0x0A: el dispositivo de MSX-AUDIO
	ld e,000h		;0331   ; E = 0: preguntar
	call 0ffcah		;0333   ; EXTBIO
	pop de			;0336   ; la HL de antes
	ex de,hl			;0337   ; HL = la de antes, DE = la que devolvio EXTBIO
	and a			;0338   ; sin acarreo
	sbc hl,de		;0339   ; C si EXTBIO avanzo HL: escribio su ficha (MSX-AUDIO contesto)
	pop hl			;033b   ; el sitio...
	pop hl			;033c   ; ... de la pila
	pop hl			;033d   ; los ganchos
	ld a,l			;033e   ; el de H.KEYI
	ld (0fd9ah),a		;033f   ; otra vez
	ld a,h			;0342   ; el de H.TIMI
	ld (0fd9fh),a		;0343   ; otra vez
	ccf			;0346   ; NC: hay MSX-AUDIO
	ret			;0347   ; vuelve
lee_etiqueta:		; Lee el sector 0 en 0xC400 y su etiqueta "DS #nn-d": C = nn, B = d (0 si la etiqueta no es asi)
	ld de,0c400h		;0348   ; 0xC400
	ld c,01ah		;034b   ; BDOS 0x1A: alli se lee
	call 0f37dh		;034d   ; por la entrada del DOS
	ld de,00000h		;0350   ; el sector 0
	ld hl,00100h		;0353   ; H = 1 sector, L = 0: la unidad A
	ld c,02fh		;0356   ; BDOS 0x2F: leer sectores
	call 0f37dh		;0358   ; leido
	or a			;035b   ; error?
	scf			;035c   ; C
	ret nz			;035d   ; vuelve con error
	ld hl,0c403h		;035e   ; el nombre del disco (en el sector de arranque)
	ld de,0038bh		;0361   ; "DS #"
	ld b,004h		;0364   ; 4 letras
L_0366:
	ld a,(de)			;0366   ; la de la etiqueta
	cp (hl)			;0367   ; igual?
	jr nz,L_0389		;0368   ; no: no es un disco DS
	inc hl			;036a   ; la siguiente
	inc de			;036b
	djnz L_0366		;036c   ; las cuatro
	ld a,(hl)			;036e   ; las decenas
	sub 030h		;036f   ; en numero
	add a,a			;0371   ; x 2
	ld b,a			;0372
	add a,a			;0373   ; x 4
	add a,a			;0374   ; x 8
	add a,b			;0375   ; x 10
	inc hl			;0376   ; las unidades
	add a,(hl)			;0377   ; sumadas...
	sub 030h		;0378   ; ... en numero
	ld c,a			;037a   ; C = nn
	inc hl			;037b   ; detras
	ld a,(hl)			;037c
	cp 02dh		;037d   ; un guion?
	jr nz,L_0389		;037f   ; no: no vale
	inc hl			;0381   ; la cara
	ld a,(hl)			;0382
	sub 030h		;0383   ; en numero
	ld b,a			;0385   ; B = d
	ld a,c			;0386   ; nn
	or a			;0387   ; NC
	ret			;0388   ; vuelve
L_0389:
	xor a			;0389   ; A = 0: no es un disco DS
	ret			;038a   ; vuelve

; ----------------------------------------------------------------------
; DATOS etiqueta_ds (tramo): "DS #": el principio de la etiqueta de los discos
;   (Disc Station de Compile); y restos
;   0x038b..0x038f  (4 bytes)  de 0x038b..0x0398 (13 bytes)
DATA_etiqueta_ds:
	defb 044h,053h,020h,023h	; 038b

; ======================================================================
; CODIGO 0x038f..0x03fa  (107 bytes)
; ======================================================================


prog_en_pag0:		; Por ram:C173 (CALSLT a esta direccion con el slot de la RAM): tira el marco de la llamada con la pila guardada y deja el programa en la pagina 0
	ld sp,(0c021h)		;038f   ; la pila de ram:C169: el marco de CALSLT se pierde y la pagina 0 se queda con la RAM
	xor a			;0393   ; 0xC020 = 0: la pagina 0 es el programa
	ld (0c020h),a		;0394
	ret			;0397   ; vuelve a quien llamo a ram:C00C
a_bios_pag0:		; La BIOS (slot de 0xFCC1, con su subslot en 0xFFFF) a la pagina 0, por ram:C160 / ram:C163
	di			;0398   ; sin interrupciones
	ld a,001h		;0399   ; 0xC020 = 1: la pagina 0 es la BIOS
	ld (0c020h),a		;039b
	ld a,(0fcc1h)		;039e   ; el slot de la BIOS
	ld b,a			;03a1   ; en B
	and 003h		;03a2   ; su primario
	ld e,a			;03a4   ; en E
	ld d,000h		;03a5
	ld hl,0fcc1h		;03a7   ; EXPTBL
	add hl,de			;03aa   ; + slot
	ld c,0a8h		;03ab   ; el puerto de los slots
	in a,(c)		;03ad   ; los de ahora
	ld d,a			;03af   ; en D
	and 003h		;03b0   ; el de la pagina 0
	cp e			;03b2   ; el de la BIOS?
	jr z,L_03E3		;03b3   ; si: solo el subslot
	bit 7,(hl)		;03b5   ; expandido?
	jr z,L_03D8		;03b7   ; no: solo el primario
	inc hl			;03b9   ; SLTTBL
	inc hl			;03ba
	inc hl			;03bb
	inc hl			;03bc
	rrc e		;03bd   ; el primario de la BIOS...
	rrc e		;03bf   ; ... a los bits 6-7
	ld a,d			;03c1   ; los de ahora
	and 03fh		;03c2   ; sin la pagina 3
	or e			;03c4   ; la BIOS en la pagina 3 (un momento)
	ld e,a			;03c5   ; en E
	ld a,(hl)			;03c6   ; los subslots
	out (c),e		;03c7   ; su slot en la pagina 3: se ve su 0xFFFF
	and 0fch		;03c9   ; sin el de la pagina 0
	ld e,a			;03cb   ; en E
	ld a,b			;03cc   ; el slot de la BIOS
	rrca			;03cd   ; su subslot...
	rrca			;03ce
	and 003h		;03cf   ; ... en los bits 0-1
	or e			;03d1   ; + los otros
	ld (0ffffh),a		;03d2   ; al registro del subslot
	out (c),d		;03d5   ; la pagina 3 de antes
	ld (hl),a			;03d7   ; y en SLTTBL
L_03D8:
	ld a,b			;03d8   ; el slot de la BIOS
	and 003h		;03d9   ; su primario
	ld e,a			;03db   ; en E
	ld a,d			;03dc   ; los de ahora
	and 0fch		;03dd   ; sin la pagina 0
	or e			;03df   ; + el de la BIOS
	jp 0c160h		;03e0   ; ram:C160: out (0xA8) y vuelve
L_03E3:
	ld a,b			;03e3   ; el slot de la BIOS
	rrca			;03e4   ; su subslot...
	rrca			;03e5
	and 003h		;03e6   ; ... en los bits 0-1
	ld b,a			;03e8   ; en B
	inc hl			;03e9   ; SLTTBL
	inc hl			;03ea
	inc hl			;03eb
	inc hl			;03ec
	ld e,(hl)			;03ed   ; los subslots de ahora
	ld a,e			;03ee   ; el de la pagina 0
	and 003h		;03ef
	cp b			;03f1   ; el de la BIOS?
	ret z			;03f2   ; si: nada que hacer
	ld a,e			;03f3   ; los otros
	and 0fch		;03f4   ; sin la pagina 0
	or b			;03f6   ; + el de la BIOS
	jp 0c163h		;03f7   ; ram:C163: a SLTTBL y a 0xFFFF

; ----------------------------------------------------------------------
; DATOS sin_uso_arranca_4022: Codigo que nadie llama (ni en nuestro emulador):
;   pone el VDP (prog:04FB), devuelve H.TIMI, la pila a 0xD000, la RAM de
;   0xC100 en la pagina 1 (ENASLT) y salta a 0x4022 con la BIOS en la pagina
;   0: arrancaba un modulo por otra entrada
;   0x03fa..0x041c  (34 bytes)
DATA_sin_uso_arranca_4022:
	defb 0cdh,0fbh,004h,0f3h,021h,00dh,0c7h,011h,09fh,0fdh,001h,005h,000h,0edh,0b0h,031h	; 03fa  ....!..........1
	defb 000h,0d0h,021h,000h,040h,03ah,000h,0c1h,0cdh,024h,000h,021h,022h,040h,0e5h,0c3h	; 040a  ..!.@:...$.!"@..
	defb 098h,003h	; 041a

; ======================================================================
; CODIGO 0x041c..0x045d  (65 bytes)
; ======================================================================


lee_modulo:		; ram:C13B: el bloque 0xC023 + A (entre 1 y 0x2C, si no A = 0xFF) a 0x8000 y copiado a 0x4000
	ld b,a			;041c   ; el desplazamiento
	ld a,(0c023h)		;041d   ; el bloque de ahora
	add a,b			;0420   ; + A
	cp 02dh		;0421   ; hasta 0x2C
	jp nc,L_042A		;0423   ; fuera: error
	or a			;0426   ; el 0?
	jp nz,L_042D		;0427   ; no: vale
L_042A:
	ld a,0ffh		;042a   ; A = 0xFF: no hay tal bloque
	ret			;042c   ; vuelve
L_042D:
	ld (0c023h),a		;042d   ; el bloque de ahora
lee_a_4000:		; El bloque A a 0x8000 (prog:0478) y copiado a 0x4000 (16 KB)
	call lee_bloque_disco		;0430   ; lo lee a 0x8000
	or a			;0433   ; error?
	ret nz			;0434   ; si: vuelve
	ld hl,08000h		;0435   ; de 0x8000
	ld de,04000h		;0438   ; a 0x4000
	ld b,d			;043b   ; 0x4000 bytes
	ld c,e			;043c
	ldir		;043d   ; copiados
	xor a			;043f   ; A = 0: bien
	ret			;0440   ; vuelve
lee_datos:		; ram:C14F: el bloque 0xC023 + A a 0x8000 sin cambiar 0xC023; un bloque que no existe vuelve a empezar (prog:0145)
	ld b,a			;0441   ; el desplazamiento
	ld a,(0c023h)		;0442   ; el bloque de ahora
	push af			;0445   ; guardado
	add a,b			;0446   ; + A
	cp 02dh		;0447   ; hasta 0x2C
	jp nc,arranque		;0449   ; fuera: el juego desde el principio
	or a			;044c   ; el 0?
	jp z,arranque		;044d   ; si: desde el principio
	ld (0c023h),a		;0450   ; el que se lee
	call lee_bloque_disco		;0453   ; a 0x8000
	ld b,a			;0456   ; lo que dio
	pop af			;0457   ; el bloque de antes
	ld (0c023h),a		;0458   ; otra vez
	ld a,b			;045b   ; A = lo que dio la lectura
	ret			;045c   ; vuelve

; ----------------------------------------------------------------------
; DATOS sin_uso_lee_datos: Otra prog:0441 que nadie llama, la misma pero acaba
;   en cp a (Z siempre, sin el resultado de la lectura) y su error salta a
;   0x0145
;   0x045d..0x0478  (27 bytes)
DATA_sin_uso_lee_datos:
	defb 047h,03ah,023h,0c0h,0f5h,080h,0feh,02dh,0d2h,045h,001h,0b7h,0cah,045h,001h,032h	; 045d  G:#....-.E...E.2
	defb 023h,0c0h,0cdh,078h,004h,0f1h,032h,023h,0c0h,0bfh,0c9h	; 046d  #..x..2#...

; ======================================================================
; CODIGO 0x0478..0x04b3  (59 bytes)
; ======================================================================


lee_bloque_disco:		; El bloque A (de 32 sectores, 16 KB) del disco a 0x8000 con la BDOS; H.TIMI al gancho de antes mientras; A = 0 bien
	add a,a			;0478   ; x 4
	add a,a			;0479
	ld l,a			;047a   ; x 4 en HL
	ld h,000h		;047b
	add hl,hl			;047d   ; x 8: el sector = bloque x 32
	add hl,hl			;047e
	add hl,hl			;047f
	ld (0c021h),hl		;0480   ; en 0xC021
	call gancho_viejo		;0483   ; H.TIMI al de antes: el juego no corre mientras se lee
	ld c,01ah		;0486   ; BDOS 0x1A: a donde
	ld de,08000h		;0488   ; 0x8000
	call 0f37dh		;048b   ; por la entrada del DOS
	ld de,(0c021h)		;048e   ; el sector
	ld hl,02000h		;0492   ; H = 0x20 sectores, L = 0: la unidad A
	ld c,02fh		;0495   ; BDOS 0x2F: leer sectores
	call 0f37dh		;0497   ; leidos
	or a			;049a   ; error?
	ret nz			;049b   ; si: vuelve con el
	ld c,00dh		;049c   ; BDOS 0x0D: vacia los buferes
	call 0f37dh		;049e   ; hecho
	cp a			;04a1   ; Z y A = 0
	ret			;04a2   ; vuelve
arranca_modulo:		; El primer modulo: el bloque 0xC023 a 0x4000; con cabecera "AA" salta a la direccion de 0x4002, con "AB" lee tambien el bloque siguiente (32 KB); sin ella salta a 0x4000
	ld a,(0c023h)		;04a3   ; el bloque
	call lee_a_4000		;04a6   ; a 0x4000
	ld a,(04000h)		;04a9   ; el primer byte
	cp 041h		;04ac   ; "A": tiene cabecera?
	jp z,L_04CD		;04ae   ; si
	jr $+15		;04b1   ; no: salta a prog:04C0 (sobre unos bytes que nadie ejecuta)

; ----------------------------------------------------------------------
; DATOS sin_uso_dos_bloques: 13 bytes que el jr de 0x04B1 salta: lee el bloque
;   0xC023 a 0x4000 y el siguiente a 0x8000 (un modulo de 32 KB)
;   0x04b3..0x04c0  (13 bytes)
DATA_sin_uso_dos_bloques:
	defb 03ah,023h,0c0h,0cdh,030h,004h,03ah,023h,0c0h,03ch,0cdh,078h,004h	; 04b3  :#..0.:#.<.x.

; ======================================================================
; CODIGO 0x04c0..0x0531  (113 bytes)
; ======================================================================


salta_4000:		; El VDP (prog:04FB), la pila a 0xD000 y a 0x4000 con la BIOS en la pagina 0
	call vdp_limpio		;04c0   ; el VDP
	ld sp,0d000h		;04c3   ; la pila
	ld hl,04000h		;04c6   ; 0x4000...
	push hl			;04c9   ; ... apilado: el ret de prog:0398 salta alli
	jp a_bios_pag0		;04ca   ; la BIOS a la pagina 0 y al modulo
L_04CD:
	xor a			;04cd   ; 0...
	ld (04000h),a		;04ce   ; ... sobre la "A": que no se vea otra vez
	ld a,(04001h)		;04d1   ; la segunda letra
	sub 041h		;04d4   ; "A"?
	jr z,L_04E2		;04d6   ; si: un bloque
	dec a			;04d8   ; "B"?
	jr nz,salta_4000		;04d9   ; ni A ni B: a 0x4000
	ld a,(0c023h)		;04db   ; el bloque
	inc a			;04de   ; el siguiente
	call lee_bloque_disco		;04df   ; a 0x8000
L_04E2:
	call vdp_limpio		;04e2   ; el VDP
	di			;04e5   ; sin interrupciones
	ld hl,0c70dh		;04e6   ; el H.TIMI de antes (0xC70D)...
	ld de,0fd9fh		;04e9   ; ... a H.TIMI
	ld bc,00005h		;04ec   ; 5 bytes
	ldir		;04ef   ; devuelto
	ld sp,0d000h		;04f1   ; la pila
	ld hl,(04002h)		;04f4   ; la entrada de la cabecera
	push hl			;04f7   ; apilada
	jp a_bios_pag0		;04f8   ; la BIOS a la pagina 0 y a ella
vdp_limpio:		; Los ganchos (ram:C11A), sprites fuera (0xD8 en 0x7E00, R#14 = 1) y R#8 sin SPD
	di			;04fb   ; sin interrupciones
	call 0c11ah		;04fc   ; ram:C11A: H.KEYI y H.TIMI a 0xC6E0
	ld a,(0c017h)		;04ff   ; el puerto del VDP
	ld c,a			;0502   ; en C
	inc c			;0503   ; el de los registros
	di			;0504   ; sin interrupciones
	ld a,001h		;0505   ; 1...
	out (c),a		;0507
	ld a,08eh		;0509   ; ... a R#14: el banco de la VRAM
	out (c),a		;050b
	ld a,000h		;050d   ; 0x00...
	out (c),a		;050f
	ld a,07eh		;0511   ; ... y 0x7E (0x40 + 0x3E): escribir en 0x3E00 + 0x4000 = 0x7E00
	out (c),a		;0513
	dec c			;0515   ; el puerto de datos
	ld a,0d8h		;0516   ; 0xD8: la Y que esconde los sprites
	out (c),a		;0518   ; escrita
	inc c			;051a   ; el de los registros
	xor a			;051b   ; 0...
	out (c),a		;051c
	ld a,08eh		;051e   ; ... a R#14
	out (c),a		;0520
	ld a,(0ffe7h)		;0522   ; RG8SAV
	and 0fdh		;0525   ; sin SPD: sprites encendidos
	out (c),a		;0527   ; R#8...
	ld (0ffe7h),a		;0529   ; y en RG8SAV
	ld a,088h		;052c   ; ... = 8
	out (c),a		;052e
	ret			;0530   ; vuelve

; ----------------------------------------------------------------------
; DATOS sin_uso_relee: Codigo que nadie llama: devuelve H.TIMI, lee los 31
;   sectores del programa (0x580) a 0x8000 y copia a 0xC000 un trozo
;   (prog:055E) que lo pasa a 0x0100 y salta alli: arrancar el programa otra
;   vez desde el disco
;   0x0531..0x056c  (59 bytes)
DATA_sin_uso_relee:
	defb 0f3h,021h,00dh,0c7h,011h,09fh,0fdh,001h,005h,000h,0edh,0b0h,011h,000h,080h,00eh	; 0531  .!..............
	defb 01ah,0cdh,07dh,0f3h,011h,080h,005h,021h,000h,01fh,00eh,02fh,0cdh,07dh,0f3h,021h	; 0541  ..}....!.../.}.!
	defb 05eh,005h,011h,000h,0c0h,001h,00eh,000h,0edh,0b0h,0c3h,000h,0c0h,021h,000h,080h	; 0551  ^............!..
	defb 011h,000h,001h,001h,000h,03eh,0edh,0b0h,0c3h,000h,001h	; 0561  .....>.....
