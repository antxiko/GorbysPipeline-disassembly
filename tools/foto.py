#!/usr/bin/env python3
"""Fotos de la pantalla en nuestro emulador (tools/maquina.py) en los cuadros que se pidan: la pagina que muestra
el VDP (R2) en SCREEN 5 con los sprites encima, a work/fotos/c<cuadro>.png. Teclas opcionales: "cuadro:fila:bit"
mantiene pulsada la tecla (fila y bit de la matriz) desde ese cuadro durante 6 cuadros.

Uso: foto.py 100 200 300 [--tecla 250:8:0]
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from maquina import Maquina   # noqa: E402


def modo(r):
    return ((r[0] >> 1) & 7) << 2 | ((r[1] >> 3) & 1) << 1 | ((r[1] >> 4) & 1)


def main():
    args = sys.argv[1:]
    teclas = []
    if "--tecla" in args:
        i = args.index("--tecla")
        for t in args[i + 1:]:
            c, f, b = (int(x) for x in t.split(":"))
            teclas.append((c, f, b))
        args = args[:i]
    cuadros = sorted(int(a) for a in args)
    m = Maquina()
    m.arranca()
    sal = os.path.join(AQUI, "..", "work", "fotos")
    os.makedirs(sal, exist_ok=True)
    for c in cuadros:
        while m.cuadros < c:
            for (tc, f, b) in teclas:
                if m.cuadros == tc:
                    m.teclas[f] = m.teclas.get(f, 0xFF) & ~(1 << b) & 0xFF
                if m.cuadros == tc + 6:
                    m.teclas[f] = m.teclas.get(f, 0xFF) | 1 << b
            m.cuadro(1)
        v = m.vdp
        pag = (v.r[2] >> 5) & 3
        im = v.pagina(pag, 212 if v.r[9] & 0x80 else 192)
        if not v.r[8] & 2:
            v.sprites(im)
        im.save(os.path.join(sal, "c%05d.png" % c))
        print("cuadro %d  modo %02X  R0-R9 %s  pagina %d  pc %04X  bloque %d" % (
            c, modo(v.r), " ".join("%02X" % x for x in v.r[:10]), pag, m.pc, m.ram[0xC023]))


if __name__ == "__main__":
    main()
