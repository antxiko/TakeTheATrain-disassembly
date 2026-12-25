#!/usr/bin/env python3
"""Los textos del juego, leidos de la ROM con las letras del cartucho, y tools/traducciones.tsv, que los traduce.

    textos.py        comprueba que cada original es lo que hay en su direccion y que no falta ninguno
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import basico as B  # noqa: E402
import cartucho as C  # noqa: E402
import formatos as F  # noqa: E402

# lo que las letras de este cartucho dibujan en los codigos bajos (banco 2, 0x6000), que no es lo del MSX
SIGNOS = {0x01: "人", 0x07: "日", 0x08: "年", 0x09: "円", 0x0A: "時", 0x0B: "分", 0x0C: "秒", 0x0D: "百", 0x0E: "千", 0x0F: "万", 0x1A: "Q ", 0x80: "ポ"}
# (trozo, desde, hasta) de las zonas de texto; los mensajes van de doce en doce bytes
ZONAS = [("b05", 0x8086, 0x80B3), ("b04_C780", 0xD0FA, 0xD175), ("b04_C780", 0xD2F9, 0xD2FE), ("b04_C780", 0xD50C, 0xD51C), ("b04_C780", 0xD67D, 0xD682),
         ("b04_C780", 0xD699, 0xD6A8), ("b04_C780", 0xD848, 0xD857), ("b04_C780", 0xD87F, 0xD8A4), ("b04_C780", 0xD8CC, 0xD8F3), ("b04_C780", 0xD9D6, 0xDA47),
         ("b04_C780", 0xDA62, 0xDA6D), ("b04_C780", 0xDA81, 0xDA8F), ("b04_C780", 0xDAB7, 0xDACC), ("b04_C780", 0xDAF4, 0xDB0B), ("b04_C780", 0xDB33, 0xDB3E),
         ("b04_C780", 0xDB52, 0xDB5F), ("b04_C780", 0xDB76, 0xDB88), ("b03_3E00", 0x49EA, 0x49EE), ("b03_3E00", 0x5189, 0x5191), ("b03_3E00", 0x52AC, 0x52B4),
         ("b03_3E00", 0x52B6, 0x52CD), ("b03_3E00", 0x5A05, 0x5A0B), ("b03_3E00", 0x5B2E, 0x5B37), ("b03_3E00", 0x5B40, 0x5B54), ("b03_3E00", 0x5E3D, 0x5E47)]


def lee(m, a, fin=b"\0"):
    o, n, g, _ = C.MODULOS[m]
    b = F.ROM[o + a - g:o + n]
    return b[:b.index(fin)]


def letras(b):
    return B.junta("".join(SIGNOS.get(c) or (chr(c) if 32 <= c < 127 else B.A_LETRA[c]) for c in b))


def en_la_rom():
    """{trozo:direccion: texto}."""
    r = {}
    for m, a, z in ZONAS:
        while a < z:
            b = lee(m, a)
            if b.strip(b" "):
                r["%s:%04X" % (m, a)] = letras(b)
            a += len(b) + 1
    for k in range(1, 17):
        a = 0x6113 + 12 * k
        r["b03_3E00:%04X" % a] = letras(lee("b03_3E00", a)).strip() + " / " + letras(lee("b03_3E00", a + 6)).strip()
    return r


def traducciones():
    with open(os.path.join(F.RAIZ, "tools", "traducciones.tsv"), encoding="utf-8") as f:
        return [ln.rstrip("\n").split("\t") for ln in f if not ln.startswith("#")]


def pela(t):
    return re.sub(r"\s+", " ", t.replace("Ｑ", "Q").replace(" / ", "/")).strip()


def main():
    rom, tr, mal = en_la_rom(), traducciones(), 0
    dichas = {q: o for q, o, _e, _i in tr if not q.startswith("img:")}
    for q, t in rom.items():
        if q not in dichas:
            print("sin traducir: %s %s" % (q, t))
            mal += 1
        elif pela(t) != pela(dichas[q]):
            print("distinto: %s ROM %r, tabla %r" % (q, t, dichas[q]))
            mal += 1
    mal += sum(1 for q in dichas if q not in rom and print("no esta en la ROM:", q) is None)
    print("%d textos en la ROM y %d dibujados; %d fallos" % (len(rom), len(tr) - len(dichas), mal))
    return 1 if mal else 0


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    sys.exit(main())
