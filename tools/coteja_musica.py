#!/usr/bin/env python3
"""Coteja tools/sonido.py (el motor del disco solo, como lo usa tools/musica.py) con el juego entero en tools/maquina.py:
lo que se escribe en el PSG cada cuadro despues de que el juego pide un sonido con m01:4A8F.

Los efectos (0x10-0x17) se saltan con una trampa en m01:4A8F (vuelve sin pedirlos): en la partida salen cada pocos
cuadros y cortarian la musica de la fase. Del PSG se cotejan los registros 0-13: el juego escribe tambien el 14 y el
15 para leer el joystick (m01:4886).

El juego: arranca, espacio en el titulo y en la tabla y juega tools/bot.py; cada vez que pasa por m01:4A8F se apunta
el cuadro y el sonido. Despues, para cada musica pedida, las escrituras a 0xA0/0xA1 de los N cuadros siguientes
tienen que ser las del motor solo con ese sonido.

Uso: coteja_musica.py
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from bot import Bot  # noqa: E402
from maquina import Maquina  # noqa: E402
from sonido import Motor  # noqa: E402

SUENA = 0x4A8F
CORTES = (0x4AA5, 0x4AB9)        # calla y funde_musica: ahi acaba lo que se coteja


def sin_efectos(m):
    if m.a >= 0x10:
        m.pc = m._pop()
        return True
    return False


def juego(cuadros, fase=1, titulo=300, bot=True):
    """El juego entero: espacio en el titulo (cuadro `titulo`) y en la tabla (300 despues); juega el bot. Con
    fase > 1, una trampa en el ret de primera_fase (m01:4118) pone 0xC80C = fase: la partida empieza en esa fase,
    con su tablero y su musica."""
    m = Maquina()
    m.espias[SUENA] = []
    m.trampas[SUENA] = sin_efectos
    if fase > 1:
        m.trampas[0x4118] = lambda m: m.ram.__setitem__(0xC80C, fase) or False
    for pc in CORTES:
        m.espias[pc] = []
    m.arranca()
    b = Bot()
    tabla = titulo + 300
    for c in range(cuadros):
        if titulo <= c < titulo + 6 or tabla <= c < tabla + 6:
            m.teclas[8] = 0xFE
        elif c < tabla + 40:
            m.teclas[8] = 0xFF
        else:
            m.teclas[8] = b.teclas(m) if bot else 0xFF
        m.cuadro(1)
    return m


def coteja(m, cuadros, solo=None):
    """Cada musica pedida (o solo las de `solo`) contra el motor solo, hasta la siguiente o un corte."""
    pedidos = [(c, a) for c, a, _ in m.espias[SUENA] if a < 0x10]
    juego_regs = registros(m.sonido)
    mal = 0
    for k, (c, a) in enumerate(pedidos):
        if solo is not None and a not in solo:
            continue
        sig = [c2 for c2, _ in pedidos[k + 1:]] + [c2 for pc in CORTES for c2, _, _ in m.espias[pc] if c2 > c]
        n = min([cuadros - c - 2] + [c2 - c - 1 for c2 in sig]) - 1
        if n < 30:
            continue
        suyo, _ = Motor("psg").corre(a, tope=n)
        suyo = por_cuadro(registros([(i, p, v) for i, f in enumerate(suyo) for p, v in f]), 0, len(suyo))
        nuestro = por_cuadro(juego_regs, c + 1, len(suyo))
        iguales = sum(1 for x, y in zip(suyo, nuestro) if x == y)
        print("sonido 0x%02X pedido en el cuadro %d: %d de %d cuadros iguales" % (a, c, iguales, len(suyo)),
              flush=True)
        mal += iguales != len(suyo)
    return mal


def registros(escrituras):
    """(cuadro, puerto, valor) -> (cuadro, registro, valor) de los registros 0-13 del PSG."""
    out, reg = [], 0
    for c, p, v in escrituras:
        if p == 0xA0:
            reg = v
        elif p == 0xA1 and reg < 14:
            out.append((c, reg, v))
    return out


def por_cuadro(regs, desde, n):
    out = [[] for _ in range(n)]
    for c, r, v in regs:
        if desde <= c < desde + n:
            out[c - desde].append((r, v))
    return out


def vuelta(n):
    """Los cuadros hasta acabar la primera vuelta de la musica n (o hasta que calla)."""
    cuadros, bucle = Motor("psg").corre(n, vueltas=1)
    return (bucle[0] + bucle[1] if bucle else len(cuadros)) + 30


def main():
    """El titulo con una vuelta entera (espacio cuando ya ha dado la vuelta) y cada fase 1-9 forzada, con su vuelta
    entera; por el camino, la fase hecha (0x0C) y el GAME OVER (0x0D) si salen."""
    mal = 0
    t = 166 + vuelta(1)
    mal += coteja(juego(t + 20, titulo=t), t + 20)
    for f in range(1, 10):
        n = 760 + vuelta(f + 1)
        print("-- fase %d (%d cuadros)" % (f, n), flush=True)
        mal += coteja(juego(n, fase=f), n, solo=(f + 1, 0x0C, 0x0D))
    print("-- sin tocar nada: se llena el pozo y GAME OVER", flush=True)
    m = juego(7000, bot=False)
    mal += coteja(m, 7000, solo=(0x0D,))
    if not any(a == 0x0D for _, a, _ in m.espias[SUENA]):
        print("no llego el GAME OVER")
        mal += 1
    print("MAL" if mal else "TODO IGUAL")
    sys.exit(1 if mal else 0)


if __name__ == "__main__":
    main()
