#!/usr/bin/env python3
"""Traza todos los modulos de codigo del disco a la vez, resolviendo las llamadas de uno a otro.

Los modulos estan en tools/disco.py. Reglas de quien es cada destino:
  0x0100-0x056B prog, 0x077C-0x3EFF prog2 (el programa residente, siempre en la pagina 0)
  0xC000-0xC20F ram (la copia de prog:056C, prog:0165), salvo desde arr (el arranque tambien vive en 0xC000)
  0x4000-0xBFFF el modulo de codigo cargado: desde un m* es el mismo; desde el programa se declara a mano en
                src/<modulo>.entries (el programa entra en 0x4000 con push hl / jp prog:0398)
Se repite hasta que no aparece ninguna entrada nueva. Los modulos de solo datos (disco.SOLO_DATOS) no se trazan.

Uso:  modulos.py            traza y escribe work/<mod>.{blocks,trace.json} y work/<mod>.auto.entries
      modulos.py llamadas   cada llamada que cruza de modulo
      modulos.py externos   los destinos fuera de todo modulo (BIOS, BDOS, RAM)
"""
import json
import os
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import disco as D  # noqa: E402
import z80trace as Z  # noqa: E402

TRAZA = [m for m in D.ORDEN if m not in D.SOLO_DATOS]


def lee_entradas(ruta):
    ents, saltos, ajenos, desp = [], {}, set(), set()
    if not os.path.exists(ruta):
        return ents, saltos, ajenos, desp
    for ln in open(ruta, encoding="utf-8"):
        ln = ln.split("#")[0].strip()
        if not ln:
            continue
        p = ln.split()
        if p[0].lower() == "!skip":
            saltos[int(p[1], 0)] = int(p[2], 0)
        elif p[0].lower() == "!ajeno":
            ajenos.add(int(p[1], 0))
        elif p[0].lower() == "!despachador":
            desp.add(int(p[1], 0))
        elif p[0].lower() == "!codigo_hl":
            desp.add(-int(p[1], 0))
        else:
            ents.append(int(p[0], 0))
    return ents, saltos, ajenos, desp


def lee_nocode(ruta):
    out = []
    if os.path.exists(ruta):
        for ln in open(ruta, encoding="utf-8"):
            ln = ln.split("#")[0].strip()
            if ln:
                a, b = ln.split()[:2]
                out.append((int(a, 0), int(b, 0)))
    return out


def traza(d, m, extra):
    org = D.MODULOS[m][2]
    ents, saltos, ajenos, desp = lee_entradas(os.path.join(RAIZ, "src", "%s.entries" % m))
    nocode = lee_nocode(os.path.join(RAIZ, "src", "%s.nocode" % m))
    vivo = os.path.join(RAIZ, "src", "%s.vivo" % m)     # lo ejecutado en nuestro emulador
    ejec = [int(x, 16) for x in open(vivo, encoding="utf-8").read().split()] if os.path.exists(vivo) else []
    t = Z.Tracer(D.bytes_de(d, m), org, nocode=nocode, saltos=saltos, ajenos=ajenos, ejecutado=ejec,
                 despachadores={a for a in desp if a > 0}, codigo_hl={-a for a in desp if a < 0})
    t.trace(ents + sorted(extra))
    if ejec:
        t.trace(ejec, etiquetas=False)
    t.tablas_de_despachador()
    return t


def destino(m, dst):
    """El modulo de dst visto desde m, o None si no es de ningun modulo (o no se sabe)."""
    if 0x0100 <= dst < 0x056C:
        return "prog"
    if 0x2000 <= dst < 0x3C68:          # en marcha ahi estan las musicas (m01:4213), no lo del fichero
        return "musica"
    if 0x077C <= dst < 0x3F00:
        return "prog2"
    if 0xC902 <= dst < 0xC92A:
        return "dskerr"
    if 0xC000 <= dst < 0xC210:
        return "arr" if m == "arr" else "ram"
    if 0x4000 <= dst < 0xC000 and m.startswith("m"):
        return m
    return None


def todo():
    d = D.disco()
    extra = {m: set() for m in TRAZA}
    while True:
        ts = {m: traza(d, m, extra[m]) for m in TRAZA}
        nuevas = 0
        for m in TRAZA:
            for pc, dst in ts[m].externos:
                dm = destino(m, dst)
                if dm and dm != m and dst not in extra[dm]:
                    extra[dm].add(dst)
                    nuevas += 1
        if not nuevas:
            return d, ts, extra


def main(argv):
    d, ts, extra = todo()
    if len(argv) > 1 and argv[1] in ("llamadas", "externos"):
        for m in TRAZA:
            for pc, dst in sorted(ts[m].externos):
                dm = destino(m, dst)
                if (argv[1] == "llamadas") == (dm is not None):
                    print("%s:%04X -> %s:%04X" % (m, pc, dm or "?", dst))
        return
    os.makedirs(os.path.join(RAIZ, "work"), exist_ok=True)
    for m in D.SOLO_DATOS:                       # los de datos: un solo bloque de datos, sin traza
        a, largo, org = D.MODULOS[m]
        with open(os.path.join(RAIZ, "work", m + ".trace.json"), "w") as f:
            json.dump(dict(report=dict(code_bytes=0, coverage=0.0, blind_jumps=0), entries=[], blind=[], params=[],
                           externos=[], copias=[], blocks=[["d", org, org + largo]]), f, indent=1)
    for m in TRAZA:
        t = ts[m]
        pre = os.path.join(RAIZ, "work", m)
        with open(pre + ".auto.entries", "w") as f:
            for a in sorted(extra[m]):
                f.write("%#06x  # llamada desde otro modulo\n" % a)
        bl = t.blocks()
        Z.write_z80dasm_blocks(bl, pre + ".blocks")
        r = t.report()
        with open(pre + ".trace.json", "w") as f:
            json.dump(dict(report=r, entries=sorted(t.entries), blind=[[hex(a), k] for a, k in t.blind],
                           params=[[a, b2] for a, b2 in t.params], externos=[[a, b2] for a, b2 in t.externos],
                           copias=[], blocks=[[k, a, b2] for k, a, b2 in bl]), f, indent=1)
        print("%-6s org %#06x  codigo %5d (%5.1f %%)  ciegos %d  entradas de fuera %d" % (
            m, D.MODULOS[m][2], r["code_bytes"], r["coverage"] * 100, r["blind_jumps"], len(extra[m])))


if __name__ == "__main__":
    main(sys.argv)
