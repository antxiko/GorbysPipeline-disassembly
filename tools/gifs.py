#!/usr/bin/env python3
"""Los GIF, grabados cuadro a cuadro en nuestro emulador (tools/maquina.py): lo que se ve es la pagina de R2 con
los sprites encima y la paleta del VDP de ese cuadro (tools/msx2run.py). Juega tools/bot.py; lo que no sale jugando
en poco tiempo se fuerza en la RAM desde el bucle de la partida (m01:40D7), y cada escena dice que se toca.

  arranque.gif     los creditos (bloque 9) con su fundido, la carga y el titulo
  partida.gif      la fase 1 jugada por el bot: GET READY, las parejas, el agua y la primera tuberia
  fase_hecha.gif   la segunda tuberia, STAGE CLEAR, la chica baila y el mapa: el tramo de la fase 1
  game_over.gif    sin tocar nada: las parejas se apilan, la chica pequena salta y cae, GAME OVER
  final.gif        FORZADO: la fase 9 en 0xC80C y a m01:6461: el mapa entero y los fuegos (m01:64DA)
  visita_N.gif     FORZADO: los puntos en 0xC80E-0xC811 y las visitas que ya pasaron en 0xC814 (m01:5EF1)
  pausa.gif        STOP en la partida: COFFEE BREAK (m01:4E81) y otra vez STOP

gifs.py [escena ...]     (todas si no se dice) -> work/gifs/
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import disco as D  # noqa: E402
import gif  # noqa: E402
from bot import Bot  # noqa: E402
from maquina import Maquina  # noqa: E402

SAL = os.path.join(D.RAIZ, "work", "gifs")
ESPACIO = (8, 0)
STOP = (7, 4)


class Grabacion:
    def __init__(self):
        self.m = Maquina()
        self.m.arranca()
        self.bot = None
        self.ims = []
        self.graba = False
        self.pulsar = {}            # cuadro -> [(fila, bit)] mantenidas 6 cuadros

    def foto(self):
        v = self.m.vdp
        im = v.pagina((v.r[2] >> 5) & 3, 192)
        if not v.r[8] & 2:
            v.sprites(im)
        if self.ims and im.tobytes() == self.ims[-1].tobytes():
            im = self.ims[-1]
        self.ims.append(im)

    def cuadro(self):
        m = self.m
        c = m.cuadros
        filas = {8: 0xFF, 7: 0xFF, 6: 0xFF}
        if self.bot:
            filas[8] = self.bot.teclas(m)
        for k in range(6):
            for f, b in self.pulsar.get(c - k, ()):
                filas[f] &= ~(1 << b)
        for f, v in filas.items():
            m.teclas[f] = v
        m.cuadro(1)
        if self.graba:
            self.foto()

    def hasta(self, cond, tope=100000):
        for _ in range(tope):
            if cond(self.m):
                return
            self.cuadro()
        raise RuntimeError("no llego (cuadro %d)" % self.m.cuadros)

    def cuadros(self, n):
        for _ in range(n):
            self.cuadro()

    def a_la_partida(self):
        """Espacio en el titulo (cuadro 300) y en la tabla (600): la fase 1 del nivel 1."""
        self.pulsar[300] = [ESPACIO]
        self.pulsar[600] = [ESPACIO]
        self.hasta(lambda m: m.cuadros >= 640)

    def al_bucle(self):
        """Hasta el principio del bucle de la partida (m01:40D7), fuera de la interrupcion."""
        while self.m.pc != 0x40D7:
            self.m._paso()

    def guarda(self, nombre, desde=0):
        os.makedirs(SAL, exist_ok=True)
        n, ms = gif.guarda(self.ims[desde:], os.path.join(SAL, nombre))
        print("%-16s %5d cuadros, %4d imagenes, %5.1f s" % (nombre, len(self.ims) - desde, n, ms / 1000))
        self.ims = []


def arranque():
    g = Grabacion()
    g.graba = True
    g.foto()
    g.cuadros(420)
    g.guarda("arranque.gif")


def partida_y_fase_hecha():
    g = Grabacion()
    g.a_la_partida()
    g.bot = Bot()
    g.graba = True
    g.hasta(lambda m: m.ram[0xC80D] == 1)          # la primera tuberia hecha (PIPES 2 -> 1)
    g.cuadros(240)
    g.guarda("partida.gif")
    g.hasta(lambda m: m.ram[0xC80D] == 0 or m.ram[0xC80C] != 1)
    g.ims = g.ims[-600:]                            # lo que lleva a la segunda tuberia
    g.hasta(lambda m: m.ram[0xC80C] == 2)
    g.cuadros(120)
    g.guarda("fase_hecha.gif")


def game_over():
    g = Grabacion()
    g.a_la_partida()
    g.hasta(lambda m: m.ram[0xC80A] != 0)          # se acabo (m01:5E91)
    g.graba = True
    g.foto()
    g.hasta(lambda m: m.ram[0xC80A] == 2)          # GAME OVER
    g.cuadros(420)
    g.guarda("game_over.gif")


def final():
    g = Grabacion()
    g.a_la_partida()
    g.cuadros(120)
    g.al_bucle()
    g.m.ram[0xC80C] = 9
    g.m.pc, g.m.sp = 0x6461, 0xD800
    g.graba = True
    g.hasta(lambda m: m.ram[0xC80C] == 1)          # tras el final, la fase 1 del nivel siguiente
    g.cuadros(60)
    g.guarda("final.gif")


def visita(n):
    """La visita n (0-2): los puntos justo por encima de los de m01:5F2E y las anteriores ya pasadas."""
    g = Grabacion()
    g.a_la_partida()
    g.bot = Bot()
    g.cuadros(200)
    g.al_bucle()
    g.m.ram[0xC814] = n
    g.m.ram[0xC80F] = (0x01, 0x10, 0x50)[n]
    g.graba = True
    g.hasta(lambda m: any(m.ram[0xD000 + 32 * k] == 0x0A for k in range(32)))   # sale la visita (objeto 0x0A)
    sale = len(g.ims)
    g.hasta(lambda m: m.ram[0xC814] == n + 1)
    g.cuadros(30)
    g.guarda("visita_%d.gif" % (n + 1), desde=max(0, sale - 180))   # con la tuberia que la llama


def pausa():
    g = Grabacion()
    g.a_la_partida()
    g.bot = Bot()
    g.cuadros(300)
    g.graba = True
    c = g.m.cuadros
    g.pulsar[c + 30] = [STOP]
    g.pulsar[c + 240] = [STOP]
    g.cuadros(330)
    g.guarda("pausa.gif")


ESCENAS = {"arranque": arranque, "partida": partida_y_fase_hecha, "game_over": game_over, "final": final,
           "visitas": lambda: [visita(n) for n in range(3)], "pausa": pausa}

if __name__ == "__main__":
    for e in sys.argv[1:] or ESCENAS:
        ESCENAS[e]()
