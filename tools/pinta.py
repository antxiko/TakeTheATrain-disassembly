"""Las pantallas del juego, dibujadas desde la ROM: cada funcion hace lo que hace la rutina que nombra, sobre un lienzo de 256 x 212 indices.

`Estado` es lo que el juego guarda en la memoria: el mapa, las fichas y las variables. Se puede empezar con el de la ROM (partida nueva) o con el de
una maquina en marcha, que es como coteja tools/coteja.py lo dibujado con la VRAM.
"""
import os
import sys

import numpy as np
from PIL import Image

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import basico as B  # noqa: E402
import cartucho as C  # noqa: E402
import formatos as F  # noqa: E402

DIBUJOS = 0x8000                                         # banco 2: 256 dibujos y 256 letras de 8 x 8, 128 bytes por linea
VAR = B.variables()


def rom(m, a, n):
    o, _, g, _ = C.MODULOS[m]
    return F.ROM[o + a - g:o + a - g + n]


def puntos(b, ancho):
    a = np.frombuffer(b, np.uint8)
    return np.dstack([a >> 4, a & 15]).reshape(-1, ancho)


HOJA = puntos(F.ROM[DIBUJOS:DIBUJOS + 0x4000], 256)
PIEZAS = puntos(rom("b05", 0x830B, 0x1460) + bytes(0x4000 - 0x1460), 256)     # las del rotulo tapan los dibujos


def pieza(n, hoja=HOJA):
    n = int(n)
    return hoja[(n >> 5) * 8:(n >> 5) * 8 + 8, (n & 31) * 8:(n & 31) * 8 + 8]


def letra(n):
    return pieza(256 + n)


# ---------------------------------------------------------------- los colores
def _paleta(b):
    return [((b[2 * i] >> 4) & 7, b[2 * i + 1] & 7, b[2 * i] & 7) for i in range(16)]


PALETA = _paleta(rom("b05", 0x81CD, 32))
GRISES = [(k,) * 3 for k in range(8)] + PALETA[8:]            # b06:8028: ocho grises; los colores 8 a 15 no los toca
# el color 10, el del suelo, segun la hora (b03:4A04 a 4A41): (desde la hora, (rojo, verde, azul))
HORAS = [(5, (1, 0, 7), "amanecer"), (7, (5, 5, 1), "dia"), (17, (7, 2, 1), "tarde"), (19, (0, 0, 0), "noche")]


def paleta(hora=12):
    p = list(PALETA)
    p[10] = [c for h, c, _ in HORAS if hora >= h][-1] if hora >= 5 else HORAS[-1][1]
    return p


def imagen(a, pal=None, escala=1):
    t = np.array([[c * 255 // 7 for c in x] for x in (pal or PALETA)], np.uint8)
    im = Image.fromarray(t[a])
    return im.resize((im.width * escala, im.height * escala), Image.NEAREST) if escala != 1 else im


# ---------------------------------------------------------------- lo que el juego recuerda
class Estado:
    def __init__(self, maquina=None):
        if maquina is None:                              # partida nueva: b04:D388
            self.mapa = np.frombuffer(rom("b00_1E00", 0x1E00, 0x2000), np.uint8).reshape(256, 32).copy()
            self.fichas = bytearray(rom("b00_6E00", 0x6E00, 0xCE0))
            v = rom("b00_6E00", 0x7A80, 80)
            nom = [n for n in VAR if VAR["BM"] <= VAR[n]][:40]
            self.var = {n: 0 for n in VAR}
            self.var.update({n: v[2 * i] | v[2 * i + 1] << 8 for i, n in enumerate(nom)})
            self.dinero = self.var["W1"] * 256 + self.var["W2"]
        else:
            m = maquina
            self.mapa = np.frombuffer(m.trozo(0x1E00, 0x2000), np.uint8).reshape(256, 32).copy()
            self.fichas = bytearray(m.trozo(0x6E00, 0xCE0))
            self.var = {n: (lambda q: q - 65536 if q > 32767 else q)(m.w(a)) for n, a in VAR.items()}
            r = m.trozo(0xC210, 8)
            self.dinero = float("0." + r[1:].hex()) * 10 ** ((r[0] & 127) - 64) * (-1 if r[0] & 128 else 1) if r[0] else 0

    def tren(self, k):
        r = self.fichas[0xC00 + 16 * k:0xC10 + 16 * k]
        return dict(zip(("n", "d", "x", "y", "x1", "y1", "x2", "y2", "tipo", "tm", "x8", "y8", "tp", "tc", "ts", "tr"), r))

    def cuenta(self, a, n):
        return sum(any(self.fichas[a - 0x6E00 + 16 * i:a - 0x6E00 + 16 * i + 2]) for i in range(n))


# ---------------------------------------------------------------- el mapa
CAMUFLAJE = {(23, 130): 0xDB, (15, 127): 0xDA, (18, 75): 0x43, (19, 75): 0x44, (20, 75): 0x49, (21, 75): 0xD8,
             (18, 76): 0xD9, (19, 76): 0x44, (20, 76): 0x43, (21, 76): 0x44}                       # b03:5E52


def camuflado(x, y, t):
    return CAMUFLAJE.get((x, y), t) if t != 0xEC else t


def pega(l, x, y, p, calada=False):
    """HMMM, o LMMM con TIMP: el color 0 no tapa."""
    h, w = p.shape
    if x < 0 or y < 0 or y + h > l.shape[0] or x + w > l.shape[1]:
        return
    d = l[y:y + h, x:x + w]
    d[...] = np.where(p == 0, d, p) if calada else p


def dibuja_mapa(mapa, filas=range(1, 255), camufla=True):
    """El mapa entero, de la columna 1 a la 26."""
    filas = list(filas)
    l = np.zeros((8 * len(filas), 208), np.uint8)
    for i, y in enumerate(filas):
        for x in range(1, 27):
            pega(l, (x - 1) * 8, i * 8, pieza(camuflado(x, y, mapa[y][x]) if camufla else mapa[y][x]))
    return l


def coches(t):
    """[(x, y, dibujo)] de un tren, b03:45BE: la cabeza y la cola; el tren A solo tiene cabeza."""
    if t["tm"] == 2 and t["y"] == 255:
        return []
    cabeza = 0xE0 + t["n"]
    cola = 0xDF if t["n"] == 7 else 0xDB + t["tipo"] + (1 if t["tc"] else 0)
    if t["d"] == 0:
        cabeza = cola = 0xCF
    elif t["tm"]:
        cabeza, cola = cola, cabeza
    r = [(t["x"], t["y"], cabeza)]
    if t["tipo"]:
        r.append((t["x1"], t["y1"], cola))
    return r


def ventana(l, e, trenes=True):
    """b03:4425: 25 filas desde BP, en la linea 8 de la pantalla, y los trenes que caen dentro."""
    bp = e.var["BP"]
    for f in range(25):
        for x in range(1, 27):
            if bp + f < 256:
                pega(l, (x - 1) * 8, (f + 1) * 8, pieza(camuflado(x, bp + f, e.mapa[bp + f][x])))
    for k in range(8) if trenes else ():
        for x, y, n in coches(e.tren(k)):
            if bp <= y <= bp + 24:
                pega(l, (x - 1) * 8, (y - bp + 1) * 8, pieza(camuflado(x, y, n)), True)


# ---------------------------------------------------------------- textos y recuadros
def escribe(l, col, fila, b, calada=False):
    """b04:CA4F y CA5E."""
    for i, c in enumerate(b):
        pega(l, (col + i) * 8, fila * 8, letra(c), calada)
    return col + len(b)


def texto(m, a):
    b = rom(m, a, 64)
    return b[:b.index(0)]


def cifras(n, k):
    """b04:CA84 (tres cifras) y CABF (cinco): con espacios delante."""
    return (b"%*d" % (k, n))[-k:]


def cifras5(n):
    """b04:CABF: el cero no se escribe."""
    return b"%5d" % n if n else b" " * 5


def rect(l, x, y, w, h, c):
    """b04:CA0C, HMMV: un byte son dos puntos del mismo color."""
    l[y:y + h, x:x + w] = c


def marco(l, x0, y0, x1, y1):
    """b04:D7E2: cuatro rayas del color 15."""
    l[y0, x0:x1 + 1] = l[y1, x0:x1 + 1] = 15
    l[y0:y1 + 1, x0] = l[y0:y1 + 1, x1] = 15


def fino(l, x4, y4, n, calada=True):
    pega(l, x4 * 4, y4 * 4, pieza(n), calada)


def lienzo(color=1, ultima=0):
    """La pagina recien borrada (b04:D175): 211 lineas; la ultima se queda como estaba."""
    l = np.full((212, 256), color, np.uint8)
    l[211] = ultima
    return l


# ---------------------------------------------------------------- el panel de la derecha
def orla(l):
    """b03:50B7."""
    escribe(l, 0x1A, 1, texto("b03_3E00", 0x50ED))
    escribe(l, 0x1A, 0x19, texto("b03_3E00", 0x50F4))
    for y in range(2, 0x19):
        escribe(l, 0x1F, y, b"\x12")


def panel(l, e):
    """b03:500D, el de siempre."""
    T = lambda c, f, a: escribe(l, c, f, texto("b03_3E00", a))  # noqa: E731
    v = e.var
    T(0x1A, 2, 0x52AC)
    fino(l, 0x34, 0x0C, 0xE0)
    T(0x1B, 6, 0x52B0)
    T(0x1B, 3, 0x5189)
    T(0x1B, 4, 0x518D)
    y = 0x20 if v["RM"] else 0x18
    l[y:y + 8, 0xD8:0xF0] ^= 15                          # LMMV con TXOR
    escribe(l, 0x1B, 7, cifras(v["AC"] * 10, 3) + b"t")
    orla(l)
    T(0x1A, 0x0B, 0x52C7)
    T(0x1B, 0x0C, 0x52B6)
    fino(l, 0x34, 0x18, 0xC1)
    T(0x1B, 0x0D, 0x52BA)
    fino(l, 0x34, 0x1A, 0xC6)
    T(0x1B, 0x0E, 0x52BE)
    fino(l, 0x34, 0x1C, 0xC8)
    if v["DN"]:
        T(0x1B, 0x0F, 0x52C3)
        fino(l, 0x34, 0x1E, 0xCA)


def fecha(l, dia, hora):
    """b03:49B2."""
    escribe(l, 0x1A, 0x16, cifras(dia, 3) + b"\x07")
    escribe(l, 0x1A, 0x17, cifras(hora, 3) + b"\x0A")


def ajustes(l, e, elegido=0, estacion=False, ficha=None, casas=0):
    """b03:55A8: los siete trenes y como tienen el punto (5979) o la estacion (5A0B) del cursor."""
    orla(l)
    for k in range(1, 8):
        pega(l, 0x34 * 4, (4 * k + 4) * 4, pieza(0xE0 + k), True)
    pega(l, 0x36 * 4, (8 + 4 * elegido) * 4, pieza(0xD1))
    if ficha is None:
        return
    if not estacion:
        escribe(l, 0x1A, 2, texto("b03_3E00", 0x5A05))
        for k in range(1, 8):
            fino(l, 0x38, 4 * k + 4, 0xD6 + ficha[1 + k])
    else:
        escribe(l, 0x1A, 2, texto("b03_3E00", 0x5B2E))
        for k in range(1, 8):
            escribe(l, 0x1C, 2 * k + 2, rom("b03_3E00", 0x5B40 + 4 * ficha[1 + k], 3))
        escribe(l, 0x1A, 0x12, texto("b03_3E00", 0x5B34) + cifras(casas, 3))


def cursor(l, e, x, y):
    pega(l, (x - 1) * 8, (y - e.var["BP"] + 1) * 8, pieza(0xEC), True)


def mensaje(l, n):
    """b03:6091."""
    for f in (0, 1):
        escribe(l, 0x1A, 0x14 + f, texto("b03_3E00", 0x6113 + 12 * n + 6 * f))


def pantalla(e, con_fecha=True):
    l = lienzo(1, 1)                                     # b03:421F si borra las 212
    ventana(l, e)
    panel(l, e)
    if con_fecha:
        fecha(l, e.var["DY"], e.var["TI"])
    return l


# ---------------------------------------------------------------- el informe
CUADROS = [((6, 6, 0x5F, 0x0E, 2), (5, 5, 0x64, 0x4C)), ((0x8E, 6, 0x56, 0x0E, 5), (0x8D, 5, 0xE4, 0x51)),
           ((5, 0x54, 0x80, 0x10, 8), (5, 0x54, 0x84, 0xBC)), ((0x8C, 0x54, 0x50, 0x10, 0x0D), (0x8C, 0x54, 0xDC, 0x9C))]
ROTULOS = [(1, 1, 0xD0FA, 1), (0x12, 1, 0xD105, 1), (1, 0x0B, 0xD110, 1), (0x12, 0x0B, 0xD114, 1), (1, 3, 0xD11E, 0), (1, 5, 0xD126, 0), (1, 6, 0xD12E, 0),
           (1, 8, 0xD136, 0), (1, 0x0D, 0xD13E, 0), (1, 0x0E, 0xD142, 0), (1, 0x10, 0xD148, 0), (5, 0x11, 0xD151, 0), (5, 0x12, 0xD156, 0), (1, 0x14, 0xD15B, 0),
           (5, 0x15, 0xD164, 0), (5, 0x16, 0xD169, 0), (0x12, 0x15, 0xD16E, 0)]


def informe(e, con_fecha=True):
    """b04:CEF3 y lo que escriben D42A, D471, 5BC2, 5CFB y 5E03."""
    l, v = lienzo(1), e.var
    for (x, y, w, h, c), r in CUADROS:
        rect(l, x & ~1, y, w & ~1, h, c)
        marco(l, *r)
        if c == 0x0D:                                    # el ultimo recuadro lleva dos rayas mas
            marco(l, 0x8C, 0x74, 0xDC, 0x9C)
            marco(l, 0x8C, 0x74, 0xB4, 0x9C)
    T = lambda c, f, b: escribe(l, c, f, b)              # noqa: E731
    for c, f, a, cal in ROTULOS:
        escribe(l, c, f, texto("b04_C780", a), bool(cal))
    yx = 100 - int(v["YR"] / 225 * 10) * 10
    T(9, 3, cifras(v["RN"], 3))
    T(9, 5, cifras(e.cuenta(0x6E00, 128), 3))
    T(9, 6, cifras(e.cuenta(0x7600, 64), 3))
    T(8, 8, cifras(yx, 3) + b"%")
    T(8, 0x0E, dinero(e.dinero) + b"0")
    for f, n in ((0x11, "Q1"), (0x12, "Q2"), (0x15, "Q3"), (0x16, "Q4")):
        T(9, f, cifras5(v[n]) + b"0")
    T(9, 0x10, cifras5(v["Q0"]) + b"0")
    T(9, 0x14, cifras5(v["QP"]) + b"0")
    compra = False
    for k in range(1, 7):
        t, g = e.tren(k), 4 if k < 5 else 6
        a, b = 0xE0 + k, 0xDC if k < 5 else 0xDD + (1 if t["tc"] else 0)
        if t["d"] == 0:
            a = b = 0xCD
        for x4, n in ((0x25, a), (0x27, b)):
            pega(l, x4 * 4, (2 * k + g) * 4, pieza(n))
        fila = k + (2 if k < 5 else 3)
        if t["tm"] == 2:
            compra = True
            T(0x16, fila, texto("b03_3E00", 0x5E3D))
        else:
            n = t["tp"] * 10 if k < 5 else (250 if t["tc"] else 0)
            T(0x16, fila, cifras(n, 3) + b" ")
            T(0x1A, fila, b"\x01" if k < 5 else b"t")
    T(0x13, 0x0D, texto("b04_C780", 0xD50C if compra else 0xD514))
    if con_fecha:
        fecha(l, v["DY"], v["TI"])
    return l


def dinero(z):
    """b04:D51F: el signo y las cifras, en seis sitios; con seis cifras el signo no cabe. El 0 de detras lo pone quien llama."""
    z = int(z)
    return b"%6d" % abs(z) if abs(z) >= 100000 else b"%6s" % ((b"-" if z < 0 else b" ") + b"%d" % abs(z))


# ---------------------------------------------------------------- las demas pantallas
def titulo():
    """b05:8006: el rotulo, de 26 x 11 piezas, y las dos lineas."""
    l = lienzo(1)
    m = rom("b05", 0x81ED, 286)
    for i, n in enumerate(m):
        pega(l, (3 + i % 26) * 8, (4 + i // 26) * 8, pieza(n, PIEZAS))
    escribe(l, 3, 0x12, texto("b05", 0x8086))
    escribe(l, 7, 0x14, texto("b05", 0x80A1))
    return l


def fotografia():
    """b06:8000 y b07:8000: 180 lineas y 16 bytes de la siguiente."""
    b = rom("b06", 0x8045, 0x3000) + rom("b07", 0x8011, 0x2A10)
    l = lienzo(1)
    a = puntos(b, 32)
    l[:180] = puntos(b[:180 * 128], 256)
    l[180, :32] = a[-1]
    return l


def pregunta(l, col, a, fondo=8):
    """El recuadro de abajo, b04:D7A9, con su pregunta."""
    rect(l, 0x30, 0xBC, 0x98, 0x10, fondo)
    marco(l, 0x30, 0xBC, 0xC8, 0xCC)
    escribe(l, col, 0x18, texto("b04_C780", a), True)
    return l


def pausa():
    l = lienzo(1)
    rect(l, 0x30, 0x54, 0x90, 0x10, 8)
    marco(l, 0x30, 0x54, 0xC0, 0x64)
    escribe(l, 8, 0x0B, texto("b04_C780", 0xD848), True)
    return l


def grabar(ok=False):
    l = lienzo(1)
    rect(l, 0x10, 0x40, 0xE0, 0x18, 8)
    marco(l, 0x10, 0x40, 0xF0, 0x58)
    escribe(l, 8, 9, texto("b04_C780", 0xD87F), True)
    escribe(l, 6, 0x0C, texto("b04_C780", 0xD88F))
    if ok:
        escribe(l, 0x0A, 0x0E, texto("b04_C780", 0xDB52))
    return l


FINALES = {"presidente": (6, 0xD8CC), "tren_a": (6, 0xDAB7), "plazo": (5, 0xDAF4), "dinero": (0x0B, 0xDB33)}


def final_malo(l, cual):
    """b04:D70C y el rotulo, encima de lo que hubiera."""
    rect(l, 0x20, 0x40, 0xC0, 0x28, 8)
    marco(l, 0x20, 0x40, 0xE0, 0x68)
    col, a = FINALES[cual]
    escribe(l, col, 9, texto("b04_C780", a), True)
    escribe(l, 7, 0x0B, texto("b04_C780", 0xD8E1), True)
    return l


def final_bueno(e, tecla=False):
    """b04:D8F3. Los numeros de un byte se quedan sin las centenas de mas: railes, dia, estaciones y puntos."""
    l = lienzo(0, 1)
    rect(l, 0x98, 0x40, 0x58, 0x18, 8)
    marco(l, 0x98, 0x40, 0xF0, 0x58)
    l[8:8 + 106, 8:8 + 128] = puntos(rom("b05", 0xA1C4, 106 * 64), 128)
    marco(l, 8, 8, 0x88, 0x72)
    escribe(l, 0x14, 9, texto("b04_C780", 0xD9D6), True)
    escribe(l, 9, 0x0F, texto("b04_C780", 0xD9E0))
    v = e.var
    c = lambda f, a, b: escribe(l, escribe(l, 7, f, texto("b04_C780", a)), f, b)  # noqa: E731
    c(0x11, 0xD9ED, cifras(v["DY"] & 255, 3))
    c(0x12, 0xD9FC, cifras(v["TI"], 3) + b":00")
    c(0x13, 0xDA0B, dinero(e.dinero) + b"0")
    c(0x14, 0xDA1A, cifras(v["RN"] & 255, 3))
    c(0x15, 0xDA29, cifras(v["NS"] & 255, 3))
    c(0x16, 0xDA38, cifras(v["NP"] & 255, 3))
    if tecla:
        escribe(l, 0x0B, 0x18, texto("b04_C780", 0xDA81))
    return l


# ---------------------------------------------------------------- rotulos sueltos del panel
PALETA_NEGRA = np.array([1] + list(range(1, 16)))        # el 0 y el 1 son el mismo negro


def salida(l, hora):
    """b04:D2C9: la hora y スタート."""
    escribe(l, 0x1A, 0x14, cifras(hora, 3) + texto("b04_C780", 0xD2F7))
    escribe(l, 0x1A, 0x15, texto("b04_C780", 0xD2F9))


def presidente_en_marcha(l):
    """Linea 22350 del BASIC y b04:D669: el tren del presidente y ウンコウ."""
    for x4, n in ((0x34, 0xE7), (0x36, 0xDF)):
        fino(l, x4, 0x26, n)
    escribe(l, 0x1B, 0x13, texto("b04_C780", 0xD67D))
