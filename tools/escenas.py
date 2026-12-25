#!/usr/bin/env python3
"""Los GIF: partidas jugadas con las teclas, dibujadas cuadro a cuadro con tools/pinta.py desde la ROM y al ritmo del cartucho.

La maquina en marcha dice que hay en la memoria y cuando pinta el juego cada casilla (las entradas pinta_celda y pinta_celda_calada, 0x3F2E y 0x4065);
aqui se pinta lo mismo en nuestro lienzo. Al acabar el turno de cada tren se compara con la VRAM.

Uso: escenas.py <carpeta> [nombre...]
"""
import os
import sys

import numpy as np
from PIL import Image

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import coteja as K  # noqa: E402
import jugador as J  # noqa: E402
import partida as G  # noqa: E402
import pinta as P  # noqa: E402
import pruebas as T  # noqa: E402

HZ = 3579545 / (228 * 262)
CELDA, CALADA = 0x3F2E, 0x4065


class Graba:
    """Apunta (cuadro, lienzo, paleta) cada vez que cambia algo."""

    def __init__(self, j):
        self.j, self.cuadros, self.malos, self.miradas = j, [], 0, 0
        self.l = P.pantalla(P.Estado(j.m))
        j.paradas = (CELDA, CALADA)
        self._lee = j.lee
        j.lee = self.lee

    def _apunta(self):
        pal = tuple(P.paleta(self.j.v("TI")))
        if self.cuadros and self.cuadros[-1][2] == pal and np.array_equal(self.cuadros[-1][1], self.l):
            return
        self.cuadros.append((self.j.m.cuadro, self.l.copy(), pal))

    def lee(self, donde=J.LEE, tope=3000):
        j, m = self.j, self.j.m
        while True:
            p = self._lee(donde, tope)
            if p in (CELDA, CALADA) and p != donde:
                n, x, y = m.b(P.VAR["A0"]), j.v("A1"), j.v("A2")
                if 1 <= x <= 26 and 0 <= y <= 24:
                    P.pega(self.l, (x - 1) * 8, (y + 1) * 8, P.pieza(P.camuflado(x, y + j.v("BP"), n)), p == CALADA)
                self._apunta()
                continue
            if p == J.FIN and not j.v("RP"):
                if j.v("CM") and j.v("DN"):
                    l = K.ajustado(j)
                    self.l = l if l is not None else self.l
                else:
                    self.l = P.pantalla(P.Estado(m))
                    self._mensajes()
                self.miradas += 1
                self.malos += K.dif(self.l, K.vram(m, 1), m)
                self._apunta()
            return p

    def _mensajes(self):
        """El sitio de los mensajes, que se queda como estaba: lo que diga el ultimo, o la hora de una salida."""
        if self.j.v("YR") < 12 and self.j.tren(7)["d"] != 5:
            P.presidente_en_marcha(self.l)
        v = K.vram(self.j.m, 1)[0xA0:0xB0, 0xD0:0xF8]
        for n in range(17):
            l = P.lienzo(1, 1)
            P.mensaje(l, n)
            if (P.PALETA_NEGRA[l[0xA0:0xB0, 0xD0:0xF8]] == P.PALETA_NEGRA[v]).all():
                P.mensaje(self.l, n)
                return
        for h in range(24):
            l = P.lienzo(1, 1)
            P.salida(l, h)
            if (P.PALETA_NEGRA[l[0xA0:0xB0, 0xD0:0xF8]] == P.PALETA_NEGRA[v]).all():
                P.salida(self.l, h)


def gif(cuadros, ruta, recorte=None, escala=2, veces=1.0, final=1.5):
    """Al ritmo del MSX (veces 1) o mas deprisa. El GIF cuenta en centesimas: se redondea el tiempo acumulado."""
    t0 = cuadros[0][0]
    ims, tiempos, ac = [], [], 0
    for i, (c, l, pal) in enumerate(cuadros):
        s = (cuadros[i + 1][0] - t0) / HZ / veces * 100 if i + 1 < len(cuadros) else ac + final * 100
        d = int(round(s)) - ac
        if d < 2 and i + 1 < len(cuadros):               # menos de dos centesimas no lo ensena ningun navegador
            continue
        ac += d
        a = l if recorte is None else l[recorte[1]:recorte[3], recorte[0]:recorte[2]]
        im = P.imagen(a, pal, escala)
        ims.append(im.convert("P", palette=Image.ADAPTIVE, colors=32))
        tiempos.append(d * 10)
    ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=tiempos, loop=0, optimize=False, disposal=1)
    return len(ims), sum(tiempos) / 1000


# ---------------------------------------------------------------- las escenas
def tender():
    """Los primeros pasos: el tren A tiende la via, toma una curva y llega a las vias de mercancias."""
    j = T.J.Jugador()
    j.empieza()
    g = Graba(j)
    j.va("88888" + "77" + "3" + "66" + "33" + "2363")
    j.pasa(2)
    return g, None, 1


def mercancias():
    """El tren 4 da vueltas: carga en el almacen y deja los railes en la estacion."""
    j = T.hasta_hito("Coge el primer monton")
    while not (j.tren(5)["d"] == 2 and j.tren(5)["y"] == 248):
        j.turno()
    g = Graba(j)
    for _ in range(100):
        j.turno()
    return g, (120, 24, 248, 208), 1


def ovalo():
    """Los cuatro trenes de pasajeros, una vuelta."""
    j = T.hasta_hito("De noche: en el punto")
    j.vigila = False
    j.espera_dia()
    while j.v("BP") < 222:
        j.turno("c")
    j.pasa(8)
    g = Graba(j)
    j.pasa(20)
    return g, (0, 0, 256, 212), 4


def tunel():
    """El tren 0 entra por el paso escondido de la fila 76 y sale por la 74."""
    j = T.hasta_hito("De noche: el tren 0 sigue recto")
    j.quieto()
    while j.v("BP") > 70:
        j.turno("e")
    while j.v("BP") < 62:
        j.turno("c")
    while j.tren(1)["y"] > 82:
        j.turno()
    g = Graba(j)
    while j.tren(1)["y"] > 69:
        j.turno()
    return g, (88, 24, 208, 200), 1


def ciudad():
    """El tren 0 llega a la estacion de la ciudad, crecen casas y el campo que cerraba el paso desaparece."""
    j = T.hasta_hito("De noche: el tren 0 sigue recto")
    while j.v("BP") > 14:
        j.turno("e")
    while j.tren(1)["y"] > 36 or j.tren(1)["x"] < 13:
        j.turno()
    g = Graba(j)
    while j.mapa(19, 25) >= 8:
        j.turno()
    j.pasa(9)
    return g, (72, 48, 208, 208), 1


def presidente():
    """El tren del presidente llega a la villa."""
    j = J.Jugador()
    d = J.lee_diario(G.TECLAS)
    J.repite(d, j.m)
    j.m.tecla()
    j.turno()
    while j.v("BP") > 6:
        j.turno("e")
    while j.tren(7)["y"] > 28:
        j.turno()
    g = Graba(j)
    try:
        while True:
            j.turno()
    except J.Final:
        pass
    return g, None, 1


def choque():
    """El tren 0 sale y se encuentra al tren A en la via: A-Train was broken !"""
    j = J.Jugador()
    j.empieza()
    j.vigila = False
    j.va("8888" + "963211")
    while j.tren(1)["ts"] > 3 or not j.tren(1)["ts"]:
        j.turno()
    g = Graba(j)
    try:
        while True:
            j.turno()
    except J.Final:
        pass
    c, l, pal = g.cuadros[-1]
    l = P.final_malo(l.copy(), "tren_a")
    j.m.corre(6)
    g.malos += K.dif(l, K.vram(j.m, 1), j.m)
    g.miradas += 1
    g.cuadros.append((j.m.cuadro, l, pal))
    return g, None, 1


def dia_y_noche():
    """Un dia entero en la salida, sin tocar nada: los cuatro colores del suelo."""
    j = J.Jugador()
    j.empieza()
    while j.v("TI") != 4:
        j.turno()
    g = Graba(j)
    j.pasa(24)
    return g, None, 6


def almacen():
    """El tren 4 carga 25 railes en el almacen, a la derecha de la salida."""
    j = T.hasta_hito("Coge el primer monton")
    while not (j.tren(5)["d"] == 8 and j.tren(5)["y"] == 251 or j.tren(5)["y"] == 250):
        j.turno()
    g = Graba(j)
    for _ in range(12):
        j.turno()
    return g, (144, 136, 208, 200), 1


def ajustes():
    """De noche, la tecla D: el cursor va al punto (17,216) y RETURN cambia, tren a tren, por donde siguen."""
    d = [(c, k) for c, k in J.lee_diario(G.TECLAS)]
    j = J.Jugador()
    t = next(a for a, b in T.hitos() if b.startswith("De noche: en el punto"))
    corte = next(c for c, k in d if k == "d" and c < t and c > t - 40000000)
    J.repite([(c, k) for c, k in d if c < corte], j.m)
    j.m.tecla()
    j.vigila = False
    j.turno()
    g = Graba(j)
    j.ajustes([(17, 216, k, 1) for k in (1, 2, 3, 4)])
    j.pasa(1)
    return g, None, 1


def partida():
    """La partida ganada entera, muy deprisa: una imagen cada tres horas del juego."""
    d = J.lee_diario(G.TECLAS)
    j = J.Jugador()
    m, cs, ant = j.m, [], None
    J.repite(d[:12], m)
    for c, k in d[12:]:
        while m.reloj < c:
            m._hasta_ciclo.value = c
            m._anda(100000)
        m.tecla(*([k] if k else []))
        h = (j.v("DY"), j.v("TI") // 6)
        if h != ant and not k and not (j.v("CM") and j.v("DN")):
            ant = h
            m._hasta_ciclo.value = -1
            f = m.guarda()
            m.hasta(J.FIN)
            e = P.Estado(m)
            a = j.tren(0)
            e.var["BP"] = max(0, min(230, a["y"] - 12))
            cs.append((len(cs) * 6, P.pantalla(e), tuple(P.paleta(e.var["TI"]))))
            m.carga(f)
            m.tecla(*([k] if k else []))
    m._hasta_ciclo.value = -1

    class V:
        cuadros, malos, miradas = cs, 0, 0
    return V, None, 1


LISTA = {f.__name__: f for f in (tender, mercancias, ovalo, tunel, ciudad, presidente, choque, dia_y_noche, almacen, ajustes, partida)}


def main(d, solo=()):
    os.makedirs(d, exist_ok=True)
    for n, f in LISTA.items():
        if solo and n not in solo:
            continue
        g, rec, veces = f()
        r = os.path.join(d, n + ".gif")
        k, s = gif(g.cuadros, r, rec, 2, veces)
        print("%-12s %4d imagenes, %6.1f s (x%d), %7d bytes; %d puntos distintos en %d miradas" % (n, k, s, veces, os.path.getsize(r), g.malos, g.miradas), flush=True)


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2:])
