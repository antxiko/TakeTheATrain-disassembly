#!/usr/bin/env python3
"""La partida ganada: la planifica y la juega con las teclas (tools/jugador.py), y la repite desde el encendido.

El plan, en orden: (1) un lazo corto para el tren de mercancias 4, con una estacion que se queda los railes que trae del almacen; (2) un ovalo con dos
estaciones para los cuatro trenes de pasajeros, que da dinero; (3) la via principal hacia el norte, cargando 25 railes en cada viaje; (4) junto al pueblo
que cierra el paso en la fila 25, un lazo con una estacion: el tren de pasajeros 0 llega, la estacion crece y el campo de (19, 25) desaparece; (5) los
ultimos railes hasta (18, 11), y el tren A a un ramal, para que pase el del presidente.

    partida.py juega      busca la partida (unos minutos) y la deja en tools/partida.txt
    partida.py repite     la repite desde el encendido, solo con las teclas, y dice como acaba
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import jugador as J  # noqa: E402
from jugador import inversa  # noqa: E402

AQUI = os.path.dirname(os.path.abspath(__file__))
TECLAS = os.path.join(AQUI, "partida.txt")
SUBE = "7" + "8" * 10 + "999" + "8" * 13                 # (15,243) a (17,216), por el lado del ovalo que sube
BAJA = "32" + "1" + "44" + "7" + "88" + "9" + "8" * 10 + "999" + "8" * 9 + "7"   # (15,243) a (15,219), por el que baja
LAZO = "7" + "41" + "232" + inversa(BAJA)                # (17,216) a (15,243), por el que baja
# (17,216) a (13,35): la via principal
NORTE = "".join(c * n for c, n in (("8", 33), ("7", 11), ("8", 17), ("9", 16), ("8", 1), ("7", 7), ("8", 10), ("7", 1), ("8", 1), ("9", 5), ("8", 6),
                                   ("9", 4), ("8", 1), ("7", 5), ("8", 4), ("9", 8), ("8", 1), ("7", 8), ("8", 1), ("9", 1), ("6", 1), ("9", 2), ("8",
                                   12), ("7", 12), ("8", 11), ("9", 3)))
CIUDAD = "98" + "9" + "666" + "9" + "8"                  # (13,35) a (19,30)
NOMBRES = {0: "A", 1: "0", 2: "1", 3: "2", 4: "3", 5: "4", 6: "5", 7: "presidente"}


def monton(j):
    return any(j.mapa(20, y) == 0x36 for y in (244, 245, 246))


class Partida:
    def __init__(self, dice=print):
        self.j = J.Jugador()
        self.hitos = []
        self.dice = dice

    def hito(self, t):
        self.hitos.append((self.j.m.reloj, t))
        self.dice("%-62s %s" % (t, self.j.dice()))

    def al_almacen(self, hasta_217):
        """De donde este en el norte al enlace (18,244), por el lado del ovalo que este libre."""
        self.j.tramo(hasta_217 + inversa(SUBE) + "663", hasta_217 + LAZO + "663", luego=6)

    def carga(self):
        """Del enlace a la estacion del almacen y vuelta, entre dos pasadas del tren 4: 25 railes."""
        a = self.j.tren(0)["tc"]
        self.j.tramo("3" + "8963" + "2" + "8" + "741" + "2" + "7", luego=4, si=monton)
        assert self.j.tren(0)["tc"] == a + 25

    def sube(self, ds):
        self.j.tramo("7" + "44" + SUBE + ds, luego=6)

    def juega(self):
        j = self.j
        j.empieza()
        self.hito("Empieza la partida")
        j.va("88888" + "77" + "3" + "66" + "33" + "2363" + "88887412" + "8963" + "2" + "r")
        self.hito("El lazo del tren 4 y la estacion del almacen (22,245)")
        j.va("8" + "7412" + "7744" + "3" + "22222")
        self.hito("Coge el primer monton de la estacion de salida")
        j.va("88888" + "77" + "8" * 10 + "999" + "8" * 13 + "22" + "r")
        self.hito("El lado del ovalo que sube y la estacion norte (17,218)")
        j.va("2" * 11 + "111" + "2" * 10 + "3")
        j.tramo("663", luego=6)
        self.carga()
        j.va("744" + BAJA)
        self.hito("El lado del ovalo que baja, casi entero")
        j.va(inversa(BAJA) + "663")
        self.carga()
        j.va("744" + "3214" + "r")
        self.hito("La estacion sur (14,246)")
        j.va(BAJA[4:] + "87896" + "3")
        self.hito("El ovalo, cerrado")
        j.va("2" * 13 + "111" + "2" * 10 + "3")
        j.espera_dia()
        for n, ds, h in ((3, "33333", 3), (2, "72", 2), (1, "8722", 1.5), (0, "887222", 0)):
            j.va(ds)
            self.hito("Une la via del tren de pasajeros %d: saldra a las 24 horas" % n)
            j.pasa(h)
        j.va("8887" + "77" + "8" * 10 + "999" + "8" * 13 + "8" * 12 + "222")
        j.ajustes([(17, 216, k, 1) for k in (1, 2, 3, 4)])
        self.hito("De noche: en el punto (17,216), los trenes 0 a 3 giran")
        i = 9                                            # donde esta en NORTE
        punta = 12
        while punta < len(NORTE):
            while i < len(NORTE) and (i < punta or j.tren(0)["tc"] > 1):
                n = min(punta - i, 40) if i < punta else 1
                j.va(NORTE[i:i + n])
                i += n
                punta = max(punta, i)
            self.hito("La via llega a la fila %d" % j.sitio()[1])
            if punta < len(NORTE):
                self.al_almacen(inversa(NORTE[:i]))
                self.carga()
                self.sube(NORTE[:12])
                i = 12
        j.va(CIUDAD[:7])
        self.al_almacen(inversa(NORTE + CIUDAD[:7]))
        self.carga()
        self.sube(NORTE[:12])
        j.va(NORTE[12:] + CIUDAD + "744" + "1" + "2" + "3" + "73" + "6" + "r")
        self.hito("El lazo de la ciudad y su estacion (17,32)")
        j.va("6" + "9" + "8" + "8888")
        j.ajustes([(19, 30, 1, 1), (17, 216, 1, 0)])
        self.hito("De noche: el tren 0 sigue recto en el ovalo y gira en el lazo")
        while j.mapa(19, 25) >= 8:
            j.turno()
        self.hito("Llega el tren 0: la estacion crece y el campo de (19,25) desaparece")
        j.va("8" * 12 + "78")
        j.espera_dia()
        for k in range(200):
            f, h = j.foto(), len(self.hitos)
            try:
                j.va("8")
                self.hito("La via llega a (18,11): saldra el tren del presidente")
                j.va("22" + "3" + "2" * 6 + "3")
                self.hito("El tren A se aparta a (20,21)")
                for _ in range(1500):
                    j.turno()
            except J.Final as e:
                if str(e) == "D8F3":
                    self.hito("El tren del presidente llega a (18,9)")
                    return
            except J.Accidente:
                pass
            j.vuelve(f)
            del self.hitos[h:]
            for _ in range(2):
                j.turno()
            j.espera_dia()
        raise RuntimeError("no hay manera")


def main(que):
    if que == "juega":
        p = Partida()
        p.juega()
        p.j.escribe_diario(TECLAS, "Take the A Train: una partida ganada, desde el encendido")
        with open(os.path.join(AQUI, "partida_hitos.txt"), "w", encoding="utf-8", newline="\n") as f:
            f.writelines("%d %s\n" % h for h in p.hitos)
        print("%d sucesos de teclado" % len(p.j.diario))
    else:
        import maquina as Q
        m = Q.Maquina()
        d = J.lee_diario(TECLAS)
        J.repite(d, m)
        j = J.Jugador.__new__(J.Jugador)
        j.m = m
        donde = m.hasta(*J.SUCESOS, tope=200000)
        print("%s  %s" % ({0xD8F3: "GANADA"}.get(donde, "PERDIDA"), j.dice()))


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    main(sys.argv[1] if len(sys.argv) > 1 else "repite")
