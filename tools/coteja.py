#!/usr/bin/env python3
"""Lo que dibuja tools/pinta.py contra la VRAM del cartucho en marcha: puntos distintos de cada pantalla.

    coteja.py       las pantallas y la partida entera; necesita la BIOS de un MSX2 (tools/maquina.py)
"""
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import jugador as J  # noqa: E402
import pinta as P  # noqa: E402


def vram(m, pagina):
    return P.puntos(bytes(m.vram[pagina * 0x8000:pagina * 0x8000 + 212 * 128]), 256)


def dif(a, b, m=None):
    """Puntos distintos. Con la maquina delante, distintos a la vista: el 0 y el 1 son el mismo negro en el juego."""
    if m is not None:
        pal = np.array(m.pal)
        a, b = pal[a], pal[b]
    return int((a != b).sum())


def principio():
    """El titulo, la fotografia y las dos preguntas: {nombre: puntos distintos}."""
    j = J.Jugador()
    m, r = j.m, {}
    m.hasta(0xD830)
    m.corre(3)
    r["titulo"] = dif(P.titulo(), vram(m, 1))
    r["paleta"] = dif(np.array([(c[1] << 6 | c[0] << 3 | c[2]) for c in P.PALETA]), np.array(m.pal))
    j.aprieta("A")
    m.hasta(0xCE67)
    j.aprieta()
    f = P.fotografia()
    r["fotografia"] = dif(f, vram(m, 1))
    r["grises"] = dif(np.array([(c[1] << 6 | c[0] << 3 | c[2]) for c in P.GRISES]), np.array(m.pal))
    m.hasta(0xD682)
    m.corre(4)
    r["partida nueva"] = dif(P.pregunta(f, 8, 0xD699), vram(m, 1))
    j.aprieta("y")
    m.hasta(0xDB5F)
    j.aprieta()
    m.corre(4)
    r["musica"] = dif(P.pregunta(f, 7, 0xDB76), vram(m, 1))
    return r


def ajustado(j):
    """Lo que hay en la ficha del cursor de los ajustes."""
    e = P.Estado(j.m)
    v = e.var
    a = j.ficha(v["PX"], v["PY"])
    if a is None:
        return None
    l = P.lienzo(1, 1)
    P.ventana(l, e)
    P.ajustes(l, e, j.m.b(0x55A6), v["PF"] == 1, bytes(e.fichas[a - 0x6E00:a - 0x6DF0]), v["SH"])
    P.fecha(l, v["DY"], v["TI"])
    P.cursor(l, e, v["PX"], v["PY"])
    return l


def partida(cada=400, dice=None):
    """Repite la partida ganada con sus teclas y, cada tantos trenes de turno, dibuja la pantalla con lo que hay en la memoria y la compara."""
    import partida as G
    d = J.lee_diario(G.TECLAS)
    j = J.Jugador()
    m, r, n = j.m, {"mapa": [0, 0], "ajustes": [0, 0]}, 0
    lim = m._hasta_ciclo
    for i, (c, k) in enumerate(d):
        while m.reloj < c:
            lim.value = c
            m._anda(100000)
        m.tecla(*([k] if k else []))
        if i > 20 and i % cada == 0:
            f = m.guarda()
            lim.value = -1
            m.tecla()
            m.hasta(J.FIN)
            m.corre(1)
            m.hasta(J.FIN)
            ajuste = m.w(J.VAR["CM"]) and m.w(J.VAR["DN"])
            e = P.Estado(m)
            l = ajustado(j) if ajuste else P.pantalla(e)
            if l is None:
                m.carga(f)
                m.tecla(*([k] if k else []))
                continue
            pal = np.array(m.pal)
            q = pal[l] != pal[vram(m, 1)]
            q[0xA0:0xB0, 0xD0:0xF8] = False              # el sitio de los mensajes, que se cotejan aparte
            r["ajustes" if ajuste else "mapa"][0] += 1
            r["ajustes" if ajuste else "mapa"][1] += int(q.sum())
            if dice and q.any():
                ys, xs = np.nonzero(q)
                dice(i, j.dice(), int(q.sum()), "x %d-%d y %d-%d" % (xs.min(), xs.max(), ys.min(), ys.max()))
            m.carga(f)
            m.tecla(*([k] if k else []))
    lim.value = -1
    donde = m.hasta(*J.SUCESOS, tope=200000)
    m.hasta(0xDA6D, tope=20000)
    r["final"] = [1, dif(P.final_bueno(P.Estado(m)), vram(m, 1))]
    r["gana"] = donde == 0xD8F3
    return r, j


def recorre():
    """Con la via ya acabada y el tren del presidente en marcha: la ventana en todas sus posiciones, con E y C; y el informe."""
    import partida as G
    d = J.lee_diario(G.TECLAS)
    j = J.Jugador()
    J.repite(d, j.m)
    m, r = j.m, {}
    j.vigila = False
    j.pasa(24)
    filas, malos, n = set(), 0, 0
    for t in "e" * 32 + "c" * 32:
        j.turno(t)
        j.turno()
        e = P.Estado(m)
        l, v = P.lienzo(1, 1), vram(m, 1)
        P.ventana(l, e)
        malos += dif(l[8:208, :208], v[8:208, :208], m)
        filas |= set(range(e.var["BP"], e.var["BP"] + 25))
        n += 1
    r["mapa"] = (n, len(filas), min(filas), max(filas), malos)
    j.turno("/")
    for _ in range(9):
        j.turno()
    r["informe"] = dif(P.informe(P.Estado(m)), vram(m, 2), m)
    return r, j


if __name__ == "__main__":
    for k, v in principio().items():
        print("%-16s %d puntos distintos" % (k, v))
    r, _ = partida(int(sys.argv[1]) if len(sys.argv) > 1 else 200, print)
    print(r)
    print(recorre()[0])
