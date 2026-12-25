#!/usr/bin/env python3
"""Todo lo que suena, ejecutando el cartucho: la musica y las notas son PLAY del BASIC, por el PSG; los pitidos y el ruido de los trenes, el altavoz de las
teclas (el bit 7 del puerto AA), a golpe de bucle.

Uso: sonidos.py <carpeta> [nombre...]
"""
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import jugador as J  # noqa: E402
import maquina as Q  # noqa: E402
import pruebas as T  # noqa: E402
import psg_sintesis as P  # noqa: E402

RELOJ = 3579545
HZ = RELOJ / Q.CUADRO


def oye(j, tope=60 * 90, calla=30):
    """Graba desde ahora hasta que lleva `calla` cuadros sin que nada cambie. Devuelve (escrituras del PSG por cuadro, cambios del altavoz en segundos)."""
    m = j.m
    m.sonidos()
    t0 = m.reloj
    ps, al, quieto, sono = [], [], 0, False
    for _ in range(tope):
        m.corre(1)
        ev = m.sonidos()
        p = [(r, v) for _, r, v in ev if r < 14]
        ps.append(p)
        al += [((c - t0 & 0xFFFFFFFF) / RELOJ, v) for c, r, v in ev if r == 16]
        suena = any((v & 31) for r, v in p if 8 <= r <= 10) or any(r == 16 for _, r, _ in ev)
        vol = [m.psg[k] & 31 for k in (8, 9, 10)]
        sono = sono or suena
        quieto = 0 if suena or any(v and v != 16 for v in vol) or p else quieto + 1
        if sono and quieto > calla:
            break
    return ps, al


def onda(ps, al, fin=None):
    """Las muestras a 44.100 Hz."""
    w = P.sintetiza(ps, hz=HZ).astype(float) if any(p for p in ps) else np.zeros(int(len(ps) / HZ * P.MUESTREO))
    if al:
        k = 8                                            # ocho medidas por muestra, y la media
        n = len(w) * k
        nivel = np.zeros(n)
        t = [min(int(a * P.MUESTREO * k), n) for a, _ in al] + [n]
        for i, (_, v) in enumerate(al):
            nivel[t[i]:t[i + 1]] = v
        b = nivel.reshape(-1, k).mean(1)
        b = b - np.convolve(b, np.ones(441) / 441, mode="same")
        w = w + b * 20000
    return np.clip(w if fin is None else w[:int(fin * P.MUESTREO)], -32767, 32767)


def recorta(w, cola=0.25):
    q = np.nonzero(np.abs(w) > 200)[0]
    return w[max(0, q[0] - 200):q[-1] + int(cola * P.MUESTREO)] if len(q) else w


def tema():
    j = J.Jugador()
    m = j.m
    m.hasta(0xD830)
    m.corre(20)
    for t, a in (("A", 0xCE67), (None, 0xD682), ("y", 0xDB5F)):
        if t:
            j.aprieta(t)
        m.hasta(a, tope=9000)
        j.aprieta()
        m.corre(3)
    j.aprieta("y")
    m.corre(8)
    j.aprieta()
    return oye(j, calla=40)


def nueva():
    j = J.Jugador()
    j.empieza()
    return j


def _tecla(j, t):
    j.aprieta(t)
    j.lee()
    j.aprieta()


def construir():
    j = nueva()
    j.va("888888" + "22")
    _tecla(j, "r")
    return oye(j)


def quitar():
    j = nueva()
    j.va("888888" + "22" + "r")
    j.pasa(1)
    _tecla(j, "v")
    return oye(j)


def salida():
    j = nueva()
    j.va("8888" + "96321")
    _tecla(j, "1")
    return oye(j)


def cargar():
    j = nueva()
    j.va("8888" + "222")
    _tecla(j, "2")
    return oye(j)


def descargar():
    """El tren 4, al dejar los railes en la estacion del almacen."""
    j = T.hasta_hito("Coge el primer monton")
    j.vigila = False
    while not j.tren(5)["tc"]:
        j.turno()
    while j.tren(5)["y"] != 246:
        j.turno()
    return oye(j, tope=300, calla=400)[0], []            # solo las notas, sin el ruido del tren


def pitido_largo():
    j = nueva()
    for _ in range(3):
        j.turno()
    j.aprieta("ESC")
    j.lee()
    j.m.sonidos()
    r = oye(j, calla=8)
    j.aprieta()
    return r


def pitido_corto():
    j = nueva()
    for _ in range(3):
        j.turno()
    j.aprieta("/")
    j.lee()
    r = oye(j, calla=2)
    return r


def tren_en_marcha():
    j = T.hasta_hito("Coge el primer monton")
    while j.tren(5)["d"] != 8 or j.tren(5)["y"] != 246:
        j.turno()
    ps, al = oye(j, tope=300, calla=400)
    return [[] for _ in ps], al                          # sin las notas de la estacion


def choque():
    j = nueva()
    j.vigila = False
    j.va("8888" + "963211")
    j.m.hasta(0x43E7, tope=200000)                       # el primer ruido, el de la explosion
    j.m.hasta(0xC82E, tope=200000)
    return oye(j, calla=6)


def fanfarria():
    j = J.Jugador()
    J.repite(J.lee_diario(T.G.TECLAS), j.m)
    j.m.hasta(0xD8F3, tope=200000)
    return oye(j, calla=8, tope=60 * 14)


LISTA = {"tema": tema, "fanfarria": fanfarria, "notas_construir": construir, "notas_quitar": quitar, "notas_salida": salida, "notas_cargar": cargar,
         "notas_descargar": descargar, "pitido_largo": pitido_largo, "pitido_corto": pitido_corto, "tren_en_marcha": tren_en_marcha, "choque": choque}


def main(d, solo=()):
    os.makedirs(d, exist_ok=True)
    for n, f in LISTA.items():
        if solo and n not in solo:
            continue
        ps, al = f()
        w = recorta(onda(ps, al))
        r = os.path.join(d, n + ".mp3")
        P.a_mp3(w, r)
        print("%-18s %6.2f s  %6d bytes  PSG %d escrituras, altavoz %d cambios" % (n, len(w) / P.MUESTREO, os.path.getsize(r), sum(map(len, ps)), len(al)), flush=True)


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2:])
