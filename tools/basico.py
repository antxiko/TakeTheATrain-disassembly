#!/usr/bin/env python3
"""El programa en BASIC del banco 1, de bytes a texto y de texto a bytes.

El ordenador lo encuentra por la cabecera de 0x8000 (AB y, en el quinto puntero, 0x8020) y lo ejecuta desde la ROM. Cada linea: donde empieza la
siguiente (dos bytes), su numero (dos bytes), lo que dice y un 0. Las palabras del BASIC van en uno o dos bytes, y los numeros, ya convertidos.

    basico.py                lo imprime como lo ensenaria LIST
    basico.py bas FICHERO    lo escribe
    basico.py variables      donde queda cada variable en la memoria (linea 1010: la zona empieza en 0xC000)
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402

RAIZ = F.RAIZ
ORG, INICIO = 0x8000, 0x8021
BANCO = F.ROM[0x4000:0x8000]
T = {0x81: "END", 0x82: "FOR", 0x83: "NEXT", 0x84: "DATA", 0x85: "INPUT", 0x86: "DIM", 0x87: "READ", 0x88: "LET", 0x89: "GOTO",
     0x8A: "RUN", 0x8B: "IF", 0x8C: "RESTORE", 0x8D: "GOSUB", 0x8E: "RETURN", 0x8F: "REM", 0x90: "STOP", 0x91: "PRINT", 0x92: "CLEAR",
     0x93: "LIST", 0x94: "NEW", 0x95: "ON", 0x96: "WAIT", 0x97: "DEF", 0x98: "POKE", 0x99: "CONT", 0x9A: "CSAVE", 0x9B: "CLOAD",
     0x9C: "OUT", 0x9D: "LPRINT", 0x9E: "LLIST", 0x9F: "CLS", 0xA0: "WIDTH", 0xA1: "ELSE", 0xA2: "TRON", 0xA3: "TROFF", 0xA4: "SWAP",
     0xA5: "ERASE", 0xA6: "ERROR", 0xA7: "RESUME", 0xA8: "DELETE", 0xA9: "AUTO", 0xAA: "RENUM", 0xAB: "DEFSTR", 0xAC: "DEFINT",
     0xAD: "DEFSNG", 0xAE: "DEFDBL", 0xAF: "LINE", 0xB0: "OPEN", 0xB1: "FIELD", 0xB2: "GET", 0xB3: "PUT", 0xB4: "CLOSE", 0xB5: "LOAD",
     0xB6: "MERGE", 0xB7: "FILES", 0xB8: "LSET", 0xB9: "RSET", 0xBA: "SAVE", 0xBB: "LFILES", 0xBC: "CIRCLE", 0xBD: "COLOR", 0xBE: "DRAW",
     0xBF: "PAINT", 0xC0: "BEEP", 0xC1: "PLAY", 0xC2: "PSET", 0xC3: "PRESET", 0xC4: "SOUND", 0xC5: "SCREEN", 0xC6: "VPOKE", 0xC7: "SPRITE",
     0xC8: "VDP", 0xC9: "BASE", 0xCA: "CALL", 0xCB: "TIME", 0xCC: "KEY", 0xCD: "MAX", 0xCE: "MOTOR", 0xCF: "BLOAD", 0xD0: "BSAVE",
     0xD1: "DSKO$", 0xD2: "SET", 0xD3: "NAME", 0xD4: "KILL", 0xD5: "IPL", 0xD6: "COPY", 0xD7: "CMD", 0xD8: "LOCATE", 0xD9: "TO",
     0xDA: "THEN", 0xDB: "TAB(", 0xDC: "STEP", 0xDD: "USR", 0xDE: "FN", 0xDF: "SPC(", 0xE0: "NOT", 0xE1: "ERL", 0xE2: "ERR",
     0xE3: "STRING$", 0xE4: "USING", 0xE5: "INSTR", 0xE7: "VARPTR", 0xE8: "CSRLIN", 0xE9: "ATTR$", 0xEA: "DSKI$", 0xEB: "OFF",
     0xEC: "INKEY$", 0xED: "POINT", 0xEE: ">", 0xEF: "=", 0xF0: "<", 0xF1: "+", 0xF2: "-", 0xF3: "*", 0xF4: "/", 0xF5: "^", 0xF6: "AND",
     0xF7: "OR", 0xF8: "XOR", 0xF9: "EQV", 0xFA: "IMP", 0xFB: "MOD", 0xFC: "\\"}
F2 = {0x81: "LEFT$", 0x82: "RIGHT$", 0x83: "MID$", 0x84: "SGN", 0x85: "INT", 0x86: "ABS", 0x87: "SQR", 0x88: "RND", 0x89: "SIN",
     0x8A: "LOG", 0x8B: "EXP", 0x8C: "COS", 0x8D: "TAN", 0x8E: "ATN", 0x8F: "FRE", 0x90: "INP", 0x91: "POS", 0x92: "LEN", 0x93: "STR$",
     0x94: "VAL", 0x95: "ASC", 0x96: "CHR$", 0x97: "PEEK", 0x98: "VPEEK", 0x99: "SPACE$", 0x9A: "OCT$", 0x9B: "HEX$", 0x9C: "LPOS",
     0x9D: "BIN$", 0x9E: "CINT", 0x9F: "CSNG", 0xA0: "CDBL", 0xA1: "FIX", 0xA2: "STICK", 0xA3: "STRIG", 0xA4: "PDL", 0xA5: "PAD",
     0xA6: "DSKF", 0xA7: "FPOS", 0xA8: "CVI", 0xA9: "CVS", 0xAA: "CVD", 0xAB: "EOF", 0xAC: "LOC", 0xAD: "LOF", 0xAE: "MKI$", 0xAF: "MKS$",
     0xB0: "MKD$"}
PALABRAS = sorted([(p, bytes([b])) for b, p in T.items()] + [(p, bytes([0xFF, b])) for b, p in F2.items()], key=lambda q: -len(q[0]))
CON_LINEA = {"GOTO", "GOSUB", "THEN", "ELSE", "RESTORE", "RETURN", "RESUME"}

# el juego de caracteres japones del MSX, de 0x80 en adelante
KANA = ("♠♥♣♦○●をぁぃぅぇぉゃゅょっ" "\0あいうえおかきくけこさしすせそ" "\0。「」、・ヲァィゥェォャュョッ" "ーアイウエオカキクケコサシスセソ"
        "タチツテトナニヌネノハヒフヘホマ" "ミムメモヤユヨラリルレロワン゛゜" "たちつてとなにぬねのはひふへほま" "みむめもやゆよらりるれろわん\0\0")
GRAFICOS = {0x41 + i: c for i, c in enumerate("月火水木金土日年円時分秒百千万π┴┬┤├┼│─┌┐└┘╳大中小")}      # los que van con un 1 delante
A_LETRA = {0x80 + i: c for i, c in enumerate(KANA) if c != "\0"}
A_BYTE = {c: b for b, c in A_LETRA.items()}


def letras(b):
    """Bytes del juego japones a texto."""
    o, i = "", 0
    while i < len(b):
        if b[i] == 1:
            o += GRAFICOS[b[i + 1]]
            i += 2
            continue
        o += chr(b[i]) if 0x20 <= b[i] < 0x7F else A_LETRA[b[i]]
        i += 1
    return o


def bytes_de(t):
    g = {c: bytes([1, b]) for b, c in GRAFICOS.items()}
    return b"".join(g[c] if c in g else bytes([ord(c)]) if ord(c) < 0x7F else bytes([A_BYTE[c]]) for c in t)


SONORA = dict(zip("かきくけこさしすせそたちつてとはひふへほカキクケコサシスセソタチツテトハヒフヘホウ", "がぎぐげござじずぜぞだぢづでどばびぶべぼガギグゲゴザジズゼゾダヂヅデドバビブベボヴ"))
SEMI = dict(zip("はひふへほハヒフヘホ", "ぱぴぷぺぽパピプペポ"))


def junta(t):
    """Con el dakuten y el handakuten en su letra, como se escribe hoy."""
    o = ""
    for c in t:
        if c == "゛" and o and o[-1] in SONORA:
            o = o[:-1] + SONORA[o[-1]]
        elif c == "゜" and o and o[-1] in SEMI:
            o = o[:-1] + SEMI[o[-1]]
        else:
            o += c
    return o


def real(d):
    """Un numero con decimales: signo y exponente, y dos cifras por byte."""
    v = d[1:].hex().rstrip("0")
    e = (d[0] & 0x7F) - 64
    return "." + "0" * -e + v if e < 0 else (v[:e] + "." + v[e:]).rstrip(".")


def trozos(d):
    """(posicion, bytes, texto) de cada pieza de una linea."""
    i, cita, literal = 0, False, None
    while i < len(d):
        c, a = d[i], i
        if cita or literal:
            if c == 0x22:
                cita = not cita
            if literal == "DATA" and not cita and c == 0x3A:
                literal = None
                continue
            n = 2 if c == 1 else 1
            i += n
            yield a, d[a:i], letras(d[a:i])
            continue
        if c == 0x22:
            cita, i, t = True, i + 1, '"'
        elif c in (0x0E, 0x1C):
            i, t = i + 3, str(d[i + 1] | d[i + 2] << 8)
        elif c == 0x0F:
            i, t = i + 2, str(d[i + 1])
        elif c == 0x0C:
            i, t = i + 3, "&H%X" % (d[i + 1] | d[i + 2] << 8)
        elif 0x11 <= c <= 0x1A:
            i, t = i + 1, str(c - 0x11)
        elif c == 0x1F:
            i, t = i + 9, real(d[i + 1:i + 9]) + "#"
        elif c == 0x1D:
            i, t = i + 5, real(d[i + 1:i + 5])
        elif c == 0xFF:
            i, t = i + 2, F2[d[i + 1]]
        elif d[i:i + 3] == b"\x3a\x8f\xe6":
            i, t, literal = i + 3, "'", "REM"
        elif d[i:i + 2] == b"\x3a\xa1":
            i, t = i + 2, "ELSE"
        elif c in T:
            i, t = i + 1, T[c]
            literal = t if t in ("REM", "DATA") else None
        elif 0x20 <= c < 0x7F:
            i, t = i + 1, chr(c)
        else:
            raise ValueError("%02X en %d" % (c, i))
        yield a, d[a:i], t


def texto(b):
    return "".join(t for _, _, t in trozos(b))


def tokeniza(t):
    """Lo contrario: una linea de texto, sin el numero, a bytes, como la guardaria el BASIC al teclearla."""
    o, i, linea = b"", 0, False
    while i < len(t):
        c = t[i]
        if c == '"':
            f = t.find('"', i + 1)
            f = len(t) if f < 0 else f + 1
            o += bytes_de(t[i:f])
            i, linea = f, False
        elif c == "'":
            return o + b"\x3a\x8f\xe6" + bytes_de(t[i + 1:])
        elif t.startswith("&B", i):                                     # en binario se guarda tal como se escribe
            f = i + 2
            while f < len(t) and t[f] in "01":
                f += 1
            o += t[i:f].encode()
            i = f
        elif t.startswith("&H", i):
            f = i + 2
            while f < len(t) and t[f] in "0123456789ABCDEF":
                f += 1
            o += b"\x0c" + int(t[i + 2:f], 16).to_bytes(2, "little")
            i = f
        elif c.isdigit() or c == "." and t[i + 1:i + 2].isdigit():
            if o[-1:].isalpha() and not linea:                         # la cifra de un nombre de variable
                o += c.encode()
                i += 1
                continue
            f = i
            while f < len(t) and (t[f].isdigit() or t[f] == "."):
                f += 1
            n = t[i:f]
            if "." in n:
                e, m = n.split(".")
                e = e.lstrip("0")
                ceros = 0 if e else len(m) - len(m.lstrip("0"))            # .05 lleva el exponente a -1
                o += b"\x1d" + bytes([0x40 + len(e) - ceros]) + bytes.fromhex((e + m[ceros:]).ljust(6, "0"))
            elif linea:
                o += b"\x0e" + int(n).to_bytes(2, "little")
            else:
                if int(n) > 32767:                                     # no cabe en un entero: con decimales, aunque no los tenga
                    o += b"\x1d" + bytes([0x40 + len(n)]) + bytes.fromhex(n.ljust(6, "0"))
                    i = f
                    continue
                n = int(n)
                o += bytes([0x11 + n]) if n < 10 else bytes([0x0F, n]) if n < 256 else b"\x1c" + n.to_bytes(2, "little")
            i = f
        else:
            for p, b in PALABRAS:
                if t.startswith(p, i):
                    i += len(p)
                    o += b"\x3a\xa1" if p == "ELSE" else b
                    linea = p in CON_LINEA
                    if p == "REM":
                        return o + bytes_de(t[i:])
                    if p == "DATA":
                        return o + bytes_de(t[i:])
                    break
            else:
                o += c.encode()
                i += 1
                linea = linea and c in ", "
    return o


def lineas(d=BANCO):
    """[(direccion, numero, bytes de lo que dice)] y donde acaba el programa."""
    r, a = [], INICIO
    while True:
        o = a - ORG
        sig = d[o] | d[o + 1] << 8
        if not sig:
            return r, a + 2
        assert d[sig - ORG - 1] == 0
        r.append((a, d[o + 2] | d[o + 3] << 8, d[o + 4:sig - ORG - 1]))
        a = sig


def listado():
    return "".join("%d %s\n" % (n, texto(b)) for _, n, b in lineas()[0])


def programa(t):
    """El texto entero a los bytes que hay en la ROM desde INICIO."""
    a, o = INICIO, b""
    for ln in t.split("\n"):
        if ln:
            n, _, r = ln.partition(" ")
            b = tokeniza(r)
            a += 5 + len(b)
            o += a.to_bytes(2, "little") + int(n).to_bytes(2, "little") + b + b"\0"
    return o + b"\0\0"


def variables():
    """{nombre: direccion de su valor}: las que se dan de alta en las lineas 10020 a 10110, en ese orden."""
    a, r = 0xC000, {}
    for _, n, b in lineas()[0]:
        if 10020 <= n <= 10110:
            for x in texto(b).split(":"):
                r[x.split("=")[0]] = a + 3
                a += 5
    return r


def comentarios():
    """{linea: [comentarios]} de src/basic.mano: `21010 texto`; una linea que empieza por = es una cabecera de la siguiente."""
    r, cab = {}, []
    with open(os.path.join(RAIZ, "src", "basic.mano"), encoding="utf-8") as f:
        for ln in f.read().splitlines():
            if ln.startswith("="):
                cab.append(ln)
            elif ln.strip():
                n, t = ln.split(" ", 1)
                r.setdefault(int(n), []).extend(cab + [t])
                cab = []
    return r


def usr():
    """{direccion: lo que hace} de las rutinas que se llaman con USR."""
    import mano as M
    r = {0x156: "BIOS KILBUF: olvida las teclas que esten esperando"}
    for ln in M.lee("b04_C780"):
        p = ln.split(None, 3)
        if p[0] == "L" and int(p[1], 16) < 0xC8F0:
            r[int(p[1], 16)] = (p[2], p[3] if len(p) > 3 else "")
    return r


def escribe(ruta):
    com, u = comentarios(), usr()
    ls, fin = lineas()
    o = ["", "; El programa en BASIC, en la ventana 0x8000. Cada linea lleva encima lo que dice, tal como lo ensena LIST, y lo que hace.", "", "\torg 08000h", "",
         "\tdefb 041h,042h\t; 8000  AB: es un cartucho", "\tdefw 00000h,00000h,00000h\t; 8002  ni INIT, ni CALL, ni aparato", "\tdefw 08020h\t; 8008  TEXT: el programa en BASIC",
         "\tdefs 22,000h\t; 800a", "\tdefb 000h\t; 8020  un 0 antes de la primera linea"]

    def filas(b, a):
        for i in range(0, len(b), 24):
            o.append("\tdefb " + ",".join("0%02xh" % x for x in b[i:i + 24]) + "\t; %04x" % (a + i))
    for a, n, b in ls:
        t = texto(b)
        o.append("")
        for c in com.get(n, ()):
            o.append("; " + (c.strip("= ") if c.startswith("=") else "> " + c))
            if c.startswith("="):
                o[-1] = "; " + "-" * 70 + "\n; " + c.strip("= ") + "\n; " + "-" * 70
        o.append("; %d %s" % (n, t))
        for x in dict.fromkeys(int(q, 16) for q in re.findall(r"USR=&H([0-9A-F]+)", t)):
            v = u[x]
            o.append(";     %04X %s" % (x, v if isinstance(v, str) else "%s: %s" % v))
        o.append("LINEA_%d:" % n)
        o.append("\tdefw 0%04xh,%d\t; %04x  la linea siguiente y el numero de esta" % (a + 5 + len(b), n, a))
        filas(b + b"\0", a + 4)
    o += ["", "\tdefw 00000h\t; %04x  no hay mas lineas" % (fin - 2), "",
          "; " + "-" * 70, "; DATOS relleno_basic: Relleno, lo que habia en la memoria al grabar la ROM", ";   %#06x..0xc000  (%d bytes)" % (fin, 0xC000 - fin), "; " + "-" * 70, "DATA_relleno_basic:"]
    filas(BANCO[fin - ORG:], fin)
    with open(ruta, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(o) + "\n")
    print("%s: %d lineas de BASIC, %d bytes; %d comentadas a mano" % (ruta, len(ls), fin - INICIO, len(com)))


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    if sys.argv[1:2] == ["bas"]:
        with open(sys.argv[2], "w", encoding="utf-8", newline="\n") as f:
            f.write(listado())
    elif sys.argv[1:2] == ["variables"]:
        for v, a in variables().items():
            print("%-3s %04X" % (v, a))
    else:
        sys.stdout.write(listado())
