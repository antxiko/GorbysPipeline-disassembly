#!/usr/bin/env python3
"""Un jugador para los GIF: mira el tablero (0xC700) y la pareja (el objeto 0, 0xD000) en la RAM del juego que corre
en tools/maquina.py y la lleva con las teclas a donde mejor acerca el agua a una boca de llegada.

Lo que usa del juego (m01):
  - el tablero de 16 x 16 en 0xC700 (m01:57C1): 0 libre, 1-4 codos, 5-6 rectos, 7 bloque, 0x0F pared, 9 boca del
    agua (columna 11), 0x0A llegada (columna 0); bit 4 con agua
  - las conexiones de m01:5AED: por pieza y direccion de entrada (0 arriba, 1 derecha, 2 abajo, 3 izquierda) el
    paso y la salida (4 la llegada)
  - la pareja (m01:52D7): IX+4 la X (0x64 + columna x 12), IX+5 el giro, IX+0C y IX+0D las piezas (0-3 codos, 4-5
    rectos); la segunda va arriba, a la derecha, abajo o a la izquierda segun el giro (m01:5545) y cada una se
    guarda girada (m01:54EF)
  - el agua: su boca en 0xD046 (m01:57CC), entra por la casilla de su izquierda
  - las teclas: la fila 8 de la matriz (espacio bit 0, izquierda 4, abajo 6, derecha 7)

El plan es de cada pareja nueva: se prueban los 4 giros y las 10 columnas, se deja caer cada pieza hasta lo que
tenga debajo y se mide, con un Dijkstra desde el agua, cuantas casillas vacias faltan para llegar a una boca.
"""
import heapq
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import disco as D  # noqa: E402

_M = D.bytes_de(D.disco(), "m01")
CONEX = _M[0x5AED - 0x4000:0x5B6D - 0x4000]
SEGUNDA = [-16, 1, 16, -1]                       # m01:5545
PASO = [-16, 1, 16, -1]                          # por direccion
TABLERO, PAREJA = 0xC700, 0xD000
ESPACIO, IZQ, ABAJO, DER = 0, 4, 6, 7


def girada(base, giro):                          # m01:54EF
    b = ((base + giro) & 3) | (base & 4)
    if base & 4:
        b &= ~2
    return b + 1


def salida(pieza, direc):
    """(paso, direccion de salida) por m01:5AED, o None si no pasa."""
    e = CONEX[2 * (((pieza - 1) & 15) * 4 + direc):][:2]
    if e[0] == 0:
        return None
    return e[1]


def coste(t, boca):
    """Lo que falta para unir el agua (entra en boca - 1 hacia la izquierda) con una llegada: casillas vacias, cada
    una con lo que le falta debajo para poder posarse."""
    inicio = (boca - 1, 3)
    dist = {inicio: 0.0}
    cola = [(0.0, boca - 1, 3)]
    while cola:
        d, c, dr = heapq.heappop(cola)
        if dist.get((c, dr), 99) < d:
            continue
        if not 0 <= c < 256:
            continue
        v = t[c] & 0x0F
        if v == 0x0A:
            if dr == 3:
                return d
            continue
        if v in (7, 8, 9, 0x0F) or v > 0x0A:
            continue
        if v == 0:
            debajo = 0
            k = c + 16
            while k < 256 and t[k] & 0x0F == 0:
                debajo += 1
                k += 16
            sigs = [(s, 1.0 + 0.35 * debajo + (0.6 if s == dr else 0.0)) for s in range(4) if s != (dr + 2) & 3]
        else:
            s = salida(v, dr)
            if s is None:
                continue
            if s == 4:
                return d
            sigs = [(s, 0.0)]
        for s, extra in sigs:
            n = c + PASO[s]
            if (c & 15) == 0 and s == 3 or (c & 15) == 15 and s == 1:
                continue
            nd = d + extra
            if nd < dist.get((n, s), 99):
                dist[(n, s)] = nd
                heapq.heappush(cola, (nd, n, s))
    return 99.0


def cae(t, col):
    """La fila donde se posa algo que cae por la columna col (la mas baja libre por debajo de lo ocupado)."""
    f = 0
    while f + 1 < 16 and t[16 * (f + 1) + col] == 0:
        f += 1
    return f


def deja(t, a, b, giro, col):
    """El tablero tras dejar la pareja (a, b) con ese giro en la columna col, o None si no cabe."""
    t = bytearray(t)
    pa, pb = girada(a, giro), girada(b, giro)
    s = SEGUNDA[giro]
    if s in (1, -1):
        c2 = col + s
        if not 1 <= c2 <= 10:
            return None
        for c, p in ((col, pa), (c2, pb)):
            f = cae(t, c)
            if f < 1:
                return None
            t[16 * f + c] = p
    else:
        f = cae(t, col)
        if f < 2:
            return None
        abajo, arriba = (pa, pb) if s == -16 else (pb, pa)
        t[16 * f + col] = abajo
        t[16 * (f - 1) + col] = arriba
    return t


def altura(t):
    return max((14 - min((f for f in range(14) if t[16 * f + c]), default=14)) for c in range(1, 11))


def plan(t, a, b, boca):
    """(giro, columna) de la mejor jugada."""
    mejor = None
    for giro in range(4):
        for col in range(1, 11):
            n = deja(t, a, b, giro, col)
            if n is None:
                continue
            v = coste(n, boca) + 0.15 * altura(n) + 0.02 * abs(col - 6)
            if mejor is None or v < mejor[0]:
                mejor = (v, giro, col)
    return (mejor[1], mejor[2]) if mejor else (0, 6)


class Bot:
    """bot.teclas(maquina) en cada cuadro: el byte de la fila 8 que toca."""

    def __init__(self):
        self.objetivo = None
        self.vista = None
        self.cuadro = 0

    def teclas(self, m):
        self.cuadro += 1
        r = m.ram
        tipo = r[PAREJA]
        fila = 0xFF
        if tipo == 2:
            pareja = (r[PAREJA + 0x0C], r[PAREJA + 0x0D], r[PAREJA + 0x2C])
            if self.vista != pareja or self.objetivo is None:
                self.vista = pareja
                self.objetivo = plan(bytes(r[TABLERO:TABLERO + 256]), pareja[0] & 7, pareja[1] & 7, r[0xD046])
            giro, col = self.objetivo
            x = r[PAREJA + 4]
            ahora = (x - 0x64) // 12
            pulsa = []
            if r[PAREJA + 5] & 3 != giro and self.cuadro % 2:
                pulsa.append(ESPACIO)
            elif r[PAREJA + 5] & 3 == giro:
                if ahora < col and self.cuadro % 2:
                    pulsa.append(DER)
                elif ahora > col and self.cuadro % 2:
                    pulsa.append(IZQ)
                elif ahora == col and (x - 0x64) % 12 == 0:
                    pulsa.append(ABAJO)
            for b in pulsa:
                fila &= ~(1 << b)
        elif tipo in (3, 4, 5, 0x0D, 0x0E, 0x10, 0x11, 0x14, 0x15):   # en el suelo, sola o especial: abajo
            self.objetivo = None
            fila &= ~(1 << ABAJO)
        else:
            self.objetivo = None
        return fila & 0xFF
