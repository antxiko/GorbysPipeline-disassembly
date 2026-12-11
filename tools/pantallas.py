#!/usr/bin/env python3
"""Las pantallas del juego montadas con codigo propio: la VRAM que dejan los volcados del disco (tools/graficos.py) y,
encima, las ordenes del VDP que mandan las rutinas de m01, pasadas a Python una a una (cada funcion dice cual).

Las ordenes: 14 bytes de m01 (SX, SY, DX, DY, NX, NY de 16 bits, color y argumento) a 0xD411 y la orden en el
15 (m01:4617); aqui `Ordenes` hace lo mismo y tools/vdp.py las ejecuta.

Uso: pantallas.py      escribe en work/graficos/ las pantallas (1:1 y x2)
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import disco as D  # noqa: E402
import graficos as G  # noqa: E402
from vdp import Vdp  # noqa: E402

HMMM, HMMV, YMMM = 0xD0, 0xC0, 0xE0
_M01 = None


def m01(a, n=1):
    global _M01
    if _M01 is None:
        _M01 = D.bytes_de(D.disco(), "m01")
    return _M01[a - 0x4000:a - 0x4000 + n]


class Ordenes:
    """0xD411-0xD41F: los parametros de la orden en curso, y el VDP que las hace."""

    def __init__(self, vram=None):
        if vram is None:
            vram, _ = G.vram()
        self.vdp = Vdp(bytearray(vram))
        self.p = bytearray(15)

    @property
    def vram(self):
        return self.vdp.vram

    def carga(self, dir_):                # ld hl,dir / ld de,0D411h / ld bc,14 / ldir
        self.p[0:14] = m01(dir_, 14)

    def pon(self, cual, valor, dos=False):
        """Un parametro: 0 SX, 2 SY, 4 DX, 6 DY, 8 NX, 10 NY (16 bits si dos, si no solo el byte bajo)."""
        self.p[cual] = valor & 255
        if dos:
            self.p[cual + 1] = (valor >> 8) & 255

    def lee(self, cual):
        return self.p[cual]

    def lanza(self, orden):               # m01:4617
        self.p[14] = orden
        self.vdp.orden(bytes(self.p))


# ---------------------------------------------------------------------------------------------- la tabla de records
RECORDS_FABRICA = 0x43DE        # 60 bytes que m01:4022 copia a 0xC81F


def cifras_bcd(o, bcd):
    """m01:6315: los bytes BCD en DX, DX + 8...; los ceros de delante no se pintan pero ocupan su sitio."""
    hubo = False
    for b in bcd:
        for c in (b >> 4, b & 15):
            if c or hubo:
                hubo = True
                o.pon(0, 0x50 + 8 * c)
                o.lanza(HMMM)
            o.pon(4, o.lee(4) + 8)


def dos_cifras(o, a):
    """m01:6279: las decenas (sin cero delante) y las unidades, de A en BCD."""
    if a >> 4:
        o.pon(0, 0x50 + 8 * (a >> 4))
        o.lanza(HMMM)
    o.pon(0, 0x50 + 8 * (a & 15))
    o.pon(4, o.lee(4) + 8)
    o.lanza(HMMM)


def una_cifra(o, a):                      # m01:62BD
    o.pon(0, 0x50 + 8 * (a & 15))
    o.lanza(HMMM)


def escribe_nombre(o, letras, columna, fila):   # m01:4329
    o.carga(0x4360)
    o.pon(4, columna)
    o.pon(6, fila)
    for c in letras:
        o.pon(0, (c * 8) & 0xF8)
        o.lanza(HMMM)
        o.pon(4, o.lee(4) + 8)


def tabla_records(recs=None, marca=0):
    """m01:41FE con los records de 60 bytes como en 0xC81F (de fabrica si no se dan) y la marca del nivel 0-3."""
    recs = recs or m01(RECORDS_FABRICA, 60)
    o = Ordenes()
    fila = 0x30
    for k in range(5):                    # los puntos, 4 bytes BCD
        o.carga(0x4305)
        o.pon(6, 0x0300 | fila, True)
        cifras_bcd(o, recs[4 * k:4 * k + 4])
        fila += 0x10
    for k in range(5):                    # sus nombres en la columna 0x74
        escribe_nombre(o, recs[0x14 + 3 * k:0x17 + 3 * k], 0x74, 0x30 + 0x10 * k)
    fila = 0x30
    for k in range(5):                    # nivel (dos cifras) y fase (una, en la columna 0xB8)
        o.carga(0x4313)
        o.pon(6, 0x0300 | fila, True)
        dos_cifras(o, recs[0x23 + 2 * k])
        o.pon(4, 0xB8)
        una_cifra(o, recs[0x24 + 2 * k])
        fila += 0x10
    for k in range(5):                    # sus nombres en la columna 0xCC
        escribe_nombre(o, recs[0x2D + 3 * k:0x30 + 3 * k], 0xCC, 0x30 + 0x10 * k)
    o.carga(0x4394)                       # m01:436E: la marca del nivel elegido
    x, y = m01(0x43A2 + 2 * marca, 2)
    o.pon(4, x)
    o.pon(6, y)
    o.lanza(HMMM)
    return o


def imagen(vram, pagina, paleta, alto=192):
    return G.imagen(vram, pagina, G.paleta_m01(paleta), alto)


def guarda(im, nombre):
    from PIL import Image
    sal = os.path.join(D.RAIZ, "work", "graficos")
    os.makedirs(sal, exist_ok=True)
    im.save(os.path.join(sal, nombre + ".png"))
    im.resize((im.width * 2, im.height * 2), Image.NEAREST).save(os.path.join(sal, nombre + "_x2.png"))


# ---------------------------------------------------------------------------------------------- la partida
def orden_hl(o, dir_):                    # m01:460D: los 15 bytes de dir_ (con la orden) y la lanza
    o.p[0:15] = m01(dir_, 15)
    o.vdp.orden(bytes(o.p))


def caja_marcador(o):                     # m01:667F: dos HMMV con 0xFF
    orden_hl(o, 0x668B)
    orden_hl(o, 0x669A)


def pon_tablero(fase):
    """m01:57C1: el tablero vacio de m01:57F5 con las bocas de la fase (m01:41B2): (tablero, salidas)."""
    t = bytearray(m01(0x57F5, 256))
    hi, lo = m01(0x41B2 + 4 * (fase - 1) + 1, 2)
    salidas = hi << 8 | lo
    for base, valor in ((0x20, 0x0A), (0x2B, 9)):
        s = salidas
        for k in range(12):
            if s & 0x8000:
                t[base + 16 * k] = valor
            s = (s << 1) & 0xFFFF
    return t, salidas


def pinta_casilla(o, casilla, pieza):     # m01:58F5
    o.pon(0, (pieza & 0x0F) * 16, True)
    o.pon(2, 0x300 + 0xE0 + (pieza & 0xF0), True)
    o.pon(4, 0x64 + (casilla & 15) * 12, True)
    o.pon(6, 8 + (casilla >> 4) * 12, True)
    o.pon(8, 12, True)
    o.pon(10, 12, True)
    o.p[13] = 0
    o.lanza(HMMM)


def pinta_tablero(o, t):                  # m01:5948: filas 0-13, columnas 1-10
    for f in range(14):
        for c in range(1, 11):
            pinta_casilla(o, 16 * f + c, t[16 * f + c])


def pinta_derecha(o, t, agua=0xDB):       # m01:5962: columna 11 (y 12), filas 2-13
    for k in range(12):
        c = 0x2B + 16 * k
        if t[c] == 0x0F:
            d = 8
        elif c - agua >= 0:
            d = 0x0A
        else:
            d = 9
        pinta_casilla(o, c, d)
        pinta_casilla(o, c + 1, d)


def pinta_izquierda(o, t):                # m01:59B2: columna 0
    for k in range(12):
        c = 0x20 + 16 * k
        pinta_casilla(o, c, 8 if t[c] == 0x0F else 9)


def chica_postura(o, a):                  # m01:5FA3
    o.carga(0x5FBA)
    o.pon(0, (-a) & 0x50)
    o.lanza(HMMM)


LETRAS_CARTEL = 0x4DA7


def cartel(o, dir_texto):                 # m01:4D43: dos lineas de 10 letras
    for k in range(5):                    # m01:4CD9: el fondo
        orden_hl(o, 0x4CF8 + 15 * k)
    o.carga(0x4D99)
    texto = m01(dir_texto, 20)
    i = 0
    while True:
        while True:
            letra = m01(LETRAS_CARTEL + texto[i])[0]
            if letra != 0xFF:
                o.pon(0, (letra << 3) & 0xF8)
                o.pon(2, ((letra >> 1) & 0x30) | 0xC0)
                o.lanza(HMMM)
            i += 1
            o.pon(4, o.lee(4) + 8)
            if o.lee(4) == 0xD4:
                break
        if o.lee(6) != 0x42:
            return
        o.pon(6, 0x5E)
        o.pon(4, 0x84)


def marcador(o, fase, nivel, tuberias, puntos):
    """m01:62AF, 626B, 62DB, 6307: STAGE, LEVEL, PIPES y SCORE (fase, nivel y tuberias en BCD como el juego)."""
    o.carga(0x62CD)
    una_cifra(o, fase)
    o.carga(0x62A1)
    dos_cifras(o, nivel)
    o.carga(0x62F9)
    una_cifra(o, tuberias)
    o.carga(0x635D)
    cifras_bcd(o, puntos)


def monta_fase(fase=1, nivel=1, puntos=b"\0\0\0\0", o=None, cartel_de=0x4E1D):
    """m01:4119 hasta el cartel y el marcador (lo que se ve con GET READY): devuelve (ordenes, tablero)."""
    o = o or Ordenes()
    t, _ = pon_tablero(fase)
    pinta_tablero(o, t)
    pinta_derecha(o, t)
    pinta_izquierda(o, t)
    chica_postura(o, 0)
    if cartel_de:
        cartel(o, cartel_de)
    tuberias = m01(0x41D6 + 4 * (nivel - 1) + 1)[0]
    marcador(o, fase, nivel, tuberias, puntos)
    return o, t

# ---------------------------------------------------------------------------------------------- el mapa
LISTA_TRAMOS = 0x6561


def tramos(fase):
    """m01:6561: las casillas (x, y) de cada fase."""
    l = m01(LISTA_TRAMOS, 0x62)
    out, f = [], []
    for i in range(0, len(l), 2):
        if (l[i], l[i + 1]) == (0, 0):
            out.append(f)
            f = []
        else:
            f.append((l[i], l[i + 1]))
    return out


def mapa(fase, o=None, hasta=None):
    """m01:6461 tras la fase `fase`: los tramos de las anteriores (m01:652F) y los suyos (m01:6487), cada uno con su
    dibujo de 8 x 8 de la pagina 3 (desde la linea 192, 8 a la derecha cada vez); `hasta` corta los de la fase."""
    o = o or Ordenes()
    o.carga(0x65C3)
    lista = [t for f in tramos(None)[:fase] for t in f]
    if hasta is not None:
        lista = lista[:len(lista) - len(tramos(None)[fase - 1]) + hasta]
    for x, y in lista:
        o.pon(4, x)
        o.pon(6, y)
        o.lanza(HMMM)
        sx = (o.lee(0) + 8) & 255
        o.pon(0, sx)
        if sx == 0:
            o.pon(2, o.lee(2) + 8)
    return o

# ---------------------------------------------------------------------------------------------- las hojas
def hojas():
    """Lo que dejan los volcados, cada trozo con la paleta con la que se ve: {nombre: imagen}."""
    from PIL import Image
    out = {}
    v, _ = G.vram(hasta=1)                # solo el bloque 9: los creditos
    out["creditos"] = imagen(v, 0, 0x4F0A)
    v, _ = G.vram()
    out["titulo"] = imagen(v, 1, 0x4EAA)
    out["mapa"] = imagen(v, 2, 0x4ECA)
    out["partida_fondo"] = imagen(v, 0, 0x4EEA)
    out["records_fondo"] = imagen(v, 3, 0x4EEA)
    abajo = lambda p, pal, a, b: G.imagen(v, p, G.paleta_m01(pal), 256).crop((0, a, 256, b))
    out["bloque7_chica"] = abajo(1, 0x4EEA, 192, 256)
    out["bloque7_letras"] = abajo(2, 0x4EEA, 192, 224)
    out["bloque7_mapa_limpio"] = abajo(2, 0x4ECA, 240, 256)
    out["bloque7_tramos"] = abajo(3, 0x4ECA, 192, 208)
    out["bloque7_chica_pequena"] = abajo(3, 0x4EEA, 208, 224)
    out["bloque7_casillas"] = abajo(3, 0x4EEA, 224, 256)
    return out


def casillas():
    """Las casillas del tablero (m01:58F5): 12 x 12 de la pagina 3, linea 0x3E0 (sin agua) y 0x3F0 (con agua),
    columna pieza x 16; 0 vacia, 1-4 codos, 5-6 rectos, 7 bloque, 8 pared, 9 boca, 0x0A boca con agua."""
    from PIL import Image
    v, _ = G.vram()
    p = G.imagen(v, 3, G.paleta_m01(0x4EEA), 256)
    im = Image.new("RGB", (11 * 14, 2 * 14), (24, 24, 32))
    for fila, y in enumerate((224, 240)):
        for k in range(11):
            im.paste(p.crop((16 * k, y, 16 * k + 12, y + 12)), (14 * k + 1, 14 * fila + 1))
    return im


if __name__ == "__main__":
    o = tabla_records()
    guarda(imagen(o.vram, 3, 0x4EEA), "records")
    o, _ = monta_fase(1, 1)
    guarda(imagen(o.vram, 0, 0x4EEA), "get_ready")
    for f in range(1, 10):
        guarda(imagen(mapa(f).vram, 2, 0x4ECA), "mapa_%d" % f)
    for n, im in hojas().items():
        guarda(im, n)
    guarda(casillas(), "casillas")
    print("records, get_ready, mapa_1-9, hojas, casillas")
