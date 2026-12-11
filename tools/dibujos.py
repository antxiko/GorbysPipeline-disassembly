#!/usr/bin/env python3
"""Los 55 dibujos hechos de sprites (m01:4F2A, m01:4BDD), montados desde el disco con las reglas del VDP (tools/vdp.py).

Cada dibujo es una lista de sprites de 16 x 16 (dy, dx, numero, color; 0x80 acaba) y el color va igual en las 16
lineas (m01:4C0A); con el bit 6 (CC) el sprite se suma con OR al anterior. Los patrones estan en 0x7000 (R6 = 0x0E,
la linea 0xE0 de la pagina 0) y el juego los rehace copiando lineas enteras (YMMM, m01:5A69) de una reserva:

  - partida (m01:65EF): las lineas 0xC0-0xCF (0x6000, el bloque 8) a 0xE0-0xEF: los patrones 0-63
  - el grifo (m01:5A53): la linea 0xE6 (patrones 24-27) desde 0xDB, 0xDA, 0xDF o 0xD9 segun la direccion (m01:5A65)
  - la especial (m01:56DB): la 0xE7 (patrones 28-31) desde la 0xD0 o la 0xD1 (bit 1 de cual)
  - la visita (m01:5F14): las 0xEE-0xEF (patrones 56-63) desde 0xD7, 0xD3 o 0xD5 (m01:5F2E)
  - el final (m01:65F8): las lineas 224-239 de la pagina 2 (el bloque 7) a 0xE0-0xEF

Uso: dibujos.py      escribe work/graficos/dibujos.png (1:1) y dibujos_x2.png
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import disco as D  # noqa: E402
import graficos as G  # noqa: E402
from vdp import Vdp  # noqa: E402

PAT, ATR, COL = 0x7000, 0x7E00, 0x7C00
REG = [0x06, 0x62, 0x1F, 0x00, 0x00, 0xFF, 0x0E] + [0] * 17     # los de la partida (tools/foto.py, cuadro 900)
GRIFO = {0: 0xDB, 1: 0xDA, 2: 0xDF, 3: 0xD9}                    # m01:5A65, por direccion: arriba, derecha, abajo, izquierda
VISITA = {0x29: 0xD7, 0x2B: 0xD3, 0x2D: 0xD5}                   # m01:5F2E: la linea de cada una


def m01():
    return D.bytes_de(D.disco(), "m01")


def listas():
    """Los 55 dibujos: [(dy, dx, numero, color)] de m01:4F2A."""
    m = m01()
    r = lambda a: m[a - 0x4000]
    out = []
    for k in range(55):
        a = r(0x4F2A + 2 * k) | r(0x4F2B + 2 * k) << 8
        s = []
        while r(a) != 0x80:
            s.append(((r(a) ^ 0x80) - 0x80, (r(a + 1) ^ 0x80) - 0x80, r(a + 2), r(a + 3)))
            a += 4
        out.append(s)
    return out


def vram_partida(copias=()):
    """La VRAM con la reserva en 0x6000 y la tabla de patrones como la deja m01:65EF, con las copias de lineas
    (desde, a, cuantas) que se pidan encima."""
    v, _ = G.vram()
    v = bytearray(v)
    v[0x7000:0x7800] = v[0x6000:0x6800]
    for a, b, n in copias:
        v[b * 128:(b + n) * 128] = v[a * 128:(a + n) * 128]
    return v


def vram_final():
    v, _ = G.vram()
    v = bytearray(v)
    v[0x7000:0x7800] = v[0x10000 + 224 * 128:0x10000 + 240 * 128]
    return v


def estado(k):
    """(vram, paleta) con la que el juego enseña el dibujo k."""
    if 0x21 <= k <= 0x28:
        return vram_partida([(GRIFO[(k - 0x21) // 2], 0xE6, 1)]), 0x4EEA
    if 0x29 <= k <= 0x2E:
        return vram_partida([(VISITA[0x29 + (k - 0x29) // 2 * 2], 0xEE, 2)]), 0x4EEA
    if k in (0x2F, 0x30, 0x33):
        return vram_partida([(0xD0, 0xE7, 1)]), 0x4EEA
    if k in (0x31, 0x32):
        return vram_partida([(0xD1, 0xE7, 1)]), 0x4EEA
    if k >= 0x34:
        return vram_final(), 0x4ECA
    return vram_partida(), 0x4EEA


def monta(k, lado=80):
    """El dibujo k en un cuadro de lado x lado con su origen (B, C de m01:4BDD) en el centro."""
    from PIL import Image
    v, pal = estado(k)
    vd = Vdp(v)
    for a in range(0x0000, 0x6000):            # el fondo: color 0 (transparente) en la pagina 0
        vd.vram[a] = 0
    o = lado // 2
    s = listas()[k]
    for i, (dy, dx, n, c) in enumerate(s):
        vd.vram[ATR + 4 * i:ATR + 4 * i + 4] = bytes([(100 + dy - 1) & 255, (100 + dx) & 255, n, 0])
        vd.vram[COL + 16 * i:COL + 16 * i + 16] = bytes([c]) * 16
    vd.vram[ATR + 4 * len(s)] = 216
    paleta = G.paleta_m01(pal)
    rgb = [tuple(x * 255 // 7 for x in c) for c in paleta]
    ind = vd.indices(REG, 212)
    im = Image.new("RGBA", (lado, lado), (0, 0, 0, 0))
    px = im.load()
    for y in range(lado):
        for x in range(lado):
            c = ind[256 * (100 - o + y) + 100 - o + x]
            if c:
                px[x, y] = rgb[c] + (255,)
    return im


def hoja(lado=80, por_fila=11):
    from PIL import Image, ImageDraw
    n = 55
    filas = (n + por_fila - 1) // por_fila
    im = Image.new("RGB", (por_fila * lado, filas * (lado + 10)), (24, 24, 32))
    dr = ImageDraw.Draw(im)
    for k in range(n):
        x, y = (k % por_fila) * lado, (k // por_fila) * (lado + 10)
        d = monta(k, lado)
        im.paste(d, (x, y + 10), d)
        dr.text((x + 2, y), "%02X" % k, fill=(200, 200, 200))
    return im


if __name__ == "__main__":
    from PIL import Image
    sal = os.path.join(D.RAIZ, "work", "graficos")
    os.makedirs(sal, exist_ok=True)
    h = hoja()
    h.save(os.path.join(sal, "dibujos.png"))
    h.resize((h.width * 2, h.height * 2), Image.NEAREST).save(os.path.join(sal, "dibujos_x2.png"))
    print("dibujos.png", h.size)
