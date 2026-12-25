#!/usr/bin/env python3
"""Juega con las teclas, en tools/maquina.py. Una partida es una lista de (ciclo del Z80, tecla apretada o nada): nada mas entra en la maquina.

El programa lee el teclado dos veces por media hora del juego, en 0xD1B0. `turno(tecla)` la aprieta, la suelta en cuanto el
programa va a leerla y vuelve cuando el tren de turno ha acabado. Los planes (`va`, `tramo`) prueban en una copia de la maquina entera: si alli chocan dos trenes, vuelve atras, espera y repite.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import basico as B  # noqa: E402
import maquina as Q  # noqa: E402

VAR = B.variables()
LEE = 0xD1B0
FIN = 0x4772                                             # el final del turno de cada tren
PASO = {1: (-1, 1), 2: (0, 1), 3: (1, 1), 4: (-1, 0), 6: (1, 0), 7: (-1, -1), 8: (0, -1), 9: (1, -1)}
SUCESOS = (0xD8A4, 0xDA8F, 0xDACC, 0xDB0B, 0xD8F3)       # los cinco finales


class Accidente(Exception):
    pass


class Final(Accidente):
    pass


class Jugador:
    def __init__(self, ciega=True, **k):
        self.m = Q.Maquina(ciega=ciega, **k)
        self.diario = []                                 # (ciclo, tecla o "")
        self.vigila = True
        self.paradas = ()

    # ------------------------------------------------------------ lo que hay en la memoria
    def v(self, n):
        a = self.m.w(VAR[n])
        return a - 65536 if a > 32767 else a

    def tren(self, k):
        r = self.m.trozo(0x7A00 + 16 * k, 16)
        return dict(d=r[1], x=r[2], y=r[3], x1=r[4], y1=r[5], tipo=r[8], tm=r[9], tp=r[12], tc=r[13], ts=r[14])

    def mapa(self, x, y):
        return self.m.b(0x1E00 + 32 * y + x)

    def zs(self):
        r = self.m.trozo(self.dir_zs(), 8)
        if not r[0]:
            return 0
        n = float("0." + r[1:].hex()) * 10 ** ((r[0] & 127) - 64)
        return -n if r[0] & 128 else n

    @staticmethod
    def dir_zs():
        return 0xC210

    def hora(self):
        return self.v("DY"), self.v("TI"), self.v("TT")

    def dice(self):
        a = self.tren(0)
        return "dia %d %d:%02d  A(%d,%d) %d railes  dinero %d  fila %d" % (*self.hora()[:2], 30 * self.v("TT"), a["x"], a["y"], a["tc"], self.zs(), self.v("YR"))

    # ------------------------------------------------------------ teclas
    def aprieta(self, t=""):
        self.m.tecla(*([t] if t else []))
        self.diario.append((self.m.reloj, t))

    def lee(self, donde=LEE, tope=3000):
        p = self.m.hasta(donde, *SUCESOS, *self.paradas, tope=tope)
        if p in SUCESOS:
            raise Final("%04X" % p)
        return p

    def turno(self, t=None):
        """Desde una lectura del teclado hasta la siguiente, con esa tecla."""
        if t:
            self.aprieta(t)
        self.lee()
        if t:
            self.aprieta()
        self.lee(FIN)
        if self.vigila:
            for k in range(8):
                r = self.m.trozo(0x7A00 + 16 * k, 10)
                if r[1] == 0 and r[9] != 2:
                    raise Accidente("tren %d en (%d,%d)" % (k, r[2], r[3]))

    def empieza(self, musica=False, nueva=True):
        m = self.m
        m.hasta(0xD830)
        m.corre(20)
        for t, a in (("A", 0xCE67), (None, 0xD682), ("y" if nueva else "n", 0xDB5F), ("y" if musica else "n", 0x4772)):
            if t:
                self.aprieta(t)
            m.hasta(a, tope=9000)
            if t:
                self.aprieta()
            m.corre(3)

    # ------------------------------------------------------------ copias
    def foto(self):
        return self.m.guarda(), len(self.diario)

    def vuelve(self, f):
        self.m.carga(f[0])
        del self.diario[f[1]:]

    # ------------------------------------------------------------ el tren A
    def sitio(self):
        a = self.tren(0)
        return a["x"], a["y"]

    def se_ve(self, y):
        """Que la fila y se vea, con una fila de margen: E y C mueven la ventana ocho filas. De noche el tren A no se para mientras tanto."""
        bp = self.v("BP")
        if bp + 1 <= y <= bp + 23:
            return True
        self.turno("e" if y < bp + 1 else "c")
        return False

    def quieto(self):
        """De noche, el 5 para el tren A."""
        if self.v("DN") and self.v("RJ") != 5:
            self.turno("5")

    def espera_dia(self):
        while self.v("DN"):
            self.turno()

    def escribe_diario(self, ruta, titulo):
        """Una linea por tecla: los ciclos desde la anterior y la tecla; una sola, cuando se suelta."""
        with open(ruta, "w", encoding="utf-8", newline="\n") as f:
            f.write("# %s\n# ciclos del Z80 desde el suceso anterior, y la tecla que se aprieta; sin tecla, se suelta\n" % titulo)
            t = 0
            for c, k in self.diario:
                f.write(("%d %s" % (c - t, k)).rstrip() + "\n")
                t = c

    # ------------------------------------------------------------ recorridos
    def sale_por(self, t, d):
        """Si la via t tiene salida en la direccion d."""
        return 8 <= t < 0x30 and self.m.b(0x7DA3 + 10 * t + d) == t

    def va(self, ds):
        """Sigue esas direcciones. Si hay que tender y es de noche, espera a que amanezca. r: construye una estacion."""
        while ds:
            if ds[0] == "r":
                self.quieto()
                self.espera_dia()
                self.turno("r")
                for _ in range(4):
                    self.turno()
                ds = ds[1:]
                continue
            t = ds.split("r")[0]
            self.sigue(t)
            ds = ds[len(t):]

    def sigue(self, ds):
        x, y = self.sitio()
        p = [(x, y)]
        for d in ds:
            p.append((p[-1][0] + PASO[int(d)][0], p[-1][1] + PASO[int(d)][1]))
        i = falla = 0
        while i < len(ds):
            d, (nx, ny) = int(ds[i]), p[i + 1]
            x, y = p[i]
            hay = self.sale_por(self.mapa(x, y), d) and self.sale_por(self.mapa(nx, ny), 10 - d)
            if not hay and self.v("DN"):
                self.quieto()
                self.espera_dia()
            elif self.se_ve(ny):
                self.turno(str(d))
            falla += 1
            for k in range(i, len(p)):                   # de noche puede haber avanzado mas de una casilla
                if p[k] == self.sitio():
                    if k > i:
                        i, falla = k, 0
                    break
            else:
                raise RuntimeError("se ha salido del recorrido: %s" % self.dice())
            if falla > 40:
                raise RuntimeError("no pasa a (%d,%d): via %02X, delante %02X, mensaje %d; %s" % (
                    nx, ny, self.mapa(x, y), self.mapa(nx, ny), self.m.b(0x6112), self.dice()))
        self.quieto()
        if self.sitio() != p[-1]:
            raise RuntimeError("se ha pasado: %s" % self.dice())

    def tramo(self, *caminos, luego=4, prueba=600, si=None):
        """Prueba los recorridos en una copia; si en todos choca, espera donde esta y repite. `luego`: turnos de mas con el tren quieto al acabar."""
        for n in range(prueba):
            if si is None or si(self):
                f = self.foto()
                for ds in caminos:
                    try:
                        self.va(ds)
                        g = self.foto()
                        for _ in range(luego):
                            self.turno()
                        self.vuelve(g)
                        return n
                    except Accidente:
                        self.vuelve(f)
            self.turno()
        raise RuntimeError("no hay hueco para " + ds)

    def pasa(self, horas=0, hasta=None):
        """Deja pasar el tiempo."""
        n = int(horas * 4)
        while n > 0 or (hasta and not hasta(self)):
            self.turno()
            n -= 1
            if hasta is None and n <= 0:
                break

    # ------------------------------------------------------------ los ajustes de noche
    def ficha(self, x, y):
        """La ficha de un punto o de una estacion."""
        for a in range(0x6E00, 0x7A00, 16):
            if self.m.b(a) == y and self.m.b(a + 1) == x:
                return a
        return None

    def ajustes(self, cambios):
        """cambios: [(x, y, tren 1 a 7, valor)]. De noche: D, el cursor con S y F, el tren con su cifra y RETURN; y D para salir."""
        while not self.v("DN"):
            self.turno()
        self.quieto()
        self.turno("d")
        for x, y, k, val in cambios:
            while not self.v("BP") <= y <= self.v("BP") + 24:
                self.turno("e" if y < self.v("BP") else "c")
            self.turno()
            for _ in range(60):
                p = (self.v("PX"), self.v("PY"))
                if p == (x, y) and self.v("PF") < 2:
                    break
                self.turno("s" if (self.v("PY"), self.v("PX")) > (y, x) else "f")
            else:
                raise RuntimeError("el cursor no llega a (%d,%d): esta en %s" % (x, y, p))
            self.turno("n" if k == 7 else str(k - 1))
            for _ in range(8):
                if self.m.b(self.ficha(x, y) + 1 + k) == val:
                    break
                self.turno("RETURN")
                self.turno()
            else:
                raise RuntimeError("no cambia")
        self.turno("d")
        self.turno()


def lee_diario(ruta):
    t, out = 0, []
    with open(ruta, encoding="utf-8") as f:
        for ln in f:
            if not ln.startswith("#"):
                p = ln.split()
                t += int(p[0])
                out.append((t, p[1] if len(p) > 1 else ""))
    return out


def repite(diario, m, cada=None, tope=None):
    """Enciende la maquina y aprieta esas teclas en su momento; nada mas. `cada`, lo que se hace al acabar cada cuadro."""
    for c, k in diario:
        while m.reloj < c:
            if cada:
                q = m.cuadro
                m._hasta_ciclo.value = c
                m._anda(1)
                if m.cuadro != q:
                    cada(m)
            else:
                m._hasta_ciclo.value = c
                m._anda(100000)
        m.tecla(*([k] if k else []))
    m._hasta_ciclo.value = -1


def inversa(ds):
    """El mismo recorrido, de vuelta."""
    return "".join(str(10 - int(d)) for d in reversed(ds))
