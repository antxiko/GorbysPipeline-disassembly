; ==========================================================================
; Gorby no Pipeline Daisakusen - Compile (1991) - MSX2 - disquete de 720 KB - modulo ram
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c000


; ======================================================================
; CODIGO 0xc000..0xc00f  (15 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  Las rutinas en RAM (la centralita)  =====
; prog:0165 copia prog:056C-077B aqui, a la pagina 3, que nunca cambia: desde aqui se cambia la pagina 0 entre
; la BIOS y el programa y se cargan los modulos. Los modulos (en 0x4000, con la BIOS en la pagina 0) solo
; hablan con el programa por esta tabla.
; ----------------------------------------------------------------------
r_reinicia:		; Empieza de cero: el programa a la pagina 0, los ganchos de antes y prog:0145
	jp reinicia		;c000   ; a ram:C0F9
r_vuelve:		; El programa a la pagina 0, los ganchos y prog:015D (de nuevo el primer modulo)
	jp vuelve_primero		;c003   ; a ram:C132
r_modulo:		; CAMBIA DE MODULO: A = bloque relativo al de ahora (0xC023); lo carga en 0x4000 y salta alli
	jp modulo		;c006   ; a ram:C13B
r_datos:		; Carga el bloque de datos A (relativo a 0xC023) en 0x8000 y vuelve con la BIOS en la pagina 0
	jp datos		;c009   ; a ram:C14F
r_programa:		; La RAM del programa a la pagina 0 (para llamar a la API de prog:0115-0142)
	jp programa		;c00c   ; a ram:C168

; ----------------------------------------------------------------------
; DATOS variables_ram: Las variables del cargador: 0xC016-17 puertos del VDP,
;   0xC018 slot de la RAM, 0xC019 RAM y BIOS en el mismo slot, 0xC01A-1C
;   subslot, 0xC020 pagina 0 = BIOS, 0xC021 sector / pila, 0xC023 bloque de
;   ahora
;   0xc00f..0xc03f  (48 bytes)
DATA_variables_ram:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c00f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c01f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c02f  ................

; ======================================================================
; CODIGO 0xc03f..0xc045  (6 bytes)
; ======================================================================


r_silencio:		; Al PSG los 11 primeros registros de la tabla prog:0761 (ram:C200); nadie la llama
	jp silencio		;c03f   ; a ram:C200
r_calslt:		; Llamada entre slots (como CALSLT, 0x001C) a IX en el slot IY; con RAM y BIOS en slots distintos la hace a mano con el subslot (ram:C1B0)
	jp calslt		;c042   ; a ram:C1A5

; ----------------------------------------------------------------------
; DATOS hueco_ram: nop de relleno
;   0xc045..0xc0f8  (179 bytes)
DATA_hueco_ram:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c045  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c055  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c065  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c075  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c085  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c095  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0a5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0b5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0c5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0d5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0e5  ................
	defb 000h,000h,000h	; c0f5

; ----------------------------------------------------------------------
; DATOS marca_ram: 0xFF suelto entre el hueco y el codigo
;   0xc0f8..0xc0f9  (1 bytes)
DATA_marca_ram:
	defb 0ffh	; c0f8

; ======================================================================
; CODIGO 0xc0f9..0xc1f5  (252 bytes)
; ======================================================================


reinicia:		; El programa a la pagina 0, los ganchos del juego y otra vez desde prog:0145
	call r_programa		;c0f9   ; el programa a la pagina 0
	call pon_ganchos_juego		;c0fc   ; los ganchos del juego
	jp 00145h		;c0ff   ; al principio del programa
guarda_ganchos:		; H.KEYI y H.TIMI (0xFD9A, 10 bytes) a 0xC6F0
	ld hl,0fd9ah		;c102   ; desde H.KEYI
	ld de,0c6f0h		;c105   ; a 0xC6F0
	ld bc,0000ah		;c108   ; 10 bytes: H.KEYI y H.TIMI
	ldir		;c10b   ; copiados (y sigue)
pon_ganchos_juego:		; Los ganchos de 0xC6E0 a 0xFD9A
	di			;c10d   ; sin interrupciones
	ld hl,0c6e0h		;c10e   ; los del juego
	ld de,0fd9ah		;c111   ; a H.KEYI
	ld bc,0000ah		;c114   ; 10 bytes
	ldir		;c117   ; copiados
	ret			;c119   ; vuelve
copia_ganchos:		; 0xFD9A (10 bytes) a 0xC6E0
	ld hl,0fd9ah		;c11a   ; H.KEYI
	ld de,0c6e0h		;c11d   ; a 0xC6E0
	ld bc,0000ah		;c120   ; 10 bytes
	ldir		;c123   ; copiados
	ret			;c125   ; vuelve
repon_ganchos:		; Los ganchos guardados (0xC6F0) a 0xFD9A
	ld hl,0c6f0h		;c126   ; los guardados
	ld de,0fd9ah		;c129   ; a H.KEYI
	ld bc,0000ah		;c12c   ; 10 bytes
	ldir		;c12f   ; copiados
	ret			;c131   ; vuelve
vuelve_primero:		; El programa a la pagina 0, los ganchos del juego y prog:015D
	call r_programa		;c132   ; el programa a la pagina 0
	call pon_ganchos_juego		;c135   ; los ganchos del juego
	jp 0015dh		;c138   ; a prog:015D
modulo:		; El bloque A (relativo) como modulo: con el programa, guarda los ganchos, lo lee (prog:041C) a 0x4000, la BIOS a la pagina 0 y salta a 0x4000
	push af			;c13b   ; el bloque
	call r_programa		;c13c   ; el programa a la pagina 0
	call guarda_ganchos		;c13f   ; guarda los ganchos
	pop af			;c142   ; el bloque
	call 0041ch		;c143   ; lo lee a 0x4000 (prog:041C)
	call 00398h		;c146   ; la BIOS a la pagina 0
	call repon_ganchos		;c149   ; los ganchos de antes
	jp 04000h		;c14c   ; al modulo
datos:		; El bloque A (relativo) a 0x8000 (prog:0441) y vuelve con la BIOS en la pagina 0
	push af			;c14f   ; el bloque
	call r_programa		;c150   ; el programa a la pagina 0
	call guarda_ganchos		;c153   ; guarda los ganchos
	pop af			;c156   ; el bloque
	call 00441h		;c157   ; lo lee a 0x8000 (prog:0441)
	call 00398h		;c15a   ; la BIOS a la pagina 0
	jp repon_ganchos		;c15d   ; los ganchos de antes y vuelve
pon_a8:		; out (c),a y vuelve: el slot primario (prog:0398)
	out (c),a		;c160   ; el slot primario
	ret			;c162   ; vuelve
pon_ffff:		; El subslot: (hl) y 0xFFFF
	ld (hl),a			;c163   ; la copia del subslot
	ld (0ffffh),a		;c164   ; y el registro del subslot
	ret			;c167   ; vuelve
programa:		; CALSLT a prog:038F en el slot de la RAM: alli `ld sp,(C021)` tira el marco de la llamada y se queda la RAM en la pagina 0
	di			;c168   ; sin interrupciones
	ld (0c021h),sp		;c169   ; la pila de ahora, para prog:038F
	ld a,(0c018h)		;c16d   ; el slot de la RAM
	push af			;c170   ; A (el slot) a IY...
	pop iy		;c171   ; ... IY alto = el slot, como pide CALSLT
	ld ix,0038fh		;c173   ; prog:038F
	jp r_calslt		;c177   ; la llamada entre slots
puertos_vdp:		; Con la BIOS en la pagina 0 lee sus puertos del VDP (0x0006) y los guarda en 0xC016
	call 00398h		;c17a   ; la BIOS a la pagina 0
	ld hl,(00006h)		;c17d   ; la palabra 0x0006 de la BIOS: los puertos del VDP
	ld (0c016h),hl		;c180   ; a 0xC016
	jp r_programa		;c183   ; el programa otra vez
lee_bloque:		; Lee el bloque del sector 0xC021 en 0x8000 con la BIOS (para la BDOS) y vuelve al programa
	call 00398h		;c186   ; la BIOS a la pagina 0
	ld c,01ah		;c189   ; BDOS 0x1A
	ld de,08000h		;c18b   ; a 0x8000
	call 0f37dh		;c18e   ; por la entrada del DOS
	ld de,(0c021h)		;c191   ; el sector
	ld hl,02000h		;c195   ; H = 0x20 sectores (16 KB), L = 0: la unidad A
	ld c,02fh		;c198   ; BDOS 0x2F: leer sectores
	call 0f37dh		;c19a   ; leidos
	ld c,00dh		;c19d   ; BDOS 0x0D: vacia los buferes del disco
	call 0f37dh		;c19f   ; hecho
	jp r_programa		;c1a2   ; el programa otra vez
calslt:		; Llamada entre slots a IX en el slot IY: con la RAM y la BIOS en el mismo slot, la CALSLT de la BIOS; si no, a mano (cambia el subslot en 0xFFFF y SLTTBL y apila como volver)
	push af			;c1a5   ; A
	ld a,(0c019h)		;c1a6   ; 0xC019: RAM y BIOS en slots distintos
	or a			;c1a9   ; 0?
	jr nz,L_C1B0		;c1aa   ; no: a mano
	pop af			;c1ac   ; A
	jp 0001ch		;c1ad   ; BIOS CALSLT - Executes inter-slot call | la de la BIOS
L_C1B0:
	push iy		;c1b0   ; el slot de destino
	pop af			;c1b2   ; en A
	push bc			;c1b3   ; los registros
	push de			;c1b4
	push hl			;c1b5
	ld d,a			;c1b6   ; D: el slot
	and 003h		;c1b7   ; el primario
	ld c,a			;c1b9   ; BC
	ld b,000h		;c1ba
	ld hl,0fcc5h		;c1bc   ; SLTTBL (0xFCC5) + el primario
	add hl,bc			;c1bf
	ld (0c01ah),hl		;c1c0   ; 0xC01A: donde esta su subslot
	ld a,(hl)			;c1c3   ; el subslot de ahora
	ld (0c01ch),a		;c1c4   ; 0xC01C: guardado
	and 0fch		;c1c7   ; sin los bits de la pagina 0
	ld e,a			;c1c9   ; en E
	ld a,d			;c1ca   ; el slot
	rrca			;c1cb
	rrca			;c1cc
	and 003h		;c1cd   ; el secundario (bits 2-3)
	or e			;c1cf   ; en la pagina 0
	ld (hl),a			;c1d0   ; a SLTTBL
	ld (0ffffh),a		;c1d1   ; y al registro del subslot
	pop hl			;c1d4
	pop de			;c1d5
	pop bc			;c1d6
	pop af			;c1d7   ; los registros de antes
	ld iy,(0c01ah)		;c1d8   ; se apilan: donde va el subslot...
	push iy		;c1dc
	ld iy,(0c01ch)		;c1de   ; ... y su valor de antes...
	push iy		;c1e2
	ld iy,calslt_vuelve		;c1e4   ; ... la vuelta (ram:C1ED)...
	push iy		;c1e8
	push ix		;c1ea   ; ... y IX
	ret			;c1ec   ; salta a IX; al volver, ram:C1ED
calslt_vuelve:		; Al volver de la llamada a mano: el subslot de antes otra vez (en SLTTBL y en 0xFFFF)
	pop de			;c1ed   ; DE: su valor de antes
	pop hl			;c1ee   ; HL: donde va
	ld a,e			;c1ef   ; el valor
	ld (hl),a			;c1f0   ; a SLTTBL
	ld (0ffffh),a		;c1f1   ; y al registro del subslot
	ret			;c1f4   ; vuelve a quien llamo

; ----------------------------------------------------------------------
; DATOS psg_cero: 11 ceros: los registros 0-10 del PSG para ram:C200 (es
;   prog:0761: alli lo lee)
;   0xc1f5..0xc200  (11 bytes)
DATA_psg_cero:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c1f5  ...........

; ======================================================================
; CODIGO 0xc200..0xc210  (16 bytes)
; ======================================================================


silencio:		; Los registros 0-10 del PSG a lo de prog:0761 (ceros). Ojo: la vuelta del bucle es jp nz,0x0770, en la pagina 0: solo funciona con el programa alli, donde esta la misma rutina (prog:076C)
	ld hl,00761h		;c200   ; la tabla, en prog:0761
	sub a			;c203   ; A = 0: el registro 0
	ld e,(hl)			;c204   ; el valor
	call 00093h		;c205   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	inc hl			;c208   ; el siguiente
	inc a			;c209   ; el registro siguiente
	cp 00bh		;c20a   ; hasta el 10
	jp nz,00770h		;c20c   ; la vuelta, a la copia de prog:0770 (= ram:C204)
	ret			;c20f   ; vuelve
