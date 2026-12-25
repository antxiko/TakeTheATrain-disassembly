"""Lo que la maquinaria (tools/bancos.py) necesita saber de ESTE cartucho, medido en los bytes de la ROM.

MegaROM ASCII de 16 KB: ocho bancos, con el registro 0x6000 para la ventana 0x4000 y el 0x7000 para la 0x8000; el banco 0x10
en la ventana 0x8000 es la RAM de pila (8 KB). Al arrancar, b00:4010 copia el codigo maquina a la RAM: a las paginas 0 y 1
(0x1E00-0x7FFF, debajo de la BIOS y del cartucho) y a 0xC780; despues reinicia el ordenador con el BASIC del banco 1 a la
vista. Por eso un banco puede llevar trozos que corren en sitios distintos: cada trozo es un modulo con el org de donde corre,
y el listado de un banco (src/atrain_bXX.asm) es la suma de los suyos, en orden.
"""
ROM = "atrain.rom"
TAM = 0x4000
# trozo -> (desplazamiento en la ROM, bytes, org, que es)
MODULOS = {
    "b00": (0x00000, 0x0E00, 0x4000, "el arranque, donde lo ve el ordenador al encenderse"),
    "b00_6E00": (0x00E00, 0x1200, 0x6E00, "codigo que b00:415C copia a la RAM, a 0x6E00"),
    "b00_1E00": (0x02000, 0x2000, 0x1E00, "codigo que b00:4146 copia a la RAM, a 0x1E00"),
    "b01": (0x04000, 0x4000, 0x8000, "el programa en BASIC"),
    "b02": (0x08000, 0x4000, 0x4000, "datos"),
    "b03_3E00": (0x0C000, 0x3000, 0x3E00, "codigo que b00:4182 copia a la RAM, a 0x3E00"),
    "b03": (0x0F000, 0x1000, 0xB000, "el resto del banco"),
    "b04_C780": (0x10000, 0x1780, 0xC780, "codigo que b00:419D copia a la RAM, a 0xC780"),
    "b04": (0x11780, 0x2880, 0x9780, "el resto del banco"),
    "b05": (0x14000, 0x4000, 0x8000, "banco 5"),
    "b06": (0x18000, 0x4000, 0x8000, "banco 6"),
    "b07": (0x1C000, 0x4000, 0x8000, "banco 7"),
}
ORDEN = list(MODULOS)
EN_RAM = ["b00_6E00", "b03_3E00", "b04_C780"]        # los que llevan codigo; el mapa de 0x1E00 no
BANCOS = ["b%02X" % b for b in range(8)]

# (modulo, pc de la llamada) -> banco que hay entonces en 0x8000
BANCO_A_MANO = {}
# Tablas de saltos: (modulo, tabla, entradas)
TABLAS = []


def trozos(banco):
    return [m for m in ORDEN if m[:3] == banco]


if __name__ == "__main__":
    import os
    import sys
    if sys.argv[1] == "parte":
        with open(sys.argv[2], "rb") as f:
            d = f.read()
        for m, (a, n, _o, _t) in MODULOS.items():
            with open(os.path.join(sys.argv[3], m + ".bin"), "wb") as f:
                f.write(d[a:a + n])
