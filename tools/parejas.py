#!/usr/bin/env python3
"""Rutinas de un modulo que estan tambien en otro desensamblado (la biblioteca comun de Compile): se compara cada
rutina (de una etiqueta L_ a la siguiente) instruccion a instruccion, con las direcciones de 4 cifras cambiadas
por X (la misma rutina puede estar en otro sitio). Solo cuentan las de 4 instrucciones o mas, y solo si la pareja
es unica. Escribe, por rutina de aqui, la de alli y su nota (la linea L de su .mano).

Uso: parejas.py <modulo> <otro_asm> [<otro_asm> ...]       (otro_asm: ruta a un .asm con su .mano al lado)
"""
import os
import re
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def rutinas(ruta):
    out = {}
    cur = None
    for ln in open(ruta, encoding="utf-8"):
        mo = re.match(r"^(L_|DATA_)([0-9A-F]{4}):", ln)
        if mo:
            cur = None
            if mo.group(1) == "L_":
                cur = out.setdefault(int(mo.group(2), 16), [])
            continue
        mo = re.match(r"^\t(.*?)\t+;([0-9a-f]{4})", ln)
        if mo and cur is not None:
            ins = re.sub(r"\s+", " ", mo.group(1)).strip()
            ins = re.sub(r"\b0?[0-9a-fA-F]{4}h\b|L_[0-9A-F]{4}", "X", ins)
            ins = re.sub(r"\$[+-]\d+", "R", ins)
            cur.append(ins)
    return out


def notas(ruta_asm):
    base = os.path.basename(ruta_asm)
    mod = re.sub(r"^[a-z0-9]+_", "", base[:-4])
    mano = os.path.join(os.path.dirname(ruta_asm), mod + ".mano")
    n = {}
    if os.path.exists(mano):
        for ln in open(mano, encoding="utf-8"):
            p = ln.rstrip("\n").split(" ", 3)
            if len(p) >= 3 and p[0] == "L":
                n[int(p[1], 16)] = " ".join(p[2:])
    return mod, n


def main():
    m = sys.argv[1]
    aqui = rutinas(os.path.join(RAIZ, "src", "gorby_%s.asm" % m))
    indice = {}
    for ruta in sys.argv[2:]:
        mod, nn = notas(ruta)
        for a, ins in rutinas(ruta).items():
            if len(ins) >= 4:
                indice.setdefault(tuple(ins), []).append((mod, a, nn.get(a, "")))
    for a in sorted(aqui):
        ins = aqui[a]
        if len(ins) < 4:
            continue
        p = indice.get(tuple(ins))
        if not p:
            continue
        sitios = sorted({(x[0], x[1]) for x in p})
        nota = next((x[2] for x in p if x[2]), "")
        print("%04X  %3d ins  %s  %s" % (a, len(ins), " ".join("%s:%04X" % s for s in sitios[:4]), nota[:150]))


if __name__ == "__main__":
    main()
