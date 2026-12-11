#!/usr/bin/env python3
"""Los fallos de la pagina de curiosidades, provocados en nuestro emulador (tools/maquina.py).

  grifo_abajo.gif   EL AGUA QUE DESAPARECE AL BAJAR. En la fase 1 se ponen tres piezas a la izquierda del grifo
                    mas bajo (0xC7DB): en 0xC7DA la que gira el agua hacia arriba, en 0xC7CA la que la gira a la
                    izquierda y en 0xC7C9 la que la gira hacia abajo (sacadas de la tabla m01:5AED), y 0xC805 = 1
                    para que corra. Al bajar, m01:5A53 copia la linea 0xDF de la reserva, vacia: la cabeza del agua
                    no se ve.
  niveles.png       EL NIVEL DESPUES DEL 9 Y DEL 10. 0xC80B (el nivel) se pone a 9, 10, 11 y 12 antes de que m01:4157
                    lea la tabla de niveles; el marcador de cada uno, uno al lado de otro.

Uso: secretos.py    (salen en work/gifs y work/graficos)
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import disco as D  # noqa: E402
from gifs import ESPACIO, Grabacion  # noqa: E402

GRAFICOS = os.path.join(D.RAIZ, "work", "graficos")


def pieza(tabla, entra, sale):
    """La pieza (1-8) por la que el agua que va hacia `entra` sigue hacia `sale` (m01:5AED)."""
    for p in range(1, 9):
        i = ((p - 1) * 4 + entra) * 2
        if tabla[i] and tabla[i + 1] == sale:
            return p
    raise ValueError((entra, sale))


def grifo_abajo():
    g = Grabacion()
    g.a_la_partida()
    g.hasta(lambda m: m.cuadros >= 820)
    g.graba = True                          # 60 cuadros con la cabeza del agua a la vista, junto al grifo
    g.cuadros(60)
    m = g.m
    t = m.ram[0x5AED:0x5B6D]
    m.ram[0xC7DA] = pieza(t, 3, 0)          # va a la izquierda: sube
    m.ram[0xC7CA] = pieza(t, 0, 3)          # sube: a la izquierda
    m.ram[0xC7C9] = pieza(t, 3, 2)          # a la izquierda: baja
    m.ram[0xC805] = 1
    g.cuadros(160)
    g.guarda("grifo_abajo.gif")
    return g


def niveles():
    from PIL import Image
    fotos = []
    for nivel in (9, 10, 11, 12):
        g = Grabacion()
        m = g.m
        m.espias[0x4157] = []
        g.pulsar[300] = [ESPACIO]
        g.pulsar[600] = [ESPACIO]
        while m.cuadros < 1000:
            if m.cuadros >= 606 and not m.espias[0x4157]:
                m.ram[0xC80B] = nivel
            g.cuadro()
        g.foto()
        fotos.append(g.ims[-1])
        print("nivel %2d: velocidad %3d, tuberias %3d" % (nivel, m.ram[0xC802], m.ram[0xC80D]))
    im = Image.new("RGB", (256 * len(fotos), 192))
    for k, f in enumerate(fotos):
        im.paste(f.convert("RGB"), (256 * k, 0))
    os.makedirs(GRAFICOS, exist_ok=True)
    im.save(os.path.join(GRAFICOS, "niveles.png"))


if __name__ == "__main__":
    grifo_abajo()
    niveles()
