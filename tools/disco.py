#!/usr/bin/env python3
"""El disco de Gorby no Pipeline Daisakusen (Compile, 1991, MSX2): que hay en cada sector y donde se ejecuta.

Un disco de 720 KB con la FAT de MSX-DOS pero sin ningun fichero: el juego lee sectores sueltos con la BDOS
(0xF37D, funcion 0x2F, lectura absoluta).

  sector 0          el arranque (la BIOS de disco lo pone en 0xC000 y llama a 0xC01E): escribe "Loading
                    PIPELINE" y lee los sectores 0x580-0x59E (31) en 0x0100, y salta alli
  sectores 1-6      las dos FAT (3 sectores cada una)
  sectores 7-13     el directorio, vacio
  sectores 14-31    restos que nadie lee
  bloques 1-9       sector 32 x N, 16 KB cada uno: prog:0478 lee el bloque A (32 sectores) en 0x8000; el de
                    codigo (1) se copia a 0x4000 y se ejecuta alli (prog:0430, prog:04A3)
  sectores 1408-    el programa residente (bloque 44 = 0x580 / 32), de 0x0100 a 0x20FF; lo demas de los 31
                    sectores que lee el arranque es relleno del formateo
  lo demas          relleno 0xE5 del formateo

Cada modulo: (desplazamiento en el disco, largo, org). El programa se trocea porque prog:0165 copia
0x056C-0x077B a 0xC000 (ram) y alli se ejecuta.
"""
import os

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DSK = os.path.join(RAIZ, "gorby.dsk")
SHA1 = "b42d7acbf3c7b563eb4b56ab314d59e81438fe83"
SECTOR = 512
BLOQUE = 32 * SECTOR
PROG = 0x580 * SECTOR            # el sector 1408
FIN_PROG = 0x2100                # tras el, relleno 0xE5 hasta 0x3EFF

CODIGO = (1,)                    # los bloques de codigo, que se ejecutan en 0x4000
DATOS = tuple(n for n in range(2, 10) if n not in CODIGO)
SOLO_DATOS = {"sis"} | {"d%02d" % n for n in DATOS}

# Lo que ocupa cada bloque: tras ello, relleno 0xE5 del formateo hasta el bloque siguiente
LARGO = {1: 0x2C00, 2: 0x2400, 3: 0x2600, 4: 0x3A00, 5: 0x2800, 6: 0x2E00, 7: 0x3200, 8: 0x0A00, 9: 0x0A00}

MODULOS = {
    "arr": (0, SECTOR, 0xC000),
    "sis": (SECTOR, 31 * SECTOR, 0x0000),        # FAT, directorio y restos: datos, nadie los ejecuta
    "prog": (PROG, 0x056C - 0x0100, 0x0100),
    "ram": (PROG + 0x056C - 0x0100, 0x0210, 0xC000),
    "prog2": (PROG + 0x077C - 0x0100, FIN_PROG - 0x077C, 0x077C),
}
for _n in CODIGO:
    MODULOS["m%02d" % _n] = (_n * BLOQUE, LARGO[_n], 0x4000)
for _n in DATOS:
    MODULOS["d%02d" % _n] = (_n * BLOQUE, LARGO[_n], 0x8000)

# Trozos de un bloque de datos que son otra cosa: (bloque, desde, hasta, nombre, org). El bloque se parte en
# d<NN> (lo de antes), el trozo y d<NN>b (lo de despues, si queda).
TROZOS = []
_pos = {}
for _n, _a, _b, _nom, _org in TROZOS:
    _desde = _pos.get(_n, 0)
    if _a > _desde:
        _antes = "d%02d" % _n if _desde == 0 else "d%02d_%04x" % (_n, _desde)
        MODULOS[_antes] = (_n * BLOQUE + _desde, _a - _desde, 0x8000 + _desde)
        SOLO_DATOS.add(_antes)
    elif _desde == 0:
        del MODULOS["d%02d" % _n]
    MODULOS[_nom] = (_n * BLOQUE + _a, _b - _a, _org)
    _pos[_n] = _b
for _n, _b in _pos.items():
    if _b < LARGO[_n]:
        MODULOS["d%02db" % _n] = (_n * BLOQUE + _b, LARGO[_n] - _b, 0x8000 + _b)
        SOLO_DATOS.add("d%02db" % _n)

# Trozos de disco que el juego copia a otra parte de la RAM y ejecuta alli: (desde, hasta, modulo), para que
# tools/maquina.py sepa de quien es cada pc
ZONAS_RAM = []

ORDEN = sorted(MODULOS, key=lambda m: (MODULOS[m][0] >= PROG, MODULOS[m][0] if m not in ("arr", "sis") else -1,
                                       m != "arr"))


def disco():
    with open(DSK, "rb") as f:
        return f.read()


def bytes_de(d, m):
    a, n, _ = MODULOS[m]
    return d[a:a + n]


def cubierto():
    """Los tramos del disco que tiene algun modulo: [(desde, hasta)] en bytes."""
    return sorted((a, a + n) for a, n, _ in MODULOS.values())
