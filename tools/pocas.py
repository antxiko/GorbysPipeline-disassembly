#!/usr/bin/env python3
"""Las rutinas por debajo de un porcentaje de comentarios (tools/densidad.py), compactas:
"direccion  instruccion  ; comentario". Para la segunda pasada: leer y comentar.

Uso: pocas.py <modulo> [porcentaje=40] [desde_hex] [hasta_hex]
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from densidad import escrito   # noqa: E402

m = sys.argv[1]
tope = int(sys.argv[2]) if len(sys.argv) > 2 else 40
desde = int(sys.argv[3], 16) if len(sys.argv) > 3 else 0
hasta = int(sys.argv[4], 16) if len(sys.argv) > 4 else 0x10000
bloques, cur = [], None
for ln in open("src/gorby_%s.asm" % m, encoding="utf-8").read().splitlines():
    mm = re.match(r"^([A-Za-z_][A-Za-z_0-9]*):\s*(?:;\s*(.*))?$", ln)
    if mm:
        cur = [mm.group(1), mm.group(2) or "", []]
        bloques.append(cur)
        continue
    mm = re.match(r"^\t(.*?)\s*;([0-9a-f]{4})(.*)$", ln)
    if mm and cur is not None:
        k = mm.group(3).split(";", 1)[1].strip() if ";" in mm.group(3) else ""
        cur[2].append((int(mm.group(2), 16), re.sub(r"\s+", " ", mm.group(1).strip()), k,
                       escrito(mm.group(3))))
for nom, desc, ins in bloques:
    if not ins or not desde <= ins[0][0] < hasta:
        continue
    n, c = len(ins), sum(1 for i in ins if i[3])
    if c * 100 >= tope * n:
        continue
    print("== %s %d/%d%s" % (nom, c, n, ("  ; " + desc) if desc else ""))
    for a, t, k, e in ins:
        print("%04X %s%s" % (a, t, ("  ; " + k) if k else ""))
