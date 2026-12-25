"""Los nombres de la RAM de este juego.

Las variables del BASIC son enteros de cinco bytes (tipo, dos letras y el valor) que el programa da de alta en orden en las lineas 10020 a 10110,
con el principio de la zona puesto en 0xC000 (linea 1010): por eso el codigo maquina las lee y las escribe por su direccion. tools/basico.py
calcula las direcciones; tests/test_listado.py comprueba que son estas.
"""
BASIC = {                                            # nombre: que es
    "A0": "A0: dibujo, o dato de paso", "A1": "A1: columna", "A2": "A2: fila",
    "PF": "PF: el cursor de los ajustes, 0 en un punto, 1 en una estacion",
    "PX": "PX: columna del cursor de los ajustes", "PY": "PY: fila del cursor de los ajustes", "PT": "PT: tren (posicion en la ficha del punto)",
    "PD": "PD: como esta el punto", "A8": "A8: direccion", "A9": "A9: la otra direccion",
    "TN": "TN: el tren de turno", "TD": "TD: direccion del tren; 0 accidentado, 5 parado", "TX": "TX: columna de la cabeza", "TY": "TY: fila de la cabeza",
    "T1": "T1: columna de la cola", "T2": "T2: fila de la cola", "T3": "T3: columna que hay que borrar", "T4": "T4: fila que hay que borrar",
    "TF": "TF: 0 el tren A, 1 pasajeros, 2 mercancias", "TM": "TM: marcha atras; 2, sin comprar", "T8": "T8: columna de la ultima estacion",
    "T9": "T9: fila de la ultima estacion", "TP": "TP: pasajeros", "TC": "TC: railes a bordo", "TS": "TS: medias horas de espera", "TR": "TR: no se usa",
    "TZ": "TZ: 1 + el tren con el que choca", "MF": "MF: respuesta de la rutina", "M1": "M1: direccion en la que mover", "M2": "M2: no se usa",
    "SF": "SF: 0 si hay estacion", "ST": "ST: el tren que mira la estacion", "SS": "SS: salida, 0 HH, 1 las 6, 2 las 12, 3 las 18, 4 las 21",
    "SI": "SI: progreso de la estacion", "SH": "SH: casas alrededor", "SR": "SR: no se usa", "BM": "BM: alto del mapa", "BP": "BP: primera fila que se ve",
    "XM": "XM: ancho de la ventana", "YM": "YM: alto de la ventana, menos 1", "TE": "TE: el ultimo tren, 7", "W1": "W1: el dinero para grabar, parte alta",
    "W2": "W2: el dinero para grabar, parte baja", "DY": "DY: dia", "TI": "TI: hora", "CM": "CM: 1, en los ajustes", "QM": "QM: gastos de hoy",
    "QP": "QP: ingresos de hoy", "RN": "RN: railes puestos", "WF": "WF: 1, hay que borrar el panel", "AC": "AC: carga del tren A, la que se ensena",
    "DN": "DN: 1, de noche", "MS": "MS: mensaje pedido", "RM": "RM: 0 INS, 1 DEL", "KB": "KB: la tecla", "RP": "RP: 1, informe abierto",
    "WN": "WN: suceso: 1 meta, 2 pausa, 3 grabar, 4 plazo, 99 parar", "TT": "TT: 1, y media", "RJ": "RJ: rumbo del tren A de noche",
    "YR": "YR: la fila mas al norte a la que ha llegado el tren A", "NP": "NP: puntos", "NS": "NS: estaciones", "MT": "MT: lo que le queda al mensaje",
    "OT": "OT: hay que hacer el ruido del tren", "R1": "R1: el tren que estaba de turno", "CS": "CS: 1 campanilla de cargar, 2 de descargar",
    "V1": "V1: no se usa", "V2": "V2: no se usa", "VF": "VF: 1, ya ha ganado", "RD": "RD: direccion pedida", "MV": "MV: se ha movido algun tren",
    "Q0": "Q0: gastos del dia", "Q1": "Q1: gastos de ayer", "Q2": "Q2: gastos de antes de ayer", "Q3": "Q3: ingresos de ayer",
    "Q4": "Q4: ingresos de antes de ayer", "B0": "B0: ondas del pitido", "B1": "B1: media onda alta", "B2": "B2: media onda baja",
    "YX": "YX: progreso, en tanto por ciento",
}
ORDEN = ("A0 A1 A2 PF PX PY PT PD A8 A9 TN TD TX TY T1 T2 T3 T4 TF TM T8 T9 TP TC TS TR TZ MF M1 M2 SF ST SS SI SH SR BM BP XM YM TE W1 W2 DY "
         "TI CM QM QP RN WF AC DN MS RM KB RP WN TT RJ YR NP NS MT OT R1 CS V1 V2 VF RD MV Q0 Q1 Q2 Q3 Q4 B0 B1 B2 YX").split()
VARS = {0xC003 + 5 * i: v for i, v in enumerate(ORDEN)}

RAM = {0xC111: "KB: la tecla", 0xC210: "ZS, el dinero: el exponente y el signo", 0xC211: "ZS: las cifras 1 y 2", 0xC212: "ZS: las cifras 3 y 4", 0xC213: "ZS: las cifras 5 y 6",
       0xC200: "la RAM para la pagina 0", 0xC202: "la RAM para la pagina 1", 0xC204: "las ranuras de ahora", 0xC205: "y las secundarias",
       0xC206: "paginas por buscar", 0xC207: "un paso de ranura", 0xC208: "RAM solo en la pagina 0", 0xC209: "y sus secundarias", 0xC20A: "RAM en las paginas 0 y 1", 0xC20B: "y sus secundarias",
       0xC201: "la secundaria para la pagina 0", 0xC203: "la secundaria para la pagina 1",
       0xC873: "ranuras: RAM en las paginas 0 y 1", 0xC874: "y las secundarias", 0xC877: "ranuras del BASIC", 0xC878: "y las secundarias",
       0xC87B: "primer puntero", 0xC87D: "segundo puntero", 0xC87F: "tercer puntero", 0xC881: "la respuesta", 0xC89E: "ranuras: cartucho", 0xC89F: "y las secundarias",
       0xC8A0: "ranuras: RAM abajo y cartucho en 0x8000", 0xC8A1: "y las secundarias", 0xC8A2: "X", 0xC8A3: "Y", 0xC8A4: "pagina de la VRAM", 0xC8A5: "ancho", 0xC8A6: "alto",
       0xC8A7: "color", 0xC8A8: "direccion", 0xC8B8: "hay partida guardada", 0xC8F0: "el sitio", 0xC8F1: "la linea", 0xC8F2: "filas que faltan",
       0xC8F3: "izquierda del recuadro", 0xC8F4: "arriba", 0xC8F5: "derecha", 0xC8F6: "abajo",
       0xCAB7: "cifra 1", 0xCAB8: "cifra 1 de 5", 0xCAB9: "cifra 2 de 5", 0xCABA: "cifra 3 de 5", 0xCABB: "cifra 4 de 5", 0xCABC: "cifra 5 de 5", 0xD51E: "el signo",
       0x4421: "media onda alta", 0x4422: "media onda baja", 0x4423: "dato guardado", 0x4424: "dato guardado", 0x4771: "1: no pites", 0x4FF1: "la via de antes",
       0x55A6: "tren elegido, menos 1", 0x55A7: "el de antes", 0x6112: "el mensaje", 0x62A6: "la ultima ficha", 0x62A8: "filas que faltan", 0x62A9: "pasos de cada lado",
       0x62AB: "la ultima ficha", 0x62AD: "centro del tren, X", 0x62AF: "centro del tren, Y", 0x62B1: "la casilla del cursor", 0x62B3: "la mejor ficha", 0x62B5: "la mejor casilla",
       0x62B7: "la ultima ficha", 0x62B9: "sitio en la matriz", 0x7000: "el registro del banco de 0x8000", 0x6000: "el registro del banco de 0x4000", 0xFFFF: "las ranuras secundarias",
       0xF6C4: "ARYTAB: donde empieza la matriz S", 0x3F26: "trabajo del PC-8801", 0x4374: "SP del PC-8801"}
PUERTO_RESTOS = {0x5C: "plano azul del PC-8801", 0x5F: "memoria normal del PC-8801"}
BIOS = {0x009C: "BIOS CHSNS: hay una tecla?", 0x009F: "BIOS CHGET: la lee", 0x0156: "BIOS KILBUF", 0x0000: "reinicia el ordenador"}
REGISTROS = {32: "SX, baja", 33: "SX, alta", 34: "SY, baja", 35: "SY: la pagina", 36: "DX, baja", 37: "DX, alta", 38: "DY, baja", 39: "DY: la pagina", 40: "NX, baja",
             41: "NX, alta", 42: "NY, baja", 43: "NY, alta", 44: "el color", 45: "hacia donde", 46: "la orden"}
MENSAJES = {}


def nombre(d):
    if d in RAM:
        return RAM[d]
    if d in VARS:
        return BASIC[VARS[d]]
    if d - 1 in VARS:
        return VARS[d - 1] + ", byte alto"
    return None
