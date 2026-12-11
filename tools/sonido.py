#!/usr/bin/env python3
"""El motor de sonido del disco ejecutado tal cual en nuestro Z80, para sacar lo que cada sonido escribe en
los chips cuadro a cuadro.

Se monta en la RAM lo mismo que en marcha: el programa (sectores 1408-1438 en 0x0100, prog2 incluido) y la
musica del bloque 2 en 0x8000 (m01:4BD1). Se llama a lo mismo que el juego y en el mismo orden:
  prog2:1802 con A = el chip (0 PSG, 0x80 MSX-MUSIC, 0xA0 MSX-AUDIO: prog:01AF) y con A = 1 (las tablas de serie,
  prog:01B2); luego m01:4A48: otra vez con el chip y con A = 3, HL = 0x8000 (las de la musica);
  prog2:1948 con A = el sonido (m01:4A8F);
  prog2:0A1B una vez por cuadro (el gancho de la interrupcion, 60 por segundo).
Las escrituras a los puertos del PSG (0xA0/0xA1), MSX-MUSIC (0x7C/0x7D) y MSX-AUDIO (0xC0/0xC1) se apuntan
con su cuadro.

EL BUCLE: el estado entero del motor (0x0789-0x0A1A) se guarda cada cuadro; cuando vuelve a uno ya visto,
la musica se repite desde alli para siempre (el motor no mira nada mas). Un efecto acaba cuando no queda
ningun canal en marcha.

Uso: sonido.py N [psg|music|audio]   escribe cuantos cuadros, el bucle y las escrituras por chip
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import disco as D            # noqa: E402
from maquina import Maquina   # noqa: E402

CHIPS = {"psg": 0x00, "music": 0x80, "audio": 0xA0}
ESTADO = (0x0789, 0x0A1B)
CANALES = [0x07EB + 0x28 * k for k in range(14)]
CAMPOS = (0x00, 0x07, 0x08, 0x0D, 0x0E, 0x10, 0x11, 0x26, 0x27)
FIN = 0xFFFE
ORG = 0x8000


def tabla_sonidos(mus=None):
    """Las direcciones de los sonidos: la tabla de 0x84DA (el primer puntero de la cabecera de 0x8000); acaba donde
    empieza el primer sonido."""
    mus = mus or D.bytes_de(D.disco(), "d02")
    w = lambda a: mus[a - ORG] | mus[a - ORG + 1] << 8   # noqa: E731
    t = w(ORG)
    out = []
    while t + 2 * len(out) < min(out, default=0x10000):
        out.append(w(t + 2 * len(out)))
    return out


class Motor:
    def __init__(self, chip="psg"):
        d = D.disco()
        self.m = m = Maquina()
        prog = d[D.PROG:D.PROG + 31 * D.SECTOR]
        for i, x in enumerate(prog):
            m._escribir(0x0100 + i, x)
        for i, x in enumerate(D.bytes_de(d, "d02")):
            m._escribir(ORG + i, x)
        m._vista_todo()
        self.chip = chip
        m.sonido = []
        self.llama(0x1802, a=CHIPS[chip])
        self.llama(0x1802, a=1)
        self.llama(0x1802, a=CHIPS[chip])
        self.llama(0x1802, a=3, h=0x80, l=0x00)
        self.cuadro = 0
        self.inicio = [(p, v) for _, p, v in m.sonido]     # lo que escribe el arranque del motor (prog2:184C...)

    def llama(self, donde, **regs):
        m = self.m
        for k, v in regs.items():
            setattr(m, k, v)
        m.sp = 0xF000
        m._push(FIN)
        m.pc = donde
        n = 0
        while m.pc != FIN:
            n += 1
            if n > 2_000_000:
                raise RuntimeError("0x%04X no vuelve" % donde)
            m._paso(False)

    def toca(self, n):
        self.llama(0x1948, a=n)

    def estado(self):
        return bytes(self.m.ram[ESTADO[0]:ESTADO[1]])

    def en_marcha(self):
        return any(self.m.ram[c] for c in CANALES)

    def corre(self, n, tope=60 * 600, vueltas=1):
        """Toca el sonido n: (escrituras por cuadro [[(puerto, valor)]], (inicio, largo) del bucle o None).

        El bucle: el estado de los canales (en marcha, puntero, cuenta del tiempo, largo de la nota, contadores
        de repeticion y vuelta de subrutina: +0, +7/8, +D, +E, +10, +11, +26/27) cuando cambia vuelve a uno ya
        visto. El acumulador del tempo (+F) no entra: con un tempo que no divide a 256 el cuadro exacto tarda
        mucho en repetirse (la 1: 409 s) aunque la musica ya de la vuelta. Se sigue `vueltas` vueltas mas."""
        m = self.m
        self.toca(n)
        vistos = {}
        cuadros = []
        bucle = None
        antes = None
        fin = None
        for k in range(tope):
            e = tuple(m.ram[c + f] for c in CANALES for f in CAMPOS)
            if e != antes and bucle is None:
                if e in vistos:
                    bucle = (vistos[e], k - vistos[e])
                    fin = k + vueltas * bucle[1]
                else:
                    vistos[e] = k
            antes = e
            if fin is not None and k >= fin:
                break
            if k and not self.en_marcha():
                break
            p = len(m.sonido)
            self.llama(0x0A1B)
            cuadros.append([(pt, v) for _, pt, v in m.sonido[p:]])
        return cuadros, bucle


def main():
    n = int(sys.argv[1])
    chip = sys.argv[2] if len(sys.argv) > 2 else "psg"
    mot = Motor(chip)
    cuadros, bucle = mot.corre(n, vueltas=0)
    print("sonido %d en %s: %d cuadros (%.1f s), bucle (desde, largo) %s" % (n, chip, len(cuadros), len(cuadros) / 60, bucle))
    from collections import Counter
    print(Counter(p for c in cuadros for p, _ in c))


if __name__ == "__main__":
    main()
