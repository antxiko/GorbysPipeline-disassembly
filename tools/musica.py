#!/usr/bin/env python3
"""Las musicas y efectos de Gorby no Pipeline Daisakusen, del disco al MP3, sin grabar nada de ningun emulador ajeno.

  1. tools/sonido.py ejecuta el motor del disco en nuestro Z80 y da lo que escribe a los chips cada cuadro
     (60 por segundo), con el arranque del motor delante.
  2. Aqui se pasan a "escrituras con su muestra" (el cuadro k cae en la muestra k * 49716 / 60) y
     tools/fmsynth.c (compilado en work/fmsynth.exe) sintetiza el PSG, el YM2413 y el Y8950.
  3. lameenc lo pasa a MP3 (mono, 44100 Hz).

Cada sonido se saca en las tres versiones que tiene el motor: psg, music (MSX-MUSIC) y audio (MSX-AUDIO).
Las musicas que dan la vuelta se sacan con la entrada, una vuelta entera y otra mas que se funde.

Uso: musica.py <n> <psg|music|audio> [salida.mp3]
     musica.py todas <carpeta>
"""
import os
import struct
import subprocess
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
from sonido import Motor, tabla_sonidos   # noqa: E402

FS = 3579545.0 / 72
SALIDA = 44100
EXE = os.path.join(RAIZ, "work", "fmsynth.exe")
FUENTE = os.path.join(AQUI, "fmsynth.c")
CHIP_DE_PUERTO = {0xA0: (0, "dir"), 0xA1: (0, "dato"), 0x7C: (1, "dir"), 0x7D: (1, "dato"),
                  0xC0: (2, "dir"), 0xC1: (2, "dato")}


def compila():
    if os.path.exists(EXE) and os.path.getmtime(EXE) >= os.path.getmtime(FUENTE):
        return
    gcc = r"C:\msys64\mingw64\bin\gcc.exe"
    subprocess.check_call([gcc, "-O2", "-o", EXE, FUENTE, "-lm"])


def eventos(inicio, cuadros):
    """(muestra, chip, registro, valor) desde las escrituras a los puertos."""
    dirs = [0, 0, 0]
    out = []
    for k, escr in enumerate([inicio] + cuadros):
        t = 0 if k == 0 else int(round((k - 1) * FS / 60))
        for p, v in escr:
            chip, que = CHIP_DE_PUERTO[p]
            if que == "dir":
                dirs[chip] = v
            else:
                out.append((t, chip, dirs[chip], v))
    return out


# ganancias por version (PSG, FM): el equilibrio PSG/FM es el de openMSX (ver fmsynth.c); la version PSG va mas
# alta porque solo suena el PSG. Una por version, la misma para todas sus canciones.
GANANCIA = {"psg": (1.43, 0.90), "music": (0.42, 0.90), "audio": (0.42, 0.90)}


def sintetiza(inicio, cuadros, ncuadros=None, chip="music"):
    import numpy as np
    compila()
    ev = eventos(inicio, cuadros)
    ncuadros = ncuadros or len(cuadros)
    total = int(ncuadros * FS / 60)
    ent = os.path.join(RAIZ, "work", "fm_ev.bin")
    sal = os.path.join(RAIZ, "work", "fm_sal.raw")
    with open(ent, "wb") as f:
        for t, c, r, v in ev:
            f.write(struct.pack("<IBBBB", t, c, r, v, 0))
    gp, gf = GANANCIA[chip]
    entorno = dict(os.environ, FM_GPSG=str(gp), FM_GFM=str(gf))
    subprocess.check_call([EXE, ent, sal, str(total)], env=entorno)
    return np.fromfile(sal, dtype=np.int16)


def a_mp3(m, ruta, fundido_s=0.0):
    import lameenc
    import numpy as np
    m = m.astype(float)
    if fundido_s:
        k = min(int(fundido_s * SALIDA), len(m))
        m[-k:] *= np.linspace(1.0, 0.0, k)
    pico = np.max(np.abs(m)) or 1.0
    if pico > 32000:
        m *= 32000 / pico
    enc = lameenc.Encoder()
    enc.set_bit_rate(96)
    enc.set_in_sample_rate(SALIDA)
    enc.set_channels(1)
    enc.set_quality(2)
    open(ruta, "wb").write(enc.encode(m.astype(np.int16).tobytes()) + enc.flush())


def saca(n, chip, ruta):
    mot = Motor(chip)
    cuadros, bucle = mot.corre(n, vueltas=2)
    fundido = 0.0
    if bucle:
        # entrada + vuelta + la segunda vuelta fundiendose en sus ultimos 8 s
        fundido = min(8.0, bucle[1] / 60)
        fin = bucle[0] + bucle[1] + int(fundido * 60)
        cuadros = cuadros[:fin]
    else:
        cuadros = cuadros + [[] for _ in range(90)]          # que acabe de sonar la cola
    m = sintetiza(mot.inicio, cuadros, chip=chip)
    a_mp3(m, ruta, fundido)
    return len(cuadros), bucle


def main():
    if sys.argv[1] == "todas":
        carpeta = sys.argv[2]
        os.makedirs(carpeta, exist_ok=True)
        for n in range(len(tabla_sonidos())):
            for chip in ("psg", "music", "audio"):
                r = os.path.join(carpeta, "sonido_%02d_%s.mp3" % (n, chip))
                print(n, chip, saca(n, chip, r), flush=True)
        return
    n, chip = int(sys.argv[1]), sys.argv[2]
    ruta = sys.argv[3] if len(sys.argv) > 3 else os.path.join(RAIZ, "work", "sonido_%02d_%s.mp3" % (n, chip))
    print(saca(n, chip, ruta), ruta)


if __name__ == "__main__":
    main()
