#!/usr/bin/env python3
"""Traza el cartucho entero, banco a banco, resolviendo las llamadas que cruzan el mapper.

Una llamada a la RAM va al trozo que se copia alli; una a la ventana 0x8000, al banco que se puso antes en esa misma rutina
(`ld a,n / ld (7000),a`) o al de cartucho.BANCO_A_MANO. Se repite hasta que no aparece ninguna entrada nueva.

Uso:  bancos.py            traza y escribe work/<mod>.{blocks,trace.json}
      bancos.py llamadas   cada llamada que cruza el mapper, con su banco
      bancos.py externos   los destinos fuera de todo modulo (BIOS, RAM)
      bancos.py ciegos     los saltos indirectos
"""
import json
import os
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import cartucho as C  # noqa: E402
import z80trace as Z  # noqa: E402

ROM = C.ROM


def rom():
    with open(os.path.join(RAIZ, ROM), "rb") as f:
        return f.read()


def bytes_de(d, m):
    a, n = C.MODULOS[m][:2]
    return d[a:a + n]


def lee_entradas(ruta):
    ents, saltos, ajenos = [], {}, set()
    if not os.path.exists(ruta):
        return ents, saltos, ajenos
    with open(ruta, encoding="utf-8") as f:
        texto = f.read().splitlines()
    for ln in texto:
        ln = ln.split("#")[0].strip()
        if not ln:
            continue
        p = ln.split()
        if p[0].lower() == "!skip":
            saltos[int(p[1], 0)] = int(p[2], 0)
        elif p[0].lower() == "!ajeno":
            ajenos.add(int(p[1], 0))
        else:
            ents.append(int(p[0], 0))
    return ents, saltos, ajenos


def dueno(m, pc, dst, t=None):
    """El modulo que lleva la direccion dst cuando la llama m desde pc; None si es BIOS, o RAM sin codigo del cartucho."""
    if C.MODULOS[m][2] <= dst < C.MODULOS[m][2] + C.MODULOS[m][1]:
        return m
    for q in C.EN_RAM:
        if C.MODULOS[q][2] <= dst < C.MODULOS[q][2] + C.MODULOS[q][1]:
            return q
    if 0x8000 <= dst < 0xC000:
        if (m, pc) in C.BANCO_A_MANO:
            return "b%02X" % C.BANCO_A_MANO[(m, pc)]
        if t:
            for a in sorted((a for a in t.starts if pc - 0x40 <= a < pc), reverse=True):
                if t.byte(a) == 0x32 and t.word(a + 1) == 0x7000 and t.byte(a - 2) == 0x3E:
                    return "b%02X" % t.byte(a - 1) if t.byte(a - 1) < 8 else None
                if t.byte(a) in (0xC9, 0xC3, 0x18):
                    break
    return None


def traza(d, m, extra, datos=()):
    org = C.MODULOS[m][2]
    ents, saltos, ajenos = lee_entradas(os.path.join(RAIZ, "src", "%s.entries" % m))
    t = Z.Tracer(bytes_de(d, m), org, nocode=list(datos), saltos=saltos, ajenos=ajenos)
    t.trace(ents + sorted(extra))
    return t


def todo():
    d = rom()
    extra = {m: set() for m in C.ORDEN}
    datos = {m: set() for m in C.ORDEN}
    for m, a, n in C.TABLAS:
        datos[m].add((a, a + 2 * n))
        for i in range(n):
            o = C.MODULOS[m][0] + a - C.MODULOS[m][2] + 2 * i
            w = d[o] | d[o + 1] << 8
            dm = dueno(m, None, w)
            if dm:
                extra[dm].add(w)
    while True:
        ts = {m: traza(d, m, extra[m], datos[m]) for m in C.ORDEN}
        nuevas = 0
        for m in C.ORDEN:
            for pc, dst in ts[m].externos:
                dm = dueno(m, pc, dst, ts[m])
                if dm and dm != m and dst not in extra[dm]:
                    extra[dm].add(dst)
                    nuevas += 1
        if not nuevas:
            return d, ts, extra, datos


def main(argv):
    d, ts, extra, _ = todo()
    if len(argv) > 1 and argv[1] == "llamadas":
        for m in C.ORDEN:
            for pc, dst in sorted(ts[m].externos):
                if dueno(m, pc, dst, ts[m]):
                    print("%s:%04X -> %s:%04X" % (m, pc, dueno(m, pc, dst, ts[m]), dst))
        return
    if len(argv) > 1 and argv[1] == "externos":
        for m in C.ORDEN:
            for pc, dst in sorted(ts[m].externos):
                if not dueno(m, pc, dst, ts[m]):
                    print("%s:%04X -> %04X" % (m, pc, dst))
        return
    if len(argv) > 1 and argv[1] == "ciegos":
        for m in C.ORDEN:
            for a, k in ts[m].blind:
                print("%s:%04X %s" % (m, a, k))
        return
    for m in C.ORDEN:
        t = ts[m]
        pre = os.path.join(RAIZ, "work", m)
        bl = t.blocks()
        Z.write_z80dasm_blocks(bl, pre + ".blocks")
        r = t.report()
        with open(pre + ".trace.json", "w") as f:
            json.dump(dict(report=r, entries=sorted(t.entries), blind=[[hex(a), k] for a, k in t.blind],
                           params=[[a, b2] for a, b2 in t.params], externos=[[a, b2] for a, b2 in t.externos],
                           blocks=[[k, a, b2] for k, a, b2 in bl]), f, indent=1)
        print("%-9s org %#06x  codigo %5d (%5.1f %%)  ciegos %d  entradas de fuera %d" % (
            m, C.MODULOS[m][2], r["code_bytes"], r["coverage"] * 100, r["blind_jumps"], len(extra[m])))


if __name__ == "__main__":
    main(sys.argv)
