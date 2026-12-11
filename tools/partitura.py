#!/usr/bin/env python3
"""La musica de Gorby no Pipeline (el bloque 2, que se queda en 0x8000) leida con las reglas del motor (prog2, el de
Compile, el mismo que el de Puyo Puyo byte a byte).

LA CABECERA (prog2:1802 con A = 3): 10 palabras que el motor escribe en sus operandos (prog2:17DA): sonidos,
envolventes, vibratos, duraciones, instrumentos PSG, instrumentos FM, ordenes 0xAB y 0xAC, instrumentos del
chip FM y su puesta en marcha (0 = la tabla de fabrica de prog2).

UN SONIDO (prog2:19D5 / 1A15): un byte; 0 = lo que sigue es codigo Z80. Si no: bits 0-6 = cuantos canales y bit 7
= hay version FM aparte: entonces van 2 bytes con el puntero de la version PSG (otro byte de cuenta y sus
canales) y detras la version FM. Por canal: su numero (0-13, prog2:1AB3) y 9 bytes de cabecera (11 en la
version FM: con +09 y +0A), o un 0 que para el canal. +07/08 de la cabecera: donde empieza su musica.

LA MUSICA DE UN CANAL (prog2:0F2A): 0x00-0x7F nota; 0xC0-0xDD instrumento con su nota (prog2:122B); 0xDE-0xFF la
misma nota otra vez. Detras de cada nota, la duracion: 0xDE L, 0xDF-0xEE (tabla), 0xEF g r, 0xF0-0xFF r (tabla
mas r); menos de 0xDE, la de antes (y el byte ya es lo siguiente). Las ordenes 0x80-0xAC: prog2:0F51.

Uso: partitura.py            el recorrido: sonidos, canales y lo que ocupa cada cosa
     partitura.py notas      las lineas D para src/musica.mano
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import disco as D   # noqa: E402

ORG = 0x8000
FIN = 0xA30F              # tras el ultimo 0x82, ceros hasta el final del sector (medido)
NOMBRES_ORDEN = {
    0x80: "salta", 0x81: "repite", 0x82: "fin", 0x83: "vibrato", 0x84: "portamento", 0x85: "si_no_audio",
    0x86: "fin_aviso", 0x87: "volumen", 0x88: "envolvente", 0x89: "transporte", 0x8A: "volumen_mas",
    0x8B: "suena", 0x8C: "nada", 0x8D: "pon", 0x8E: "pon_1c", 0x8F: "ruido", 0x90: "estado", 0x91: "aviso",
    0x92: "ritmo", 0x93: "rampa", 0x94: "barrido", 0x95: "si_rampa", 0x96: "tempo", 0x97: "afina",
    0x98: "canal", 0x99: "ligado", 0x9A: "llama", 0x9B: "vuelve", 0x9C: "tabla", 0x9D: "staccato",
    0x9E: "si_otra_vez", 0x9F: "fundido", 0xA0: "segunda_voz", 0xA1: "si_fm", 0xA2: "si_psg",
    0xA3: "instrumento", 0xA4: "fm_extra", 0xA5: "salta_si_fm", 0xA6: "salta_si_psg", 0xA7: "si_canal",
    0xA8: "salta_canal", 0xA9: "envolvente_psg", 0xAA: "para", 0xAB: "orden_ab", 0xAC: "orden_ac",
}
# ordenes con un parametro de 1 byte y nada mas
UNO = {0x83, 0x84, 0x87, 0x88, 0x89, 0x8A, 0x8B, 0x8E, 0x8F, 0x90, 0x91, 0x92, 0x94, 0x96, 0x97, 0x98, 0x9D,
       0xA3, 0xA4, 0xAA}
SALTOS = {0x85, 0x95, 0x9E, 0xA1, 0xA2}         # orden nn nn: salta o sigue


class Musica:
    def __init__(self, datos):
        self.d = datos
        self.usado = {}          # direccion -> que es
        self.codigo = set()      # entradas de codigo Z80 (sonidos 0)
        self.tablas9c = set()
        self.envolventes = set()
        self.vibratos = set()
        self.avisos = []
        self.pide = set()        # sonidos que pide la orden 0x8B
        self.macros = set()      # 0xC0-0xDD usados
        self.instr = set()       # instrumentos FM (+09 y 0xA3)

    def b(self, a):
        if not ORG <= a < FIN:
            self.avisos.append("lectura fuera: %04X" % a)
            return 0
        return self.d[a - ORG]

    def w(self, a):
        return self.b(a) | self.b(a + 1) << 8

    def marca(self, a, n, que):
        for x in range(a, a + n):
            if ORG <= x < FIN:
                self.usado.setdefault(x, que)

    # ------------------------------------------------------------------ un sonido
    def sonido(self, num, p):
        self.marca(p, 1, "sonido %02X" % num)
        c = self.b(p)
        if c == 0:
            self.codigo.add(p + 1)
            return
        if c & 0x80:
            q = self.w(p + 1)
            self.marca(p + 1, 2, "sonido %02X" % num)
            self.canales(num, p + 3, c & 0x7F, 11, "FM")
            self.marca(q, 1, "sonido %02X" % num)
            cq = self.b(q)
            if cq & 0x7F == 0:
                self.codigo.add(q + 1)
            else:
                self.canales(num, q + 1, cq & 0x7F, 9, "PSG")
        else:
            self.canales(num, p + 1, c, 9, "")

    def canales(self, num, h, n, lc, ver):
        for _ in range(n):
            ch = self.b(h)
            if self.b(h + 1) == 0:
                self.marca(h, 2, "sonido %02X: para el canal %d" % (num, ch))
                h += 2
                continue
            self.marca(h, 1 + lc, "sonido %02X %s canal %d" % (num, ver, ch))
            cab = self.d[h + 1 - ORG:h + 1 + lc - ORG]
            if cab[2] & 0x7F and not (cab[1] & 0x10):
                self.envolventes.add(cab[2])
            if cab[3] & 0x3F:
                self.vibratos.add(cab[3] & 0x3F)
            ptr = cab[7] | cab[8] << 8
            if lc == 11 and cab[9]:
                self.instr.add(cab[9])
            self.pista(num, ptr, "sonido %02X %s canal %d" % (num, ver, ch))
            h += 1 + lc

    # ------------------------------------------------------------------ la musica de un canal
    def duracion(self, a, que):
        x = self.b(a)
        if x < 0xDE:
            return a
        if x == 0xDE or 0xF0 <= x:
            self.marca(a, 2, que)
            return a + 2
        if x == 0xEF:
            self.marca(a, 3, que)
            return a + 3
        self.marca(a, 1, que)
        return a + 1

    def pista(self, num, a, que):
        pend = [a]
        vistos = set()
        while pend:
            a = pend.pop()
            while ORG <= a < FIN and a not in vistos:
                vistos.add(a)
                x = self.b(a)
                if x < 0x80:
                    self.marca(a, 1, que)
                    a = self.duracion(a + 1, que)
                    continue
                if x >= 0xC0:
                    if x < 0xDE:
                        self.macros.add(x - 0xC0)
                        self.marca(a, 1, que)
                        a = self.duracion(a + 1, que)
                    else:
                        a = self.duracion(a, que)
                    continue
                p = self.b(a + 1) if a + 1 < FIN else 0
                if x in UNO:
                    if x == 0x8B:
                        self.pide.add(p)
                    if x == 0xA3:
                        self.instr.add(p)
                    if x == 0x88 and p:
                        self.envolventes.add(p)
                    if x == 0x83 and p & 0x3F:
                        self.vibratos.add(p & 0x3F)
                    self.marca(a, 2, que)
                    a += 2
                elif x in (0x8C, 0x99):
                    self.marca(a, 1, que)
                    a += 1
                elif x in (0x82, 0x86):
                    self.marca(a, 1, que)
                    break
                elif x == 0x80:
                    self.marca(a, 3, que)
                    a = self.w(a + 1)
                elif x in SALTOS:
                    self.marca(a, 3, que)
                    pend.append(self.w(a + 1))
                    a += 3
                elif x in (0x81, 0xA8):
                    self.marca(a, 4, que)
                    pend.append(self.w(a + 2))
                    a += 4
                elif x == 0x9A:
                    self.marca(a, 3, que)
                    pend.append(self.w(a + 1))
                    a += 3
                elif x == 0x9B:
                    self.marca(a, 1, que)
                    break
                elif x == 0x8D:
                    self.marca(a, 3, que)
                    a += 3
                elif x == 0x93:
                    self.marca(a, 3, que)
                    a += 3
                elif x == 0x9C:
                    self.marca(a, 4, que)
                    self.tablas9c.add(self.w(a + 2))
                    a += 4
                elif x == 0x9F:
                    n = 2 if p == 0xFF else 5
                    self.marca(a, n, que)
                    a += n
                elif x == 0xA0:
                    n = 2 if p == 0 else 5
                    self.marca(a, n, que)
                    a += n
                elif x == 0xA9:
                    n = 4 if p else 3
                    if not p:
                        self.envolventes.add(self.b(a + 2))
                    self.marca(a, n, que)
                    a += n
                elif x in (0xA5, 0xA6):
                    self.marca(a, 1, que)
                    pend.append(a + 3)       # la otra version se salta 2 bytes
                    a += 1
                elif x == 0xA7:
                    self.marca(a, 2, que)
                    pend.append(a + 4)
                    a += 2
                else:
                    self.avisos.append("orden %02X en %04X (%s)" % (x, a, que))
                    break

    # ------------------------------------------------------------------ las tablas
    def tabla_pasos(self, tabla, nums, que):
        """Envolventes o vibratos: los pasos hasta la marca que no sigue (0x80, 0x81 n, 0x82)."""
        for n in sorted(nums):
            self.marca(tabla + 2 * n, 2, "%s: puntero %d" % (que, n))
            a = self.w(tabla + 2 * n)
            while ORG <= a < FIN:
                x = self.b(a)
                if x in (0x80, 0x82):
                    self.marca(a, 1, "%s %d" % (que, n))
                    break
                if x == 0x81:
                    self.marca(a, 2, "%s %d" % (que, n))
                    break
                if x in (0x84,):
                    self.marca(a, 2, "%s %d" % (que, n))
                    a += 2
                    continue
                self.marca(a, 1, "%s %d" % (que, n))
                a += 1


def recorre(d=None):
    d = d or D.disco()
    m = Musica(D.bytes_de(d, "d02")[:FIN - ORG])
    m.marca(ORG, 20, "cabecera")
    t = m.w(ORG)
    num = 0
    primero = FIN                # la tabla acaba donde empieza el primer sonido al que apunta
    while t + 2 * num < primero:
        primero = min(primero, m.w(t + 2 * num))
        m.marca(t + 2 * num, 2, "tabla de sonidos")
        m.sonido(num, m.w(t + 2 * num))
        num += 1
    # los instrumentos 0xC0+ que se usan traen su envolvente y su vibrato (prog2:122B)
    for base in (m.w(ORG + 8), m.w(ORG + 10)):
        for n in m.macros:
            e = base + 8 * n
            if m.b(e + 1):
                m.envolventes.add(m.b(e + 1))
            if m.b(e + 2) & 0x3F and not m.b(e + 3) & 0x80:
                m.vibratos.add(m.b(e + 2) & 0x3F)
    m.tabla_pasos(m.w(ORG + 2), m.envolventes, "envolvente")
    m.tabla_pasos(m.w(ORG + 4), m.vibratos, "vibrato")
    return m, num


def tramos(m):
    out = []
    a = ORG
    while a < FIN:
        q = m.usado.get(a)
        b = a
        while b < FIN and m.usado.get(b) == q:
            b += 1
        out.append((a, b, q))
        a = b
    return out


QUE_ES = {
    0x00: "el silencio (el motor lo toca al callar, prog2:0A31)", 0x01: "la musica del titulo (m01:40B5)",
    0x0B: "el juego no la pide", 0x0C: "la fase hecha (m01:5FD3)", 0x0D: "GAME OVER (m01:5EBA)",
    0x0E: "el juego no lo pide", 0x0F: "el juego no lo pide (apunta al 0x0E)",
    0x10: "girar la pareja (m01:538D, 5605)", 0x11: "la pareja se asienta (m01:544C); nombre hecho (m01:61BB)",
    0x12: "el tablero sube una fila (m01:6A30)", 0x13: "el agua llena una casilla (m01:5ADF, 6726)",
    0x14: "mover la pareja a un lado (m01:53BE, 53E0, 5625, 563A); un tramo del mapa (m01:649C); elegir (m01:42C7, 615F, 6174)",
    0x15: "lo de encima cae (m01:5C78)", 0x16: "sale una especial (m01:56BE)",
    0x17: "llega una pareja (m01:52AA), las tres especiales (m01:66B8, 67D0, 68FA), la chica pequena salta y cae al acabarse la partida (m01:5D61, 5DEC), una letra del nombre (m01:619E), los fuegos del final (m01:6637)",
}
for _f in range(1, 10):
    QUE_ES[_f + 1] = "la musica de la fase %d (m01:41AE)" % _f


def lineas_d(m, n):
    """Las lineas D de src/musica.mano: cada tramo del recorrido con lo que es."""
    t = m.w(ORG)
    ptr = [m.w(t + 2 * i) for i in range(n)]
    out = []
    envs, vibs = m.w(ORG + 2), m.w(ORG + 4)

    def nombre(q, a):
        if q is None:
            return None
        if q.startswith("sonido "):
            k = int(q.split()[1].rstrip(":"), 16)
            return "sonido_%02x" % k, "Sonido 0x%02X, %s: cabecera y canales" % (k, QUE_ES.get(k, "?"))
        return q, q
    trs = tramos(m)
    i = 0
    while i < len(trs):
        a, b, q = trs[i]
        nm = nombre(q, a)
        j = i + 1
        while nm and nm[0].startswith("sonido_") and j < len(trs) and nombre(trs[j][2], trs[j][0]) == nm:
            b = trs[j][1]
            j += 1
        out.append((a, b, nm))
        i = j
    return out


def main():
    if sys.argv[1:] == ["notas"]:
        m, n = recorre()
        for a, b, nm in lineas_d(m, n):
            print("%04X %04X %s" % (a, b, nm))
        return
    m, n = recorre()
    print("sonidos:", n, " codigo en:", " ".join("%04X" % c for c in sorted(m.codigo)))
    print("envolventes:", sorted(m.envolventes), " vibratos:", sorted(m.vibratos))
    print("0x8B pide:", sorted(m.pide), " instrumentos 0xC0+:", sorted(m.macros), " FM:", sorted(m.instr))
    print("tablas 0x9C:", " ".join("%04X" % t for t in sorted(m.tablas9c)))
    for a in m.avisos:
        print("AVISO", a)
    libres = 0
    for a, b, q in tramos(m):
        if q is None:
            libres += b - a
            print("  %04X-%04X  (%4d B)  ??" % (a, b, b - a))
    print("sin explicar: %d de %d bytes" % (libres, FIN - ORG))


if __name__ == "__main__":
    main()
