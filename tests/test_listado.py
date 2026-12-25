"""Las pruebas rapidas: el listado, el programa en BASIC, los textos y los datos, sin ejecutar nada. Sin numpy ni PIL."""
import hashlib
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import bancos  # noqa: E402
import basico  # noqa: E402
import cartucho as C  # noqa: E402
import formatos as F  # noqa: E402
import mano  # noqa: E402
import monta  # noqa: E402
import textos  # noqa: E402
import variables as V  # noqa: E402

SHA = "84273badc70f6811fa2a322c65a80e1d9237015f47cd3df056fe2519e35bbe6b"


def byte(m, a):
    o, _, g, _ = C.MODULOS[m]
    return F.ROM[o + a - g]


def bloque(m, a, n):
    o, _, g, _ = C.MODULOS[m]
    return F.ROM[o + a - g:o + a - g + n]


def listado(b):
    with open(os.path.join(RAIZ, "src", "atrain_%s.asm" % b), encoding="utf-8") as f:
        return f.read()


class Listado(unittest.TestCase):
    def test_la_rom_es_la_buena(self):
        self.assertEqual(len(F.ROM), 0x20000)
        self.assertEqual(hashlib.sha256(F.ROM).hexdigest(), SHA)

    def test_los_trozos_cubren_la_rom(self):
        a = 0
        for m in C.ORDEN:
            self.assertEqual(C.MODULOS[m][0], a, m)
            a += C.MODULOS[m][1]
        self.assertEqual(a, 0x20000)

    def test_un_listado_por_banco_con_el_nombre(self):
        for b in C.BANCOS:
            self.assertIn("Take the A Train", listado(b)[:400], b)

    def test_cada_banco_reensambla(self):
        todo = b"".join(s for b in C.BANCOS for _, s in monta.ensambla(b))
        self.assertEqual(todo, F.ROM)

    def test_las_notas_caen_en_su_sitio(self):
        self.assertEqual(mano.main(), 0)

    def test_no_quedan_saltos_ciegos(self):
        _, ts, _, _ = bancos.todo()
        self.assertEqual([m for m in C.ORDEN if ts[m].blind], [])

    def test_rutinas_con_nombre(self):
        for b in ("b00", "b03", "b04", "b05", "b06", "b07"):
            self.assertEqual(re.findall(r"^\tcall\s+(?:\w+,)?(L_[0-9A-F]{4})", listado(b), re.M), [], b)

    def test_la_mitad_comentada(self):
        n = c = 0
        for b in C.BANCOS:
            for g in re.finditer(r"^\t(?!def)[^;\n]+;[0-9a-f]{4}(.*)$", listado(b), re.M):
                n += 1
                c += ";" in g.group(1)
        self.assertGreater(n, 7500)
        self.assertGreaterEqual(c / n, 0.5)


class Basic(unittest.TestCase):
    def test_ida_y_vuelta(self):
        ls, fin = basico.lineas()
        self.assertEqual(len(ls), 340)
        self.assertEqual(basico.programa(basico.listado()), basico.BANCO[0x21:fin - 0x8000])

    def test_el_fichero_es_el_programa(self):
        with open(os.path.join(RAIZ, "src", "atrain.bas"), encoding="utf-8") as f:
            self.assertEqual(f.read(), basico.listado())

    def test_las_variables_estan_donde_las_busca_el_codigo(self):
        self.assertEqual({a: n for n, a in basico.variables().items()}, V.VARS)
        self.assertEqual(basico.variables()["KB"], 0xC111)      # donde escribe b04:D27E
        self.assertEqual(bloque("b04_C780", 0xD27E, 3), b"\x32\x11\xC1")

    def test_el_dinero_del_principio(self):
        v = bloque("b00_6E00", 0x7A80, 80)
        self.assertEqual(v[10] * 256 + v[12], 10000)

    def test_sin_azar(self):
        self.assertNotIn("RND", basico.listado())
        for b in C.BANCOS:
            self.assertNotRegex(listado(b), r"\tld a,r\b")


class Datos(unittest.TestCase):
    def test_solo_hay_paso_por_las_casillas_escondidas(self):
        """Sin ellas no se llega de la salida a la fila 26; con ellas, si; y mas alla, solo quitando el campo de (19,25)."""
        m = [list(F.ROM[0x2000 + 32 * y:0x2000 + 32 * y + 32]) for y in range(256)]
        tapa = {(23, 130), (15, 127)} | {(x, y) for x in range(18, 22) for y in (75, 76)}

        def llega(no=(), libre=()):
            s, q = {(16, 243)}, [(16, 243)]
            while q:
                x, y = q.pop()
                for a in (-1, 0, 1):
                    for b in (-1, 0, 1):
                        p = (x + a, y + b)
                        if p not in s and p not in no and 1 <= p[0] <= 26 and 1 <= p[1] <= 254 and (m[p[1]][p[0]] < 8 or p in libre):
                            s.add(p)
                            q.append(p)
            return min(y for _, y in s)
        self.assertGreater(llega(no=tapa), 127)
        self.assertEqual(llega(no={p for p in tapa if p[1] in (75, 76)}), 73)
        self.assertEqual(llega(), 26)
        self.assertLessEqual(llega(libre={(19, 25)}), 12)
        for p in tapa:
            self.assertLess(m[p[1]][p[0]], 8)

    def test_lo_que_se_graba_cabe(self):
        m = F.ROM[0x2000:0x4000]
        n = sum(1 for y in range(1, 255) for x in range(1, 27) if (lambda c: c < 0x40 or 0x80 <= c < 0x90 or 0x98 <= c < 0xB0)(m[32 * y + x]))
        self.assertEqual(n, 3143)                     # sobran nueve
        self.assertLessEqual(0x8010 + n, 0x8C60)

    def test_cada_via_tiene_sus_salidas(self):
        seguir, ramal = bloque("b00_6E00", 0x7BC3, 480), bloque("b00_6E00", 0x7DA3, 480)
        for t in list(range(8, 12)) + list(range(0x10, 0x28)):
            salidas = [d for d in (1, 2, 3, 4, 6, 7, 8, 9) if ramal[10 * t + d] == t]
            self.assertEqual(len(salidas), 3 if 0x10 <= t < 0x20 else 2, "%02X" % t)
            for d in salidas:                            # llegar por una salida lleva a otra
                e = seguir[10 * t + 10 - d]
                self.assertTrue(e, "%02X %d" % (t, d))

    def test_textos_traducidos(self):
        self.assertEqual(textos.main(), 0)
        for q, o, es, en in textos.traducciones():
            self.assertTrue(o and es and en, q)


if __name__ == "__main__":
    unittest.main()
