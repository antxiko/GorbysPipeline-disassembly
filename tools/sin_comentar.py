#!/usr/bin/env python3
"""Las instrucciones sin comentario de las rutinas con mas de N sin comentar, compactas (para comentarlas).
Uso: sin_comentar.py <modulo> [N] [cuantas]"""
import re
import sys

m = sys.argv[1]
n = int(sys.argv[2]) if len(sys.argv) > 2 else 10
cuantas = int(sys.argv[3]) if len(sys.argv) > 3 else 20
L = open("src/gorby_%s.asm" % m, encoding="utf-8").read().splitlines()
bl, cur = [], None
for ln in L:
    mm = re.match(r"^([A-Za-z_]\w*):", ln)
    if mm:
        cur = [mm.group(1), []]
        bl.append(cur)
        continue
    mm = re.match(r"^\t(.*?)\s*;([0-9a-f]{4})(?:\s*;\s*(.*))?$", ln)
    if mm and cur:
        cur[1].append((mm.group(2).upper(), re.sub(r"\s+", " ", mm.group(1).strip()), bool(mm.group(3))))
bl = [b for b in bl if sum(1 for i in b[1] if not i[2]) > n]
bl.sort(key=lambda b: -sum(1 for i in b[1] if not i[2]))
for nom, ins in bl[:cuantas]:
    print("== %s: " % nom + "; ".join("%s %s" % (a, t) if not c else "[%s]" % a for a, t, c in ins))
