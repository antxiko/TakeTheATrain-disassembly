"""Las pruebas lentas: el cartucho ejecutado (tools/maquina.c, con la BIOS de un MSX2). Unos minutos."""
import hashlib
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import coteja as K  # noqa: E402
import escenas as E  # noqa: E402
import formatos as F  # noqa: E402
import jugador as J  # noqa: E402
import maquina as Q  # noqa: E402
import partida as G  # noqa: E402
import pruebas as T  # noqa: E402


class Pantallas(unittest.TestCase):
    def test_principio(self):
        self.assertEqual({k: v for k, v in K.principio().items() if v}, {})

    def test_mapa_entero_e_informe(self):
        r, _ = K.recorre()
        self.assertEqual(r["mapa"], (64, 249, 6, 254, 0))        # 249 filas a la vista, de la 6 a la 254, y ningun punto distinto
        self.assertEqual(r["informe"], 0)

    def test_escenas(self):
        for f, tope in ((E.mercancias, 0), (E.tunel, 0), (E.ciudad, 0), (E.ajustes, 0), (E.dia_y_noche, 0), (E.choque, 11), (E.presidente, 0)):
            g, _, _ = f()
            self.assertGreater(g.miradas, 5, f.__name__)
            self.assertLessEqual(g.malos, tope, f.__name__)


class Partida(unittest.TestCase):
    def test_ganada_solo_con_teclas(self):
        """Desde el encendido, con tools/partida.txt; de paso se compara la pantalla con la VRAM y al final, las cifras."""
        r, j = K.partida(60)
        self.assertTrue(r["gana"])
        self.assertGreater(r["mapa"][0], 90)
        self.assertLessEqual(r["mapa"][1], 2)
        self.assertEqual(r["final"], [1, 0])
        self.assertEqual((j.v("DY"), j.v("TI")), (51, 23))

    def test_las_teclas_son_de_un_msx(self):
        self.assertEqual({k for _, k in J.lee_diario(G.TECLAS)} - set(Q.TECLAS), {""})


class Reglas(unittest.TestCase):
    def test_ingresos_y_cuentas(self):
        ll, noches = T.ingresos()
        self.assertGreater(len(ll), 20)
        for x in ll:
            self.assertEqual(x[3], x[4], x)
        self.assertGreater(len(noches), 3)
        for a, b in noches:
            self.assertAlmostEqual(a, b, 3)

    def test_marcha_atras(self):
        r = T.marcha_atras()
        self.assertEqual(sorted(r[0])[len(r[0]) // 2], 1)
        self.assertEqual(sorted(r[1])[len(r[1]) // 2], 2)

    def test_quitar_via_grua_y_compra(self):
        r = T.grua_y_compra()
        self.assertEqual(r["via levantada"], 0)
        self.assertEqual((r["levantar"], r["grua"], r["comprar"]), (2 + 1, 100 + 1, 200 + 1))     # y 1 del paso
        self.assertIn(r["accidente"], (1800, 1801, 1802))
        self.assertEqual(r["retirado"], (2, 255))
        self.assertEqual(r["otra vez"], {"d": 8, "x": 16, "tm": 0})

    def test_salida_a_su_hora(self):
        for h, m in T.salida_a_las_seis():
            self.assertIn((h, m), ((6, 0), (6, 1)))

    def test_finales(self):
        self.assertEqual(T.pierde_tren_a()[1][0], "DA8F")
        self.assertEqual(T.pierde_dinero()[1][0], "DB0B")
        self.assertEqual(T.pierde_presidente()[1][0], "D8A4")

    def test_grabar(self):
        r = T.graba_y_sigue()
        self.assertTrue(r["mapa_igual"] and r["fichas_iguales"])
        self.assertEqual(r["dinero"][0], r["dinero"][1])
        self.assertEqual(r["firma"], "55aa")

    def test_ctrl_p(self):
        self.assertEqual(T.dinero_a_mano().zs(), 90000)
        m = T.lista().m
        t = bytes(m.vram[:960]).decode("latin-1")
        self.assertIn("22780 NM=0:IF WN=99 THEN STOP", t)


class Volcados(unittest.TestCase):
    def test_traducciones_de_django(self):
        if not os.environ.get("ATRAIN_VOLCADOS"):
            self.skipTest("hacen falta las dos traducciones al ingles: ATRAIN_VOLCADOS=carpeta")
        n = {"68e5af8344fc9db0190b1e0981ed44958a50e7ed": 258, "3f421ab393f76acfab85482b4f77b1a80bbd3e32": 462}
        for f in os.listdir(os.environ["ATRAIN_VOLCADOS"]):
            if f.startswith("Take the A Train"):
                with open(os.path.join(os.environ["ATRAIN_VOLCADOS"], f), "rb") as g:
                    d = g.read()
                h = hashlib.sha1(d).hexdigest()
                self.assertEqual(sum(a != b for a, b in zip(d, F.ROM)), n.pop(h))
        self.assertEqual(n, {})


if __name__ == "__main__":
    unittest.main()
