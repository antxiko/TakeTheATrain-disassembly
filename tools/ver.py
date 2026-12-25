#!/usr/bin/env python3
"""Visor compacto de un listado: las instrucciones de un tramo, una por linea, con su direccion y el comentario que
ya tengan. Herramienta de mano: no escribe nada. Tambien lo usan tools/anota.py y tools/mano.py (lineas()).

Uso:  ver.py <modulo> <desde hex> <hasta hex>      modulo: los de tools/cartucho.py
"""
import os
import re
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RE_INS = re.compile(r"^\t(\S[^;]*?)\s*;([0-9a-fA-F]{4})\b(.*)$")
RE_ETI = re.compile(r"^([A-Za-z_][A-Za-z_0-9]*):")


def ruta(m):
    return os.path.join(RAIZ, "work", "t_%s.asm" % m)


def lineas(m):
    """[(direccion o None, instruccion o linea, comentario)] del listado del modulo m, en orden."""
    out = []
    with open(ruta(m), encoding="utf-8") as f:
        for ln in f:
            g = RE_INS.match(ln)
            if g and not ln.startswith("\tdef"):
                out.append((int(g.group(2), 16), re.sub(r"\s+", " ", g.group(1)), g.group(3).strip(" ;")))
            else:
                out.append((None, ln.rstrip("\n"), ""))
    return out


def main(argv):
    m, desde, hasta = argv[1], int(argv[2], 16), int(argv[3], 16)
    etiqueta = None
    for a, ins, com in lineas(m):
        if a is None:
            g = RE_ETI.match(ins)
            if g:
                etiqueta = g.group(1)
            continue
        if desde <= a < hasta:
            if etiqueta:
                print("%s:" % etiqueta)
            print("%04X %-24s%s" % (a, ins, (" ; " + com) if com else ""))
        etiqueta = None


if __name__ == "__main__":
    main(sys.argv)
