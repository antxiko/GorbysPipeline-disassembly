#!/usr/bin/env python3
"""Rehace el disco entero desde lo reensamblado: cada modulo (work/<modulo>.out.bin) en su sitio (tools/disco.py)
y el resto con el relleno 0xE5 del formateo. Escribe work/rehecho.dsk y comprueba su sha1 con el del original.
"""
import hashlib
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import disco as D  # noqa: E402

TAM = 1440 * D.SECTOR
d = bytearray([0xE5] * TAM)
for m in D.ORDEN:
    a, n, _ = D.MODULOS[m]
    b = open(os.path.join(D.RAIZ, "work", m + ".out.bin"), "rb").read()
    assert len(b) == n, (m, len(b), n)
    d[a:a + n] = b
open(os.path.join(D.RAIZ, "work", "rehecho.dsk"), "wb").write(d)
h = hashlib.sha1(d).hexdigest()
print("rehecho.dsk  sha1 %s  %s" % (h, "IGUAL AL DISCO" if h == D.SHA1 else "DISTINTO (original %s)" % D.SHA1))
sys.exit(0 if h == D.SHA1 else 1)
