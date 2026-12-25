#!/usr/bin/env python3
"""Un listado por banco, src/atrain_bXX.asm, con los trozos que lleva, cada uno con el org de donde corre; y la vuelta: ensamblarlos.

pasmo no sabe poner en un fichero dos trozos con org distinto y en otro orden, asi que cada trozo se ensambla aparte (lo que hay entre dos
lineas `;#### TROZO`) y se comprueba contra sus bytes; los de los ocho bancos, uno detras de otro, dan la ROM.

    monta.py listado     hace los listados
    monta.py verifica    los ensambla y compara byte a byte
"""
import os
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import cartucho as C  # noqa: E402

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
T = lambda *p: os.path.join(RAIZ, *p)  # noqa: E731
TITULO = "Take the A Train - Artdink / Pony Canyon - MSX2 - MegaROM de 128 KB (ASCII 16 KB) con RAM con pila"
MARCA = ";#### TROZO "


def listado():
    import basico
    for m in C.ORDEN:
        if m == "b01":
            basico.escribe(T("work", "t_b01.asm"))
            continue
        r = subprocess.run([sys.executable, T("tools", "mkasm.py"), T("work", m + ".bin"), "%#06x" % C.MODULOS[m][2], T("work", m + ".trace.json"),
                            T("src", m + ".notes"), T("work", "msx.sym"), T("work", "t_%s.asm" % m), "%s - %s" % (m, C.MODULOS[m][3])],
                           capture_output=True, text=True)
        if r.returncode:
            sys.exit(r.stderr)
        sys.stdout.write(r.stdout)
    for b in C.BANCOS:
        ts = C.trozos(b)
        o = ["; " + "=" * 74, "; " + TITULO, "; Banco %d" % int(b[1:], 16), "; " + "=" * 74,
             "; Los trozos de este banco, en el orden en que estan en la ROM. Cada uno se ensambla aparte, con su org:"]
        for m in ts:
            a, n, g, t = C.MODULOS[m]
            o.append(";   %-9s ROM %05X-%05X, corre o se lee en %04X: %s" % (m, a, a + n - 1, g, t))
        o.append("")
        for m in ts:
            o.append(MARCA + m)
            with open(T("work", "t_%s.asm" % m), encoding="utf-8") as f:
                o.append(f.read().rstrip("\n"))
            o.append("")
        with open(T("src", "atrain_%s.asm" % b), "w", encoding="utf-8", newline="\n") as f:
            f.write("\n".join(o))


def ensambla(banco):
    """Los bytes de un banco, desde su listado: [(trozo, bytes)]."""
    with open(T("src", "atrain_%s.asm" % banco), encoding="utf-8") as f:
        partes = f.read().split(MARCA)[1:]
    out = []
    for p in partes:
        m, txt = p.split("\n", 1)
        fa, fb = T("work", "v_%s.asm" % m), T("work", "v_%s.bin" % m)
        with open(fa, "w", encoding="utf-8", newline="\n") as f:
            f.write(txt)
        r = subprocess.run(["pasmo", "--bin", fa, fb], capture_output=True, text=True)
        if r.returncode:
            sys.exit("FALLO: pasmo no ensambla %s\n%s" % (m, (r.stdout + r.stderr)[:2000]))
        with open(fb, "rb") as f:
            out.append((m, f.read()))
    return out


def verifica():
    with open(T(C.ROM), "rb") as f:
        rom = f.read()
    todo, mal = b"", 0
    for b in C.BANCOS:
        for m, s in ensambla(b):
            a, n = C.MODULOS[m][:2]
            ok = s == rom[a:a + n]
            mal += not ok
            print("%-9s %5d bytes  %s" % (m, len(s), "OK: byte a byte" if ok else "DIFIERE"))
            todo += s
    with open(T("work", "reensamblada.bin"), "wb") as f:
        f.write(todo)
    print("la ROM entera: %d bytes, %s" % (len(todo), "identica" if todo == rom else "DISTINTA"))
    return 1 if mal or todo != rom else 0


if __name__ == "__main__":
    if sys.argv[1] == "listado":
        listado()
    else:
        sys.exit(verifica())
