#!/usr/bin/env python3
"""Las imagenes de la web, dibujadas desde la ROM con tools/pinta.py. Las de la partida toman lo que hay en la memoria al repetirla con sus teclas.

Las que llevan rotulos nuestros salen dos veces: nombre.png, en espanol, y nombre_en.png, en ingles; las grandes, ademas, reducidas (_peq).

Uso: imagenes.py <carpeta> [nombre...]
"""
import os
import sys

import numpy as np
from PIL import Image, ImageDraw, ImageFont

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import partida as G  # noqa: E402
import pinta as P  # noqa: E402

FONDO, TINTA, SUAVE = (24, 26, 32), (238, 238, 232), (170, 172, 180)
AMBAR = (255, 196, 64)


def fuente(n, negrita=False):
    for f in (("arialbd.ttf", "DejaVuSans-Bold.ttf") if negrita else ("arial.ttf", "DejaVuSans.ttf")):
        try:
            return ImageFont.truetype(f, n)
        except OSError:
            pass
    return ImageFont.load_default(n)


def texto(d, xy, t, n=15, color=TINTA, negrita=False, ancla="la"):
    f = fuente(n, negrita)
    x0, y0, x1, y1 = d.textbbox(xy, t, font=f, anchor=ancla)
    assert x0 >= 0 and y0 >= 0 and x1 <= d.im.size[0] and y1 <= d.im.size[1], "rotulo cortado: %r" % t
    d.text(xy, t, font=f, fill=color, anchor=ancla)
    return x1, y1


def guarda(im, d, nombre, peq=None):
    im.save(os.path.join(d, nombre + ".png"), optimize=True)
    if peq:
        im.resize((max(1, im.width // peq), max(1, im.height // peq)), Image.BOX).save(os.path.join(d, nombre + "_peq.png"), optimize=True)
    return nombre


def bilingue(d, nombre, f, peq=None):
    """f(k) hace la imagen con los rotulos del idioma k: 0 espanol, 1 ingles."""
    for k, s in ((0, ""), (1, "_en")):
        im = f(k)
        im.save(os.path.join(d, nombre + s + ".png"), optimize=True)
        if peq:
            im.resize((im.width // peq, im.height // peq), Image.BOX).save(os.path.join(d, nombre + s + "_peq.png"), optimize=True)


def pieza(n, escala, hora=12):
    return P.imagen(P.pieza(n), P.paleta(hora), escala)


# ---------------------------------------------------------------- pantallas sin rotulos nuestros
def pantallas(d):
    f = P.fotografia()
    e = P.Estado()
    juego = P.pantalla(e)
    todas = {"titulo": (P.titulo(), None), "fotografia": (f, P.GRISES), "pregunta_nueva": (P.pregunta(f, 8, 0xD699), P.GRISES),
             "pregunta_musica": (P.pregunta(f, 7, 0xDB76), P.GRISES), "no_hay_guardada": (P.pregunta(f, 0x0A, 0xDA62), P.GRISES),
             "partida_nueva": (juego, P.paleta(8)), "pausa": (P.pausa(), None), "grabar": (P.grabar(True), None)}
    for k in P.FINALES:
        todas["final_" + k] = (P.final_malo(juego.copy(), k), P.paleta(8))
    for h, _, n in P.HORAS:
        todas["suelo_" + n] = (juego, P.paleta(h))
    for n, (l, p) in todas.items():
        P.imagen(l, p, 3).save(os.path.join(d, n + ".png"), optimize=True)


# ---------------------------------------------------------------- el mapa
def mapa(d):
    """Las 254 filas y las 26 columnas: 208 x 2032. Las cinco de arriba no se ven nunca en el juego."""
    m = P.Estado().mapa
    guarda(P.imagen(P.dibuja_mapa(m), P.paleta(12)), d, "mapa_entero", 4)

    def en_tiras(k):
        """El mismo, en cuatro tiras con las filas al lado."""
        l = P.imagen(P.dibuja_mapa(m), P.paleta(12))
        n, alto = 4, 508
        o = Image.new("RGB", (n * 256 + 8, alto + 40), FONDO)
        dr = ImageDraw.Draw(o)
        for i in range(n):
            x = i * 256 + 44
            o.paste(l.crop((0, i * alto, 208, (i + 1) * alto)), (x, 32))
            for y in range(1 + 63 * i + i // 2, 255, 1):
                if y % 10 == 0 and 0 <= (y - 1) * 8 - i * alto < alto - 6:
                    texto(dr, (x - 6, 32 + (y - 1) * 8 - i * alto + 4), str(y), 12, SUAVE, ancla="rm")
            texto(dr, (x, 8), (("norte", "", "", "sur") if k == 0 else ("north", "", "", "south"))[i], 15, AMBAR, True)
        return o
    bilingue(d, "mapa_tiras", en_tiras, 2)


def pasos(d):
    """Las diez casillas camufladas: lo que se ve y lo que hay en el mapa."""
    m = P.Estado().mapa
    ZONAS = [((10, 119), "(15,127)"), ((14, 122), "(23,130)"), ((11, 67), "(18-21,75-76)")]

    def f(k):
        W, z = 13, 3
        o = Image.new("RGB", (3 * (W * 8 * z + 24) + 24, 2 * (15 * 8 * z) + 120), FONDO)
        dr = ImageDraw.Draw(o)
        for i, ((x0, y0), t) in enumerate(ZONAS):
            x = 24 + i * (W * 8 * z + 24)
            texto(dr, (x, 12), ("Casilla " if k == 0 else "Cell ") + t if i < 2 else ("Casillas " if k == 0 else "Cells ") + t, 17, AMBAR, True)
            for q, cam in enumerate((True, False)):
                y = 62 + q * (15 * 8 * z + 34)
                l = P.dibuja_mapa(m, range(y0, y0 + 15), cam)[:, (x0 - 1) * 8:(x0 - 1 + W) * 8]
                o.paste(P.imagen(l, P.paleta(12), z), (x, y))
                texto(dr, (x, y - 24), (("Lo que se ve", "Lo que hay en el mapa"), ("What you see", "What the map holds"))[k][q], 15)
                for (cx, cy) in P.CAMUFLAJE:
                    if x0 <= cx < x0 + W and y0 <= cy < y0 + 15:
                        a, b = x + (cx - x0) * 8 * z, y + (cy - y0) * 8 * z
                        dr.rectangle((a, b, a + 8 * z - 1, b + 8 * z - 1), outline=(255, 60, 60), width=2)
        return o
    bilingue(d, "pasos_escondidos", f)


# ---------------------------------------------------------------- piezas
def vias(d):
    def f(k):
        z = 6
        o = Image.new("RGB", (12 * 72 + 24, 4 * 86 + 40), FONDO)
        dr = ImageDraw.Draw(o)
        texto(dr, (16, 8), ("Las 36 vías, con su número", "The 36 track pieces, with their numbers")[k], 17, AMBAR, True)
        i = 0
        for n in list(range(8, 12)) + list(range(0x10, 0x30)):
            x, y = 20 + i % 12 * 72, 40 + i // 12 * 86
            o.paste(pieza(n, z), (x, y))
            texto(dr, (x + 24, y + 52), "%02X" % n, 14, SUAVE, ancla="ma")
            i += 1
        y = 40 + 3 * 86 + 6
        T = (("08-0B  rectas", "10-1F  puntos: una recta y un ramal", "20-27  curvas de 45 grados", "28-2F  finales de vía: el tren da la vuelta"),
             ("08-0B  straight", "10-1F  points: a straight and a branch", "20-27  45-degree curves", "28-2F  dead ends: the train turns round"))[k]
        for j, t in enumerate(T):
            texto(dr, (20 + j % 2 * 440, y + 14 + j // 2 * 26), t, 15)
        return o
    bilingue(d, "vias", f)


def trenes(d):
    FILAS = [((0xE0,), "A", "El tren A: tiende la vía", "The A-Train: it lays the track"),
             ((0xE1, 0xE2, 0xE3, 0xE4, 0xDC), "0-3", "Pasajeros: cabeza y vagón", "Passengers: engine and carriage"),
             ((0xE5, 0xE6, 0xDD, 0xDE), "4-5", "Mercancías: cabeza, vagón vacío y cargado", "Freight: engine, empty and loaded wagon"),
             ((0xE7, 0xDF), "★", "El tren del presidente", "The President's train"),
             ((0xCF,), "", "Un tren accidentado", "A wrecked train"),
             ((0xCD, 0xCE, 0xCF), "", "La explosión", "The explosion"),
             ((0x30, 0x31, 0x32), "", "Estación horizontal, encima de la vía", "Horizontal station, above the track"),
             ((0x33, 0x34, 0x35), "", "Estación vertical, a la izquierda de la vía", "Vertical station, left of the track"),
             ((0x36,), "", "Un montón de 25 raíles", "A pile of 25 rails"),
             (tuple(range(0x80, 0x90)), "", "Casas: dan pasajeros y crecen junto a las estaciones", "Houses: they give passengers and grow by stations"),
             (tuple(range(0x98, 0xB0)), "", "Campos: cierran el paso a la vía", "Fields: no track can cross them"),
             ((0x90, 0x91, 0x92, 0x93, 0x94, 0x95, 0x96, 0x97), "", "Charcas y árboles: no se pueden cruzar", "Ponds and trees: no track either"),
             ((0xEC, 0xD6, 0xD7), "", "Cursor de los ajustes; punto recto y desviado", "Settings cursor; point set straight and diverging")]
    FILAS = [(tuple(x for x in n if x != 0xA3), a, b, c) for n, a, b, c in FILAS]

    def f(k):
        z, alto = 4, 42
        o = Image.new("RGB", (900, len(FILAS) * alto + 90), FONDO)
        dr = ImageDraw.Draw(o)
        y = 10
        for ns, et, es, en in FILAS:
            partes = [ns[i:i + 12] for i in range(0, len(ns), 12)]
            for j, q in enumerate(partes):
                for i, n in enumerate(q):
                    o.paste(pieza(n, z), (12 + i * 36, y + j * 36))
            texto(dr, (460, y + 16), ("%s  " % et if et and et != "★" else "") + (es, en)[k], 16, ancla="lm")
            y += alto + (len(partes) - 1) * 36
        return o.crop((0, 0, 900, y + 6))
    bilingue(d, "piezas", f)


def hojas(d):
    """Los 256 dibujos y las 256 letras, tal como van en el banco 2."""
    P.imagen(P.HOJA[:64], P.paleta(12), 4).save(os.path.join(d, "dibujos.png"), optimize=True)
    P.imagen(P.HOJA[64:], P.paleta(12), 4).save(os.path.join(d, "letras.png"), optimize=True)
    P.imagen(P.PIEZAS[:40], None, 4).save(os.path.join(d, "piezas_titulo.png"), optimize=True)


def direcciones(d):
    """El teclado numerico y las letras que hacen lo mismo."""
    def f(k):
        o = Image.new("RGB", (640, 330), FONDO)
        dr = ImageDraw.Draw(o)
        L = {7: "7", 8: "8", 9: "9", 4: "4 U", 5: "5 I", 6: "6 O", 1: "1 J", 2: "2 K", 3: "3 L"}
        for i, n in enumerate((7, 8, 9, 4, 5, 6, 1, 2, 3)):
            x, y = 24 + i % 3 * 96, 24 + i // 3 * 96
            dr.rounded_rectangle((x, y, x + 86, y + 86), 10, fill=(52, 56, 68), outline=(120, 124, 140))
            texto(dr, (x + 43, y + 24), L[n], 22, TINTA, True, "mm")
            q = {7: 0xA3, 8: 0xB0, 9: 0xB1, 4: 0xB2, 6: 0xB3, 1: 0xB4, 2: 0xBE, 3: 0xBF}.get(n)
            if q:
                o.paste(pieza(q, 4), (x + 27, y + 46))
        T = (("INS (o DEL y espacio): poner o quitar vía", "R , ;  construir estación", "V M  quitar estación", "E C  subir y bajar el mapa", "D  ajustes, de noche", "/  informe",
              "Q  guardar", "ESC  pausa"),
             ("INS, DEL or space: lay or lift track", "R , ;  build a station", "V M  remove a station", "E C  scroll the map", "D  settings, at night", "/  report", "Q  save", "ESC  pause"))[k]
        for i, t in enumerate(T):
            texto(dr, (330, 30 + i * 34), t, 15)
        return o
    bilingue(d, "teclas", f)


# ---------------------------------------------------------------- de la partida ganada
def _estados():
    import pruebas as T
    r = {}
    for k, h in (("lazo", "Coge el primer monton"), ("ovalo", "De noche: en el punto"), ("ciudad", "Llega el tren 0"), ("fin", "El tren A se aparta")):
        j = T.hasta_hito(h)
        r[k] = P.Estado(j.m)
        if k == "ovalo":
            j.pasa(60)
            r[k] = P.Estado(j.m)
    return r


def trazados(d, e):
    """Los tres trazados de la partida, con lo que hay que mirar."""
    def recorte(est, x0, y0, w, h, z):
        s = P.dibuja_mapa(est.mapa, range(y0, y0 + h))[:, (x0 - 1) * 8:(x0 - 1 + w) * 8].copy()
        for k in range(8):
            for x, y, n in P.coches(est.tren(k)):
                if x0 <= x < x0 + w and y0 <= y < y0 + h:
                    P.pega(s, (x - x0) * 8, (y - y0) * 8, P.pieza(n), True)
        return P.imagen(s, P.paleta(12), z)

    def con_notas(est, x0, y0, w, h, z, notas):
        def f(k):
            im = recorte(est, x0, y0, w, h, z)
            o = Image.new("RGB", (im.width + 470, max(im.height + 20, 30 + 62 * len(notas))), FONDO)
            o.paste(im, (10, 10))
            dr = ImageDraw.Draw(o)
            for i, ((x, y), es, en) in enumerate(notas):
                cx, cy = 10 + int((x - x0 + .5) * 8 * z), 10 + int((y - y0 + .5) * 8 * z)
                dr.ellipse((cx - 13, cy - 13, cx + 13, cy + 13), fill=(200, 30, 60), outline=(255, 255, 255), width=2)
                texto(dr, (cx, cy), str(i + 1), 16, (255, 255, 255), True, "mm")
                yy = 24 + i * 62
                dr.ellipse((im.width + 26, yy - 2, im.width + 52, yy + 24), fill=(200, 30, 60))
                texto(dr, (im.width + 39, yy + 11), str(i + 1), 16, (255, 255, 255), True, "mm")
                for q, t in enumerate((es, en)[k].split("|")):
                    texto(dr, (im.width + 64, yy + q * 20), t, 15)
            return o
        return f
    bilingue(d, "trazado_mercancias", con_notas(e["lazo"], 13, 241, 14, 14, 4, [
        ((22, 249), "El tren 4 sale de aquí hacia arriba|y carga 25 raíles en el almacén", "Train 4 leaves here heading up,|loading 25 rails at the depot"),
        ((22, 245), "Los deja en esta estación|(construida por el jugador)", "It unloads them at this station|(built by the player)"),
        ((20, 243), "El lazo lo devuelve a su salida,|siempre en el mismo sentido", "The loop brings it back,|always in the same direction"),
        ((17, 243), "Por aquí entra el tren A|a coger los montones", "The A-Train comes in this way|to pick up the piles"),
        ((16, 249), "La salida del tren A, con dos|montones que ya están el primer día", "The A-Train's start, with two|piles already there on day one")]))
    bilingue(d, "trazado_ovalo", con_notas(e["ovalo"], 9, 213, 15, 38, 3, [
        ((14, 246), "Estación sur", "South station"), ((17, 218), "Estación norte", "North station"),
        ((14, 236), "Lado que sube", "Northbound side"), ((13, 239), "Lado que baja", "Southbound side"),
        ((17, 216), "El punto: los trenes 0 a 3 giran;|recto, la vía principal", "The point: trains 0 to 3 turn;|straight on, the main line"),
        ((18, 246), "Por aquí entraron los cuatro|trenes de pasajeros", "The four passenger trains|came in this way")]), 2)
    bilingue(d, "trazado_ciudad", con_notas(e["ciudad"], 12, 20, 12, 18, 5, [
        ((14, 34), "La vía principal llega del sur", "The main line comes from the south"),
        ((17, 32), "La estación: cada 80 de progreso|crece una casa cerca", "The station: every 80 points of|progress a house grows nearby"),
        ((19, 30), "El punto: el tren 0 da vueltas|en el lazo", "The point: train 0 keeps going|round the loop"),
        ((19, 25), "Aquí había un campo que cerraba|el único paso", "There was a field here closing|the only way through")]))

    def solucion(k):
        m = e["fin"].mapa
        l = P.imagen(P.dibuja_mapa(m, camufla=False), P.paleta(12))
        n, alto = 4, 508
        o = Image.new("RGB", (n * 256 + 8, alto + 40), FONDO)
        dr = ImageDraw.Draw(o)
        for i in range(n):
            x = i * 256 + 44
            o.paste(l.crop((0, i * alto, 208, (i + 1) * alto)), (x, 32))
            for y in range(1, 255):
                if y % 10 == 0 and 0 <= (y - 1) * 8 - i * alto < alto - 6:
                    texto(dr, (x - 6, 32 + (y - 1) * 8 - i * alto + 4), str(y), 12, SUAVE, ancla="rm")
                for c in range(1, 27):
                    if 8 <= m[y][c] < 0x30 and 0 <= (y - 1) * 8 - i * alto < alto:
                        a, b = x + (c - 1) * 8, 32 + (y - 1) * 8 - i * alto
                        t = np.array(P.pieza(m[y][c])) == 15
                        for v, u in zip(*np.nonzero(t)):
                            dr.point((a + u, b + v), (255, 40, 60))
                            dr.point((a + u + (1 if u < 7 else 0), b + v), (255, 40, 60))
        texto(dr, (44, 8), ("La vía de la partida ganada, en rojo", "The track of the winning game, in red")[k], 15, AMBAR, True)
        return o
    bilingue(d, "mapa_solucion", solucion, 2)
    P.imagen(P.pantalla(e["ciudad"]), P.paleta(12), 3).save(os.path.join(d, "ciudad.png"), optimize=True)


def paneles(d):
    """El informe y los dos paneles de los ajustes, con lo que hay en la memoria en la partida ganada."""
    import coteja as K
    r, j = K.recorre()
    P.imagen(P.informe(P.Estado(j.m)), None, 3).save(os.path.join(d, "informe.png"), optimize=True)
    import jugador as J
    import pruebas as T
    j = J.Jugador()
    J.repite(J.lee_diario(G.TECLAS), j.m)
    j.m.hasta(0xDA6D, tope=200000)
    P.imagen(P.final_bueno(P.Estado(j.m), True), P.GRISES, 3).save(os.path.join(d, "final_bueno.png"), optimize=True)
    j = T.hasta_hito("La via llega a la fila 177")
    j.vigila = False
    j.ajustes([(17, 216, 1, 1)])
    e = P.Estado(j.m)
    e.var["DN"] = 1
    for nom, (x, y), est in (("ajustes_punto", (17, 216), False), ("ajustes_estacion", (17, 218), True)):
        l = P.lienzo(1, 1)
        e.var["BP"] = 214
        P.ventana(l, e)
        a = j.ficha(x, y) - 0x6E00
        P.ajustes(l, e, 0, est, bytes(e.fichas[a:a + 16]), e.fichas[a + 15])
        P.fecha(l, e.var["DY"], 20)
        P.cursor(l, e, x, y)
        P.imagen(l, P.paleta(20), 3).save(os.path.join(d, nom + ".png"), optimize=True)


def cuentas(d):
    """El dinero de cada dia de la partida ganada."""
    import jugador as J
    dd = J.lee_diario(G.TECLAS)
    j = J.Jugador()
    m, serie, ant = j.m, [], -1
    J.repite(dd[:12], m)
    for c, k in dd[12:]:
        while m.reloj < c:
            m._hasta_ciclo.value = c
            m._anda(100000)
        m.tecla(*([k] if k else []))
        if j.v("DY") != ant and j.v("TI") > 1:
            ant = j.v("DY")
            serie.append((ant, j.zs(), j.v("YR")))
    m._hasta_ciclo.value = -1
    m.tecla()
    try:
        while True:
            j.turno()
            if j.v("DY") != ant and j.v("TI") > 1:
                ant = j.v("DY")
                serie.append((ant, j.zs(), j.v("YR")))
    except J.Final:
        pass

    def f(k):
        W, H, x0, y0 = 900, 420, 70, 350
        o = Image.new("RGB", (W, H), FONDO)
        dr = ImageDraw.Draw(o)
        X = lambda v: x0 + v * (W - x0 - 150) / 52  # noqa: E731
        Y = lambda v: y0 - v * 290 / 10000  # noqa: E731
        for v in range(0, 10001, 2000):
            dr.line((x0, Y(v), W - 150, Y(v)), fill=(60, 62, 72))
            texto(dr, (x0 - 8, Y(v)), str(v), 13, SUAVE, ancla="rm")
        for v in range(0, 51, 10):
            texto(dr, (X(v), y0 + 8), str(v), 13, SUAVE, ancla="ma")
        for v in (0, 50, 100):
            texto(dr, (W - 14, y0 - v * 2.9), "%d %%" % v, 13, (90, 170, 255), ancla="rm")
        dr.line([(X(a), Y(b)) for a, b, _ in serie], fill=AMBAR, width=3)
        dr.line([(X(a), y0 - (247 - c) * 290 / 236) for a, _, c in serie], fill=(90, 170, 255), width=3)
        texto(dr, (16, 14), ("La partida ganada, día a día", "The winning game, day by day")[k], 17, TINTA, True)
        a, b, c = serie[-1]
        texto(dr, (X(a) + 8, Y(b)), ("dinero", "money")[k], 14, AMBAR, True, "lm")
        texto(dr, (X(a) + 8, y0 - (247 - c) * 290 / 236), ("la vía", "the track")[k], 14, (90, 170, 255), True, "lm")
        texto(dr, (X(26), y0 + 34), ("días", "days")[k], 14, SUAVE, ancla="ma")
        return o
    bilingue(d, "cuentas", f)


def main(d, solo=()):
    os.makedirs(d, exist_ok=True)
    for f in (pantallas, mapa, pasos, vias, trenes, hojas, direcciones):
        if not solo or f.__name__ in solo:
            f(d)
            print(f.__name__, flush=True)
    if not solo or "trazados" in solo:
        trazados(d, _estados())
        print("trazados", flush=True)
    for f in (paneles, cuentas):
        if not solo or f.__name__ in solo:
            f(d)
            print(f.__name__, flush=True)


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2:])
