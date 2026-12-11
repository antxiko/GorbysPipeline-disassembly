#!/usr/bin/env python3
"""El listado de un modulo en compacto, para leerlo: cada etiqueta en su linea con sus instrucciones seguidas
("; "), y los datos en hexadecimal. Uso: compacto.py <modulo> [desde] [hasta]   (direcciones en hex)"""
import os
import re
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
m = sys.argv[1]
desde = int(sys.argv[2], 16) if len(sys.argv) > 2 else 0
hasta = int(sys.argv[3], 16) if len(sys.argv) > 3 else 0x10000
lin = []
cur = None
for ln in open(os.path.join(RAIZ, "src", "gorby_%s.asm" % m), encoding="utf-8"):
    ln = ln.rstrip("\n")
    mo = re.match(r"^(L_|DATA_)([0-9A-F]{4}):", ln)
    if mo:
        a = int(mo.group(2), 16)
        cur = [a, mo.group(1) + mo.group(2) + ":"]
        lin.append(cur)
        continue
    mo = re.match(r"^\t(.*?)\t+;([0-9a-f]{4})", ln)
    if mo and cur is not None:
        ins = re.sub(r"\s+", " ", mo.group(1)).strip()
        cur.append(ins)
        continue
    mo = re.match(r"^\tdefb (.*?)\t; ([0-9a-f]{4})", ln)
    if mo and cur is not None:
        cur.append("db " + "".join(x[1:3] if len(x) == 4 else x[:-1].zfill(2)[-2:] for x in mo.group(1).split(",")))
for c in lin:
    if desde <= c[0] < hasta:
        print(c[1], "; ".join(c[2:]))
