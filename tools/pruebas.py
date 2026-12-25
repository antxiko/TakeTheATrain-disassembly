#!/usr/bin/env python3
"""Lo que se cuenta del juego, comprobado ejecutandolo solo con las teclas: las formulas, los finales malos, grabar, y las teclas raras.

    pruebas.py [nombre...]
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import jugador as J  # noqa: E402
import maquina as Q  # noqa: E402
import partida as G  # noqa: E402
import pinta as P  # noqa: E402

AQUI = os.path.dirname(os.path.abspath(__file__))


def hitos():
    with open(os.path.join(AQUI, "partida_hitos.txt"), encoding="utf-8") as f:
        return [(int(a), b.strip()) for a, b in (ln.split(" ", 1) for ln in f)]


def hasta_hito(texto, j=None):
    """La partida ganada, con sus teclas, hasta ese momento."""
    t = next(a for a, b in hitos() if b.startswith(texto))
    j = j or J.Jugador()
    J.repite([(c, k) for c, k in J.lee_diario(G.TECLAS) if c < t], j.m)
    j.m._hasta_ciclo.value = t
    while j.m.reloj < t:
        j.m._anda(100000)
    j.m._hasta_ciclo.value = -1
    j.m.tecla()
    j.turno()
    return j


def ingresos(dias=6):
    """Cada llegada de un tren de pasajeros: (tren, pasajeros, distancia, lo que da la formula, lo que sube QP). Y cada noche: lo que da la cuenta y el
    dinero que queda."""
    j = hasta_hito("De noche: en el punto")
    m, llegadas, noches = j.m, [], []
    fin = j.v("DY") + dias

    def mira():
        return [(j.tren(k)["tp"], tuple(m.trozo(0x7A00 + 16 * k + 10, 2))) for k in range(8)]
    antes, qp, zs = mira(), j.v("QP"), None
    while j.v("DY") < fin:
        if m.hasta(J.FIN, 0x48A9) == 0x48A9:
            if (j.v("TI"), j.v("TT")) == (0, 0):         # las cuentas del dia acaban de hacerse, linea 21120
                if zs is not None:
                    noches.append((zs - int(j.v("QM") + (256 - j.v("YR")) ** 1.2 / 4 + 30) + j.v("QP"), j.zs()))
                zs = j.zs()
            continue
        a = mira()
        for k in range(1, 5):
            (tp, e0), (_, e1) = antes[k], a[k]
            if e0 != e1 and tp:
                pl = abs(e0[0] - e1[0]) + abs(e0[1] - e1[1])
                llegadas.append((k - 1, tp, pl, int(qp + tp * pl ** 1.2 / 22) - qp, j.v("QP") - qp))
        antes, qp = a, j.v("QP")
    return llegadas, noches


def _fin(j, tope=400000):
    j.vigila = False
    try:
        while True:
            j.turno()
    except J.Final as e:
        return str(e), j.dice()


def pierde_tren_a():
    """Suelta el tren 0 y deja el tren A delante."""
    j = J.Jugador()
    j.empieza()
    j.va("8888" + "963211")
    return j, _fin(j)


def pierde_dinero():
    """Construir y quitar la misma estacion hasta gastarlo todo."""
    j = J.Jugador()
    j.empieza()
    j.va("888888" + "22")
    n = 0
    for _ in range(26):
        j.turno("r")
        j.turno()
        j.turno("v")
        j.turno()
    return j, _fin(j)


def pierde_presidente():
    """La partida ganada hasta que la via llega a (18,11); y el tren A se queda en medio."""
    j = hasta_hito("La via llega a (18,11)")
    j.va("22")
    return j, _fin(j)


def pierde_plazo():
    """Con el ovalo dando dinero, dejar pasar el ano."""
    j = hasta_hito("La via llega a la fila 177")
    return j, _fin(j)


def parado():
    """No tocar nada."""
    j = J.Jugador()
    j.empieza()
    return j, _fin(j)


def graba_y_sigue():
    """Q, Y, Y; y en otro encendido, con la misma pila, N: la misma partida."""
    j = hasta_hito("El ovalo, cerrado")
    m = j.m
    j.aprieta("q")
    m.hasta(0xD857)
    j.aprieta()
    m.corre(20)
    foto1 = bytes(m.vram[0x8000:0x8000 + 212 * 128])
    j.aprieta("y")
    m.hasta(0xDB3E)
    j.aprieta()
    m.corre(10)
    j.aprieta("y")
    m.hasta(0xD32A)
    j.aprieta()
    e1 = P.Estado(m)
    m.hasta(J.FIN, tope=9000)
    pila = bytes(m.sram)
    k = J.Jugador()
    k.m.sram[:] = list(pila)
    k.empieza(nueva=False)
    k.m.hasta(J.FIN)
    e2 = P.Estado(k.m)
    return dict(mapa_igual=bool((e1.mapa == e2.mapa).all()), fichas_iguales=e1.fichas[:0xC80] == e2.fichas[:0xC80], dinero=(j.zs(), k.zs()), dia=(j.hora(), k.hora()),
                firma=pila[:2].hex(), foto=foto1, dentro=k.dice())


def para():
    """CTRL+P."""
    j = J.Jugador(ciega=False)
    j.empieza()
    j.turno()
    j.m.tecla("CTRL", "p")
    j.m.corre(90)
    j.m.tecla()
    j.m.corre(60)
    return j


def grua_y_compra():
    """DEL quita la via por la que va a salir el tren 0, que descarrila; el tren A lo retira, y en el informe se compra otra vez. Los gastos de cada cosa."""
    j = J.Jugador()
    j.empieza()
    j.vigila = False
    r = {}

    def gasto(f):
        a = j.v("QM")
        f()
        return j.v("QM") - a
    j.va("8888" + "963211")
    j.va("9")
    j.turno("DEL")
    r["levantar"] = gasto(lambda: j.va("9"))
    r["via levantada"] = j.mapa(18, 247)
    j.turno("INS")
    j.va("8")
    while j.tren(1)["ts"] != 1:
        j.turno()
    a, dia = j.v("QM"), j.v("DY")
    while j.tren(1)["d"]:
        j.turno()
    j.turno()
    r["accidente"] = j.v("QM") - a if j.v("DY") == dia else None
    r["descarrila"] = (j.tren(1)["x"], j.tren(1)["y"])
    j.espera_dia()
    while j.v("TI") in (0, 23):
        j.turno()
    j.va("2")
    r["grua"] = gasto(lambda: j.va("1"))
    r["retirado"] = (j.tren(1)["tm"], j.tren(1)["y"])
    j.va("9")
    j.turno("/")
    j.turno()

    def compra():
        for _ in range(3):
            j.turno("0")
    r["comprar"] = gasto(compra)
    r["otra vez"] = {k: j.tren(1)[k] for k in ("d", "x", "tm")}
    return r


def salida_a_las_seis():
    """La estacion (22,245), a las 06 para el tren 4: a que horas sale."""
    j = hasta_hito("Coge el primer monton")
    j.ajustes([(22, 245, 5, 1)])
    r, estaba = [], False
    while len(r) < 4:
        j.turno()
        a = j.tren(5)
        aqui = (a["x"], a["y"]) == (22, 245)
        if estaba and not aqui:
            r.append((j.v("TI"), j.v("TT")))
        estaba = aqui
    return r


def teclea(j, s):
    """Escribe en el BASIC, a ciegas o no."""
    for c in s:
        k, may = {" ": "A", "\n": "RETURN", "=": "-"}.get(c, c), ["SHIFT"] if c == "=" else []
        j.m.tecla(k, *may)
        j.m.corre(5)
        j.m.tecla()
        j.m.corre(5)


def lista():
    """CTRL+P, SCREEN 0 y LIST: el programa, a la vista."""
    j = para()
    teclea(j, "screen0\n")
    j.m.corre(60)
    teclea(j, "list 22780-22800\n")
    j.m.corre(120)
    return j


def dinero_a_mano():
    """CTRL+P y, a ciegas, ZS=90000:WN=0:GOTO21150: sigue la partida con ese dinero."""
    j = para()
    teclea(j, "zs=90000:wn=0:goto21150\n")
    j.m.corre(60)
    j.va("8889")
    return j


def dibujos_sin_usar():
    """Los dibujos que no estan en el mapa y que nadie pinta en la partida ganada entera, mas el informe y los ajustes de noche."""
    d = J.lee_diario(G.TECLAS)
    j = J.Jugador()
    m, vistos = j.m, set(P.Estado().mapa[1:255, 1:27].flatten().tolist())
    puntos_de_copia = (0x3F51, 0x3FB2, 0x4088, 0x40E9)

    def corre(c):
        while m.reloj < c:
            for i, a in enumerate(puntos_de_copia):
                m._paradas[i] = a
            m._np.value = 4
            m._hasta_ciclo.value = c
            m._anda(100000)
            if m._parado.value > 0:
                vistos.add(m.b(P.VAR["A0"]))
        m._np.value, m._hasta_ciclo.value = 0, -1
    for c, k in d:
        corre(c)
        m.tecla(*([k] if k else []))
    m.tecla()
    corre(m.reloj + 60000000)
    j.vigila = False
    j.turno("/")
    corre(m.reloj + 60000000)
    return [n for n in range(256) if n not in vistos]


def marcha_atras():
    """Casillas por hora del tren 4 en cada sentido: {sentido: medias horas por casilla}."""
    j = hasta_hito("Coge el primer monton")
    r, ant = {}, None
    t = 0
    for _ in range(1200):
        j.m.hasta(J.FIN)
        t += j.v("TN") == 1
        a = j.tren(5)
        q = (a["x"], a["y"])
        if ant and q != ant[0] and j.v("TN"):
            if ant[1] is not None and a["tm"] == ant[2]:
                r.setdefault(min(a["tm"], 1), []).append(t - ant[1])
            ant = (q, t, a["tm"])
        elif not ant:
            ant = (q, None, a["tm"])
    return r


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    for n in sys.argv[1:]:
        r = globals()[n]()
        if isinstance(r, tuple) and isinstance(r[0], J.Jugador):
            r = r[1]
        if n == "graba_y_sigue":
            r.pop("foto")
        print(n, r if not isinstance(r, J.Jugador) else "", flush=True)
