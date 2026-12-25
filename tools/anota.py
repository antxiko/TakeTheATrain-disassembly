#!/usr/bin/env python3
"""Junta lo escrito a mano (src/<trozo>.mano) con lo que se puede anotar solo, y lo deja en src/<trozo>.notes:

- LLAMADAS: cada `call` (y cada salto que se va de la rutina) lleva lo que hace la rutina.
- RAM: cada direccion con nombre (tools/variables.py): las variables del BASIC y las del codigo maquina.
- VDP: cada escritura en un puerto, con el registro que toca y su valor.
- MODISMOS: las secuencias con las que este codigo suma, resta y compara de 16 en 16 bits.
- TABLAS DE SALTOS: cada entrada lleva lo que hace la rutina a la que va.

Donde ya hay un comentario a mano no pone nada.

Uso:  anota.py            cuantos pondria en cada trozo
      anota.py --escribe  y los escribe
"""
import os
import re
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import cartucho as C  # noqa: E402
import mano as M  # noqa: E402
import variables as V  # noqa: E402
import ver  # noqa: E402

INI = "# --- AUTO (tools/anota.py): no tocar a mano, se reescribe ---"
RE_DIR = re.compile(r"\(0?([0-9a-f]{4})h\)")
RE_SALTO = re.compile(r"^(call|jp|jr)\s+(?:(n?z|n?c|p[oe]?|m),)?(\S+)$")
MODISMOS = [
    ([r"ld l,e", r"ld h,d", r"add hl,bc", r"ld e,l", r"ld d,h"], [None, None, "DE = DE + BC", None, None]),
    ([r"ld l,e", r"ld h,d", r"xor a", r"sbc hl,bc", r"ld e,l", r"ld d,h"], [None, None, None, "DE = DE - BC", None, None]),
    ([r"ld l,e", r"ld h,d", r"xor a", r"sbc hl,bc"], [None, None, None, "compara DE con BC"]),
    ([r"xor a", r"sbc hl,bc"], [None, "compara HL con BC"]),
    ([r"ld c,\(hl\)", r"inc hl", r"ld b,\(hl\)"], ["BC = la palabra de ahi", None, None]),
    ([r"ld e,\(hl\)", r"inc hl", r"ld d,\(hl\)"], ["DE = la palabra de ahi", None, None]),
    ([r"or a", r"sbc hl,de"], [None, "HL = HL - DE"]),
    ([r"ld l,e", r"ld h,d", r"inc hl", r"ld e,l", r"ld d,h"], [None, None, "DE = DE + 1", None, None]),
    ([r"ld l,e", r"ld h,d", r"dec hl", r"ld e,l", r"ld d,h"], [None, None, "DE = DE - 1", None, None]),
    ([r"ld a,h", r"or l"], [None, "HL = 0?"]),
    ([r"ld a,d", r"or e"], [None, "DE = 0?"]),
    ([r"sla d", r"sla d"], ["D x 4", None]), ([r"sla e", r"sla e"], ["E x 4", None]),
    ([r"sub [de]", r"neg"], [None, "al reves: A cambiado de signo"]),
]
SUMA = re.compile(r"^ld bc,0([0-9a-f]{4})h$")


def frase(t):
    return re.split(r"[:;(]", t)[0].strip().rstrip(".")[:90]


def nombres():
    out = {}
    for m in C.ORDEN:
        for ln in M.lee(m):
            p = ln.split(None, 3)
            if len(p) >= 3 and p[0] == "L":
                out[(m, int(p[1], 0))] = (p[2], frase(p[3] if len(p) > 3 else ""))
    return out


def propuestas(m, nom):
    por_nombre = {n: q for q, (n, _) in nom.items()}
    hechos = {int(ln.split()[1], 0) for ln in M.lee(m) if ln.startswith("C ")}
    lin = [x for x in ver.lineas(m) if x[0] is not None]
    out = {}

    def pon(a, t):
        if t and a not in hechos and a not in out:
            out[a] = t

    def destino(a, t):
        if t in por_nombre:
            return por_nombre[t]
        g = re.match(r"^(?:L_|l)?0?([0-9a-fA-F]{4})h?$", t)
        if not g:
            return None
        d = int(g.group(1), 16)
        for q in ([m] if C.MODULOS[m][2] <= d < C.MODULOS[m][2] + C.MODULOS[m][1] else []) + C.EN_RAM:
            if (q, d) in nom:
                return q, d
        return None, d

    reg = None                                           # el registro del VDP que toca por el puerto 9B
    val = None                                           # lo ultimo cargado en A
    for i, (a, ins, _c) in enumerate(lin):
        g = re.match(r"^ld a,0([0-9a-f]{2})h$", ins)
        antes, val = val, int(g.group(1), 16) if g else (0 if ins == "xor a" else None if not ins.startswith("out") else val)
        if ins == "out (099h),a" and val is not None and val & 0x80:
            v = next((x[1] for x in lin[max(0, i - 3):i - 1][::-1] if x[1].startswith("ld a,") or x[1] == "xor a"), "")
            g = re.match(r"^ld a,0([0-9a-f]{2})h$", v)
            n = 0 if v == "xor a" else int(g.group(1), 16) if g else None
            pon(a, "R#%d%s" % (val & 63, "" if n is None else " = %d" % n))
            if val & 63 == 17 and n is not None:
                reg = n & 63
        elif ins == "out (09bh),a" and reg is not None:
            pon(a, "R#%d, %s" % (reg, V.REGISTROS.get(reg, "")))
            reg = reg + 1 if reg < 46 else None
        elif ins == "out (09ah),a":
            pon(a, "un byte de la paleta")
        elif ins == "out (098h),a":
            pon(a, "a la VRAM")
        elif ins == "in a,(099h)":
            pon(a, "el registro de estado")
        g = RE_SALTO.match(ins)
        if g:
            op, cond, t = g.groups()
            q = destino(a, t)
            if q:
                n, fr = nom.get(q, ("", "")) if q[0] else ("", V.BIOS.get(q[1], ""))
                if fr and (op == "call" or cond or op == "jp"):
                    pon(a, fr)
                if op == "call":
                    if n in ("espera_vdp",):
                        reg = 32
                    elif n in ("prepara_orden", "prepara_final"):
                        reg = 46
                    elif not n.startswith("espera"):
                        reg = None
            continue
        for g in RE_DIR.finditer(ins):
            t = V.nombre(int(g.group(1), 16))
            if t:
                pon(a, t)
                break
        g = re.match(r"^ld bc,0(c0[0-9a-f]{2}|c1[0-9a-f]{2})h$", ins)
        if g and int(g.group(1), 16) in V.VARS:
            pon(a, V.nombre(int(g.group(1), 16)))
        g = re.match(r"^ld hl,0(c[01][0-9a-f]{2})h$", ins)
        if g and V.nombre(int(g.group(1), 16)):
            pon(a, V.nombre(int(g.group(1), 16)))
        g = re.match(r"^ld bc,0([0-9a-f]{4})h$", ins)
        if g and 9 < int(g.group(1), 16) < 0x8000 and [x[1] for x in lin[i + 1:i + 3]] == ["xor a", "sbc hl,bc"]:
            v = int(g.group(1), 16)
            pon(a, "0x%04X, el final de las fichas" % v if v in (0x7600, 0x79FF, 0x75FF, 0x7A7F) else "%d" % v)
        g = SUMA.match(ins)
        if g and i + 1 < len(lin) and lin[i + 1][1] == "add hl,bc":
            v = int(g.group(1), 16)
            if v >= 0x8000:
                pon(a, "%d casillas atras" % (0x10000 - v) if v > 0xFF00 else None)
            elif v == 0x20:
                pon(a, "una fila mas abajo")
            elif v == 0x10:
                pon(a, "la ficha siguiente")
    ult = None                                           # la variable del BASIC que hay en A, para decir que se le pregunta
    for a, ins, _c in lin:
        g = re.match(r"^ld a,\(0(c[01][0-9a-f]{2})h\)$", ins)
        if g:
            ult = V.VARS.get(int(g.group(1), 16))
        elif re.match(r"^cp 0[0-9a-f]{2}h$", ins):
            if ult:
                pon(a, "%s: %d?" % (ult, int(ins[4:6], 16)))
        elif not re.match(r"^(ld [bcdehl],a|jr n?[zc],|jp n?[zc],)", ins):
            ult = None
    i = 0
    while i < len(lin):
        for pat, com in MODISMOS:
            if i + len(pat) <= len(lin) and all(re.fullmatch(rx, lin[i + k][1]) for k, rx in enumerate(pat)):
                for k, t in enumerate(com):
                    pon(lin[i + k][0], t)
                i += len(pat) - 1
                break
        i += 1
    return out


def main(argv):
    nom = nombres()
    total = 0
    for m in C.ORDEN:
        out = propuestas(m, nom) if os.path.exists(ver.ruta(m)) else {}
        total += len(out)
        print("%s: %d comentarios automaticos" % (m, len(out)))
        if "--escribe" in argv:
            with open(os.path.join(RAIZ, "src", m + ".notes"), "w", encoding="utf-8", newline="\n") as f:
                f.write("\n".join(M.lee(m) + [INI] + ["C %#06x %s" % (a, t) for a, t in sorted(out.items())]) + "\n")
    print("total %d" % total)


if __name__ == "__main__":
    main(sys.argv)
