#!/usr/bin/env python3
"""Saca del disco el binario de cada modulo (tools/disco.py) a work/<modulo>.bin."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import disco as D  # noqa: E402

d = D.disco()
os.makedirs(os.path.join(D.RAIZ, "work"), exist_ok=True)
for m in D.ORDEN:
    with open(os.path.join(D.RAIZ, "work", m + ".bin"), "wb") as f:
        f.write(D.bytes_de(d, m))
