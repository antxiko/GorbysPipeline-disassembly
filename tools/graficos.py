#!/usr/bin/env python3
"""Los graficos del disco, sacados con codigo propio (no del emulador): el comprimido de m01:4BAE y los volcados
que hace el juego al arrancar (m01:4000), a una VRAM de 128 KB como la del MSX2.

El comprimido: un byte n; 0 acaba; con el bit 7, (n & 0x7F) veces el byte siguiente; si no, los n bytes que
siguen tal cual. Lo que sale va a la VRAM seguido (SCREEN 5: 128 bytes por linea, dos puntos por byte).

Los volcados (m01:4000-4090, m01:4B4B, 4B6D, 4B85): (bloque, [(desde_en_el_bloque, a_la_vram)]); m01 pasa el
bloque como A = bloque - 1 (ram:C009 lo cuenta desde el suyo, el 1). Cada trozo empieza donde acaba el anterior.

Uso: graficos.py      escribe work/graficos/pagina<N>.png (las 4 paginas) con la paleta que se pida
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import disco as D  # noqa: E402

RAIZ = D.RAIZ
M01 = None


def descomprime(datos, desde=0):
    """(bytes, donde acabo) del comprimido que empieza en datos[desde]."""
    out = bytearray()
    i = desde
    while True:
        n = datos[i]
        i += 1
        if n == 0:
            return bytes(out), i
        if n & 0x80:
            out += bytes([datos[i]]) * (n & 0x7F)
            i += 1
        else:
            out += datos[i:i + n]
            i += n


def bloque(n):
    d = D.disco()
    return d[n * D.BLOQUE:(n + 1) * D.BLOQUE]


# (bloque, [direcciones de la VRAM de cada trozo seguido]); las de m01:4B4B son pagina D x 0x8000
VOLCADOS = [
    (9, [0x00000]),                    # m01:4045 A=8 D=0: los creditos a la pagina 0
    (4, [0x08000]),                    # m01:405E A=3 D=1: el titulo a la pagina 1
    (5, [0x10000]),                    # m01:4065 A=4 D=2: la partida a la pagina 2
    (6, [0x18000]),                    # m01:406C A=5 D=3: piezas, letras y lo demas a la pagina 3
    (8, [0x06000]),                    # m01:4073 A=7: a 0x6000 (pagina 0, lineas 192-255)
    (7, [0x0E000, 0x16000, 0x1E000]),  # m01:4078 / 4B85 A=6: tres trozos seguidos
    (3, [0x00000]),                    # m01:4089 A=2 D=0: la pagina 0 de nuevo, tras el titulo
]


def vram(hasta=None):
    """La VRAM tras los volcados (hasta el n-esimo, sin incluir; todos si None) y lo que ocupa cada uno."""
    v = bytearray(0x20000)
    usos = []
    for k, (n, destinos) in enumerate(VOLCADOS):
        if hasta is not None and k >= hasta:
            break
        b = bloque(n)
        i = 0
        for dest in destinos:
            s, i = descomprime(b, i)
            v[dest:dest + len(s)] = s
            usos.append((n, dest, len(s)))
        usos.append((n, "fin", i))
    return v, usos


def paleta_m01(dir_):
    """Los 16 colores (r, g, b) de 0-7 de la paleta de m01 en dir_ (2 bytes: 0RRR0BBB, 00000GGG)."""
    global M01
    if M01 is None:
        M01 = D.bytes_de(D.disco(), "m01")
    o = dir_ - 0x4000
    return [((M01[o + 2 * c] >> 4) & 7, M01[o + 2 * c + 1] & 7, M01[o + 2 * c] & 7) for c in range(16)]


def imagen(v, pagina, paleta, alto=256):
    from PIL import Image
    im = Image.new("RGB", (256, alto))
    px = im.load()
    base = pagina * 0x8000
    for y in range(alto):
        for x in range(256):
            b = v[base + y * 128 + x // 2]
            c = (b >> 4) if x % 2 == 0 else (b & 15)
            r, g, bl = paleta[c]
            px[x, y] = (r * 255 // 7, g * 255 // 7, bl * 255 // 7)
    return im


if __name__ == "__main__":
    v, usos = vram()
    for u in usos:
        print(u)
    sal = os.path.join(RAIZ, "work", "graficos")
    os.makedirs(sal, exist_ok=True)
    pal = int(sys.argv[1], 16) if len(sys.argv) > 1 else 0x4EEA
    for p in range(4):
        imagen(v, p, paleta_m01(pal)).save(os.path.join(sal, "pagina%d_%04X.png" % (p, pal)))
