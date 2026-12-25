#!/usr/bin/env python3
"""Comprueba las notas escritas a mano, src/<modulo>.mano: que cada C y cada L caigan en una instruccion del listado (o
en datos, las L), que no haya direcciones repetidas ni dos rutinas con el mismo nombre. Admite la abreviatura
`4014 texto` por `C 0x4014 texto`; tools/anota.py la entiende igual.

Uso:  mano.py      sale con 1 si hay algo mal
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import cartucho as C  # noqa: E402
import ver  # noqa: E402


def a_mano(m):
    """Las directivas de un .mano, con la abreviatura ya deshecha."""
    ruta = os.path.join(ver.RAIZ, "src", m + ".mano")
    if not os.path.exists(ruta):
        return []
    out = []
    with open(ruta, encoding="utf-8") as f:
        for ln in f.read().splitlines():
            if re.match(r"^[0-9A-Fa-f]{4} ", ln):
                ln = "C 0x" + ln[:4].upper() + ln[4:]
            if ln.strip():
                out.append(ln)
    return out


def tabla(m, desde, hasta, pre):
    """Los nombres de una tabla de saltos: cada `jp` lleva el nombre de la rutina a la que va, con un prefijo."""
    with open(os.path.join(ver.RAIZ, C.ROM), "rb") as f:
        d = f.read()
    r, n, org = C.MODULOS[m][:3]
    out, a = [], desde
    while a < hasta:
        o = r + a - org
        if d[o] == 0xC3:
            out.append((a, d[o + 1] | d[o + 2] << 8, pre))
            a += 3
        else:
            a += 1
    return out


def lleva_a(m):
    """[(direccion, a donde va, prefijo)] de las tablas de saltos y de los pasos `call pon_ram / call X / jr` de 0xCBD0 a 0xCE2A."""
    if m == "b03_3E00":
        return tabla(m, 0x3E00, 0x3F26, "v_")
    if m == "b00_6E00":
        return tabla(m, 0x7AE0, 0x7AEC, "v_")
    if m == "b05":
        return tabla(m, 0x8000, 0x8006, "v_")
    if m != "b04_C780":
        return []
    out = tabla(m, 0xC780, 0xC8F0, "usr_")
    with open(os.path.join(ver.RAIZ, C.ROM), "rb") as f:
        d = f.read()
    r, _n, org = C.MODULOS[m][:3]
    for a in range(0xCBD0, 0xCE2B):
        o = r + a - org
        if d[o:o + 4] == b"\xCD\xE5\xCD\xCD":
            out.append((a, d[o + 4] | d[o + 5] << 8, "p_"))
    return out


_todo = {}


def lee(m):
    """Lo escrito a mano mas los nombres de las tablas de saltos, que se toman de la rutina a la que van."""
    if not _todo:
        nom = {}
        for q in C.ORDEN:
            _todo[q] = a_mano(q)
            for ln in _todo[q]:
                p = ln.split(None, 3)
                if p[0] == "L":
                    nom[int(p[1], 16)] = (p[2], p[3] if len(p) > 3 else "")
        vistos = {n for n, _ in nom.values()}
        for q in ("b05", "b00_6E00", "b03_3E00", "b04_C780"):
            saltos = lleva_a(q)
            for a, dst, pre in saltos[::-1]:             # primero los pasos, que son a lo que van las entradas
                if a in nom or dst not in nom:
                    continue
                n, t = nom[dst]
                n = pre + re.sub(r"^(v_|p_|usr_)", "", n)
                if n in vistos:
                    n += "_%04X" % a
                vistos.add(n)
                nom[a] = (n, t)
                _todo[q].append("L 0x%04X %s  %s" % (a, n, t))
    return _todo[m]


def main():
    mal, visto = 0, {}
    for m in C.ORDEN:
        ins = {a for a, _, _ in ver.lineas(m) if a is not None}
        hechos = set()
        for ln in lee(m):
            p = ln.split(None, 3)
            if len(p) < 2 or p[0] not in ("L", "C"):
                continue
            a = int(p[1], 16)
            if a not in ins:
                print("%s: no es instruccion: %s" % (m, ln[:90]))
                mal += 1
            if (p[0], a) in hechos:
                print("%s: repetido: %s" % (m, ln[:90]))
                mal += 1
            hechos.add((p[0], a))
            if p[0] == "L":
                if p[2] in visto:
                    print("%s: nombre repetido (%s): %s" % (m, visto[p[2]], p[2]))
                    mal += 1
                visto[p[2]] = m
    print("%d fallos en las notas" % mal)
    return 1 if mal else 0


if __name__ == "__main__":
    sys.exit(main())
