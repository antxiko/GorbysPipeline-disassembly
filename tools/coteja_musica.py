#!/usr/bin/env python3
"""Coteja tools/sonido.py (el motor del disco solo, como lo usa tools/musica.py) con el juego entero en tools/maquina.py:
lo que se escribe en el PSG cada cuadro despues de que el juego pide un sonido con m01:4A8F.

El juego: arranca, espacio en el titulo y en la tabla y juega tools/bot.py; cada vez que pasa por m01:4A8F se apunta
el cuadro y el sonido. Despues, para cada musica pedida, las escrituras a 0xA0/0xA1 de los N cuadros siguientes
tienen que ser las del motor solo con ese sonido.

Uso: coteja_musica.py [cuadros]     (por omision 6000: el titulo, la fase 1 y el principio de la 2)
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from bot import Bot  # noqa: E402
from maquina import Maquina  # noqa: E402
from sonido import Motor  # noqa: E402

SUENA = 0x4A8F


def juego(cuadros):
    m = Maquina()
    m.espias[SUENA] = []
    m.arranca()
    b = Bot()
    for c in range(cuadros):
        if 300 <= c < 306 or 600 <= c < 606:
            m.teclas[8] = 0xFE
        elif c < 640:
            m.teclas[8] = 0xFF
        else:
            m.teclas[8] = b.teclas(m)
        m.cuadro(1)
    return m


def psg_por_cuadro(escrituras, desde, n):
    out = [[] for _ in range(n)]
    for c, p, v in escrituras:
        if desde <= c < desde + n and p in (0xA0, 0xA1):
            out[c - desde].append((p, v))
    return out


def main():
    cuadros = int(sys.argv[1]) if len(sys.argv) > 1 else 6000
    m = juego(cuadros)
    pedidos = [(c, a) for c, a, _ in m.espias[SUENA]]
    print("pedidos:", ", ".join("%d:0x%02X" % p for p in pedidos))
    mal = 0
    for k, (c, a) in enumerate(pedidos):
        if a > 0x0E:
            continue                                   # los efectos se cortan unos a otros: solo las musicas
        sig = [c2 for c2, _ in pedidos[k + 1:]]
        n = min([cuadros - c - 2] + [c2 - c - 1 for c2 in sig]) - 1
        if n < 30:
            continue
        mot = Motor("psg")
        suyo, _ = mot.corre(a, tope=n)
        suyo = [[(p, v) for p, v in f if p in (0xA0, 0xA1)] for f in suyo]
        nuestro = psg_por_cuadro(m.sonido, c + 1, len(suyo))
        iguales = sum(1 for x, y in zip(suyo, nuestro) if x == y)
        print("sonido 0x%02X pedido en el cuadro %d: %d de %d cuadros iguales" % (a, c, iguales, len(suyo)))
        mal += iguales != len(suyo)
    sys.exit(1 if mal else 0)


if __name__ == "__main__":
    main()
