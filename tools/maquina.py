#!/usr/bin/env python3
"""El disquete ejecutado desde el sector de arranque, en una maquina montada aqui.

No es un MSX concreto: es lo justo para que corra el codigo del disco tal cual y se
pueda mirar que hace. Lo que hay:

- SLOTS: slot 0 la BIOS (sus rutinas se atrapan por su direccion, tools/msx2run.py),
  slot 3 la RAM de 64 KB; ninguno expandido (0xFCC1-0xFCC4 a cero). El puerto 0xA8 y
  ENASLT eligen el slot de cada pagina. Opcional: el FM (slot 1) con la firma de su ROM
  ("APRLOPLL" en 0x4018) para que prog:0257 lo encuentre.
- CALSLT (0x001C): cambia la pagina de IX al slot de IY alto, llama y al volver deja
  el slot de antes; si el llamado tira la pila (prog:038F, `ld sp,(C021)`), no vuelve
  y el slot se queda: es lo que hace el juego para poner su RAM en la pagina 0.
- EL DISCO por la BDOS (0xF37D): 0x1A pone el DTA (DE); 0x2F lee H sectores desde DE al
  DTA; 0x30 escribe H sectores desde el DTA en la copia del disco en memoria (el .dsk no
  se toca); 0x0D (reset) y 0x09 (texto) se apuntan. Lecturas y escrituras se apuntan en
  self.lecturas y self.escrituras.
- LA INTERRUPCION: cada POR_CUADRO instrucciones, si estan permitidas y la BIOS esta en
  la pagina 0, va a 0x0038 como en el MSX. Alli hay codigo Z80 de verdad (RUTINA_INT, en
  0x3C00 de la BIOS de aqui) que hace lo que la de la BIOS en el orden de la BIOS: apila
  hl, de, bc, af, los alternativos, iy e ix; llama a H.KEYI (0xFD9A); lee S#0 y, si hubo
  VBLANK, llama a H.TIMI (0xFD9F); desapila y `ei; ret`. Hace falta asi: la
  rutina que m01 pone en H.KEYI (m01:4918) tira la vuelta y desapila ella misma esos
  registros. Con la RAM en la pagina 0 (el motor de sonido hace `di`/`ei` en cada registro
  del PSG, prog2:0E4C) la interrupcion va a 0x0038 de la RAM, donde el entorno de MSX-DOS
  deja un salto a su rutina: esa pone la BIOS en la pagina 0, llama a la 0x0038 de la BIOS
  y al volver deja la RAM. Aqui se hace eso mismo (VUELTA_INT) y se cuentan en int_ram.
- LOS PUERTOS DE SONIDO: PSG (0xA0/0xA1), MSX-MUSIC (0x7C/0x7D) y MSX-AUDIO (0xC0/0xC1):
  cada escritura se apunta con el cuadro en self.sonido = [(cuadro, chip, reg, valor)].
- LO EJECUTADO: con vivo = {}, cada pc se apunta en vivo[modulo] (los de tools/disco.py)
  si el byte de memoria es el del disco en ese modulo: prog y prog2 con la RAM en la
  pagina 0, el modulo del bloque 0xC023 en 0x4000-0x7FFF, ram en 0xC000-0xC20F y, en
  0x8000-0xBFFF, el bloque de datos que se leyo alli (self.dueno). guarda_vivo los escribe
  en src/<modulo>.vivo, que tools/modulos.py toma como entradas.

Uso: m = Maquina(); m.arranca(); m.cuadro(600)
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from msx2run import Msx, ParadaZ80   # noqa: E402
import disco as DISCO                # noqa: E402

RAIZ = os.path.join(AQUI, "..")
SECTOR = 512
RAM, BIOS, FM = 3, 0, 1
BDOS = 0xF37D
VUELTA_INT = 0xFFF6          # la vuelta falsa del envoltorio de la interrupcion del DOS
VUELTA = 0xFFF8              # la direccion de vuelta falsa de CALSLT (se atrapa antes de ejecutarla)
# Con la RAM en la pagina 0 (el entorno de MSX-DOS) estan ahi los saltos a RDSLT, WRSLT,
# CALSLT y ENASLT; el programa del disco empieza en 0x0100 y no los pisa
DOS_ENTRADAS = (0x000C, 0x0014, 0x001C, 0x0024)
INT = 0x3C00
_FIN = 0x1A                               # donde empieza el desapilado dentro de la rutina
RUTINA_INT = bytes([
    0xE5, 0xD5, 0xC5, 0xF5, 0xD9, 0x08, 0xE5, 0xD5, 0xC5, 0xF5, 0xFD, 0xE5, 0xDD, 0xE5,
    0xCD, 0x9A, 0xFD,                                   # call H.KEYI
    0xDB, 0x99, 0xA7, 0xF2, _FIN, INT >> 8,             # in a,(99h); and a; jp p,fin
    0xCD, 0x9F, 0xFD,                                   # call H.TIMI
    0xDD, 0xE1, 0xFD, 0xE1, 0xF1, 0xC1, 0xD1, 0xE1, 0x08, 0xD9, 0xF1, 0xC1, 0xD1, 0xE1,
    0xFB, 0xC9])
assert RUTINA_INT[_FIN] == 0xDD
FIRMA_FM = {0x4018 + i: c for i, c in enumerate(b"APRLOPLL")}


def disco():
    return open(DISCO.DSK, "rb").read()


class Maquina(Msx):
    REGS = ("a", "f", "b", "c", "d", "e", "h", "l", "ix", "iy", "af_", "bc_", "de_", "hl_")
    POR_CUADRO = 8000
    BIOS_BYTES = {0x0006: 0x98, 0x0007: 0x98, 0x002B: 0x11, 0x002C: 0x00, 0x002D: 1}

    def __init__(self, fm=False):
        self.D = disco()
        self.fm = fm
        self.ram = bytearray(0x10000)
        self.slot = [RAM, RAM, RAM, RAM]
        self.lecturas = []
        self.escrituras = []
        self.bdos_otros = []
        self.dueno = {}
        self.vivo = None
        self.iff = 0
        self.esperando = False
        self.reloj = 0
        self.cuadros = 0
        self.dta = 0x0080
        self.calslt = []
        self.int_ram = 0
        self.espias = {}           # pc: [(cuadro, a, vuelta)] cada vez que se pasa por alli (con la RAM en la pagina)
        self.trampas = {}          # pc: f(maquina) -> True si se encarga ella (y deja el pc donde toque)
        self.linea_cuadro = -1
        self.lineas = 0
        self.vueltas = []          # (sp, pagina, slot de antes) de cada CALSLT sin volver
        self.sonido = []
        self.wrslt = []
        super().__init__(bytes(0x8000), msx2=True)
        self.tolera_bios = True
        self.maq.escribe = self._puerto_escribe
        self.maq.lee = self._puerto_lee
        self._vista_todo()
        for a in range(0xFCC1, 0xFCC9):
            self._escribir(a, 0)
        for a in range(0xF341, 0xF345):
            self._escribir(a, RAM)
        for a in (0xFD9A, 0xFD9F, 0xFFCA):
            self._escribir(a, 0xC9)
        self._escribir(0xFB20, 0)                       # sin BIOS extendida: no hay MSX-AUDIO por EXTBIO
        for r, v in ((0, 0x00), (1, 0x60), (8, 0x08), (9, 0x00)):
            self.pon_registro(r, v)

    # ----------------------------------------------------------- memoria
    def pon_banco(self, ventana, banco):
        pass

    def _vista(self, pag):
        a = pag * 0x4000
        if self.slot[pag] == RAM:
            self.mem[a:a + 0x4000] = self.ram[a:a + 0x4000]
        else:
            self.mem[a:a + 0x4000] = bytes(0x4000)
            if pag == 0 and self.slot[0] == BIOS:
                for d, v in self.BIOS_BYTES.items():
                    self.mem[d] = v
                self.mem[0x0038:0x003B] = bytes([0xC3, INT & 255, INT >> 8])
                self.mem[INT:INT + len(RUTINA_INT)] = RUTINA_INT

    def _vista_todo(self):
        for p in range(4):
            self._vista(p)

    def _escribir(self, d, v):
        d &= 0xFFFF
        if self.slot[d >> 14] == RAM:
            self.ram[d] = v & 0xFF
            self.mem[d] = v & 0xFF

    def _puerto_escribe(self, p, v):
        p &= 0xFF
        if p == 0xA8:
            self.slot = [(v >> (2 * i)) & 3 for i in range(4)]
            self._vista_todo()
            return
        if p in (0xA0, 0xA1, 0x7C, 0x7D, 0xC0, 0xC1):
            self.sonido.append((self.cuadros, p, v & 0xFF))
        type(self.maq).escribe(self.maq, p, v)

    def _puerto_lee(self, p):
        p &= 0xFF
        if p == 0xA8:
            return sum(s << (2 * i) for i, s in enumerate(self.slot))
        if p in (0xC0, 0x7C):
            return 0x06 if (p == 0xC0 and self.fm == "audio") else 0xFF
        return type(self.maq).lee(self.maq, p)

    # ----------------------------------------------------------- disco
    def _lee(self, sector, n, dest, pc):
        datos = self.D[sector * SECTOR:(sector + n) * SECTOR]
        for i, x in enumerate(datos):
            self._escribir(dest + i, x)
        self.lecturas.append((sector, n, dest, pc, self.cuadros))
        if dest % SECTOR == 0:
            for i in range(n):
                self.dueno[((dest >> 9) + i) & 127] = sector + i

    def bios(self, pc):
        if pc == 0x0024:                                  # ENASLT
            self.iff = 0
            pag = (self.h >> 6) & 3
            self.slot[pag] = self.a & 3
            self._vista(pag)
            return
        if pc == 0x000C:                                  # RDSLT
            s = self.a & 3
            if s == BIOS:
                self.a = self.BIOS_BYTES.get(self.hl, 0)
            elif s == FM and self.fm:
                self.a = FIRMA_FM.get(self.hl, 0xFF)
            elif s == RAM:
                self.a = self.ram[self.hl]
            else:
                self.a = 0xFF
            return
        if pc == 0x0014:                                  # WRSLT
            self.wrslt.append((self.a, self.hl, self.e))
            if self.a & 3 == RAM:
                self.ram[self.hl] = self.e
                self._vista_todo()
            return
        if pc == 0x0020:                                  # DCOMPR: Z si HL = DE, C si HL < DE
            r = self.hl - self.de
            self.f = (self.f & ~0x41) | (0x40 if r == 0 else 0) | (1 if r < 0 else 0)
            return
        Msx.bios(self, pc)

    def _calslt(self):
        """CALSLT hecho llamada de verdad: el pc ya apunta a 0x001C y en la pila esta la vuelta."""
        slot, ix = (self.iy >> 8) & 3, self.ix
        self.calslt.append((slot, ix))
        pag = ix >> 14
        self.vueltas.append((self.sp, pag, self.slot[pag]))
        self._push(VUELTA)
        self.slot[pag] = slot
        self._vista(pag)
        self.pc = ix

    def _vuelta(self):
        sp = self.sp
        for i in range(len(self.vueltas) - 1, -1, -1):
            if self.vueltas[i][0] == sp:
                _, pag, antes = self.vueltas.pop(i)
                del self.vueltas[i:]
                self.slot[pag] = antes
                self._vista(pag)
                break
        self.pc = self._pop()       # el `ret` ya saco la vuelta falsa: ahora la de verdad

    def bdos(self):
        c = self.c
        if c == 0x1A:
            self.dta = self.de
        elif c == 0x2F:
            self._lee(self.de, self.h, self.dta, self._leer16(self.sp))
            self.a = 0
        elif c == 0x30:
            n = self.h * SECTOR
            datos = bytes(self.mem[(self.dta + i) & 0xFFFF] for i in range(n))
            d = bytearray(self.D)
            d[self.de * SECTOR:self.de * SECTOR + n] = datos
            self.D = bytes(d)
            self.escrituras.append((self.de, self.h, self.dta, self._leer16(self.sp), self.cuadros))
            self.a = 0
        else:
            self.bdos_otros.append((c, self._leer16(self.sp), self.cuadros))
            self.a = 0

    # ----------------------------------------------------------- ejecucion
    def _zona(self, pc):
        """(modulo, desplazamiento en el disco) del pc, o None."""
        M = DISCO.MODULOS
        if self.slot[pc >> 14] != RAM:
            return None
        extra = [n for a, b, n in DISCO.ZONAS_RAM if a <= pc < b]
        if extra:
            m = extra[0]
        elif 0x0100 <= pc < 0x3F00:
            m = "prog" if pc < 0x056C else ("prog2" if pc >= 0x077C else None)
        elif 0x4000 <= pc < 0x8000:
            m = "m%02d" % self.ram[0xC023]
        elif 0xC000 <= pc < 0xC210:
            m = "ram"
        elif 0x8000 <= pc < 0xC000:
            s = self.dueno.get(pc >> 9)
            if s is None:
                return None
            m = "d%02d" % (s // 32)
        else:
            return None
        if m not in M:
            return None
        return m, M[m][0] + pc - M[m][2]

    def _vivo(self, pc):
        z = self._zona(pc)
        if z and self.D[z[1]] == self.mem[pc]:
            self.vivo.setdefault(z[0], set()).add(pc)

    def guarda_vivo(self):
        for m, pcs in self.vivo.items():
            ruta = os.path.join(RAIZ, "src", m + ".vivo")
            viejo = set()
            if os.path.exists(ruta):
                viejo = {int(x, 16) for x in open(ruta, encoding="utf-8").read().split()}
            todo = sorted(viejo | pcs)
            with open(ruta, "w", encoding="utf-8", newline="\n") as f:
                for i in range(0, len(todo), 16):
                    f.write(" ".join("%04X" % x for x in todo[i:i + 16]) + "\n")

    def _una(self):
        if self.vivo is not None:
            self._vivo(self.pc)
        op = self.mem[self.pc]
        if op == 0xF3:
            self.iff = 0
        elif op == 0xFB:
            self.iff = 1
        elif op == 0x76:
            self.esperando = True
            return
        if op & 0xC7 == 0xC7 and self.slot[0] == BIOS:   # rst a la BIOS: como un call
            self._push((self.pc + 1) & 0xFFFF)
            self.pc = op & 0x38
            return
        Msx._una(self)

    def interrupcion(self):
        self.vdp.f = 0x80
        self.cuadros += 1
        self._a_0038()

    def _a_0038(self):
        self.iff = 0
        self._push(self.pc)
        if self.slot[0] != BIOS:
            self.int_ram += 1
            self.vueltas.append((self.sp, 0, self.slot[0]))
            self._push(VUELTA_INT)
            self.slot[0] = BIOS
            self._vista(0)
        self.pc = 0x0038

    def _sub(self, donde):
        self._push(self.pc)
        self._push(0xFFFD)
        self.pc = donde
        n = 0
        while self.pc != 0xFFFD:
            n += 1
            if n > 5_000_000:
                raise ParadaZ80("gancho 0x%04X sin volver (pc=0x%04X)" % (donde, self.pc))
            self._paso(False)
        self.pc = self._pop()

    def _paso(self, con_int=True):
        pc = self.pc
        if con_int:
            self.reloj += 1
            # la de linea (R#0 bit 4, IE1; la linea en R#19): el VBLANK (reloj 0) cae en la
            # linea 212 y la linea L llega ((L - 212) mod 262) / 262 del cuadro despues
            if (self.vdp.r[0] & 0x10 and self.iff and self.linea_cuadro != self.cuadros
                    and self.reloj >= ((self.vdp.r[19] - 212) % 262) * self.POR_CUADRO // 262):
                self.linea_cuadro = self.cuadros
                self.vdp.fh = 1
                self.lineas += 1
                if self.mem[pc] == 0x76:
                    self.pc = (pc + 1) & 0xFFFF
                    self.esperando = False
                self._a_0038()
                return
            if self.reloj >= self.POR_CUADRO or self.esperando:
                if self.iff:
                    self.reloj = 0
                    self.esperando = False
                    if self.mem[pc] == 0x76:
                        self.pc = (pc + 1) & 0xFFFF
                    self.interrupcion()
                    return
                if self.esperando:
                    raise ParadaZ80("halt con di en 0x%04X" % pc)
        if pc in self.espias and self.slot[pc >> 14] == RAM:
            self.espias[pc].append((self.cuadros, self.a, self._leer16(self.sp)))
        if pc in self.trampas and self.slot[pc >> 14] == RAM and self.trampas[pc](self):
            return
        if pc == VUELTA or pc == VUELTA_INT:
            self._vuelta()
            return
        if pc == BDOS and self.slot[3] == RAM:
            self.bdos()
            self.pc = self._pop()
            return
        if ((pc < 0x4000 and self.slot[0] == BIOS and not 0x38 <= pc < 0x3B
             and not INT <= pc < INT + len(RUTINA_INT)) or (pc in DOS_ENTRADAS and self.slot[0] == RAM)):
            if pc == 0x001C:
                self._calslt()
                return
            self.bios(pc)
            self.pc = self._pop()
            return
        self._una()

    def arranca(self):
        """Lo que hace la ROM del disco: el sector 0 en 0xC000 y la llamada a 0xC01E con el
        acarreo puesto (el entorno de MSX-DOS: la RAM en las cuatro paginas)."""
        self._lee(0, 1, 0xC000, 0)
        self.sp = 0xF380
        self._push(0xFFFE)
        self.f |= 1
        self.pc = 0xC01E

    def cuadro(self, n=1, tope=2_000_000):
        fin = self.cuadros + n
        k = 0
        ultimo = self.cuadros
        while self.cuadros < fin:
            k += 1
            if self.cuadros != ultimo:
                ultimo, k = self.cuadros, 0
            if k > tope:
                raise ParadaZ80("sin interrupciones (pc=0x%04X)" % self.pc)
            self._paso()


if __name__ == "__main__":
    m = Maquina(fm=len(sys.argv) > 2 and sys.argv[2])
    m.arranca()
    n = int(sys.argv[1]) if len(sys.argv) > 1 else 300
    try:
        m.cuadro(n)
    except ParadaZ80 as e:
        print("PARADA:", e)
    print("cuadros", m.cuadros, "pc %04X" % m.pc, "slots", m.slot)
    for x in m.lecturas:
        print("sector %4d x%3d -> %04X  (desde %04X, cuadro %d)" % x)
    print("BDOS otros", m.bdos_otros[:20])
    print("BIOS rara", sorted(set(m.bios_rara))[:30])
    print("CALSLT", sorted(set(m.calslt))[:20])
    print("sonido", len(m.sonido), "interrupciones con la RAM en la pagina 0", m.int_ram)
