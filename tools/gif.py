#!/usr/bin/env python3
"""GIF al ritmo del MSX: una imagen por cuadro (60 por segundo, el MSX japones), las seguidas iguales se juntan y
la duracion se reparte en centesimas sin que se acumule el error (el GIF solo admite multiplos de 10 ms)."""


def guarda(ims, ruta, hz=60, escala=1):
    from PIL import Image
    grupos = []
    for im in ims:
        if grupos and im.tobytes() == grupos[-1][0].tobytes() and im.getpalette() == grupos[-1][0].getpalette():
            grupos[-1][1] += 1
        else:
            grupos.append([im, 1])
    sal, dur = [], []
    t = hecho = 0
    for im, n in grupos:
        t += n
        fin = round(t * 100 / hz) * 10                 # en ms, en centesimas
        d = fin - hecho
        if d <= 0:                                      # tan corto que no llega a una centesima: se junta
            continue
        hecho = fin
        if escala != 1:
            im = im.resize((im.width * escala, im.height * escala), Image.NEAREST)
        sal.append(im.convert("RGB"))
        dur.append(d)
    sal[0].save(ruta, save_all=True, append_images=sal[1:], duration=dur, loop=0, optimize=False, disposal=1)
    return len(sal), hecho
