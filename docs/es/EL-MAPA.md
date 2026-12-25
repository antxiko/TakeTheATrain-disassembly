# El mapa

Son 26 casillas de ancho por 254 de alto. En la pantalla solo ves un trozo. Aquí está entero, cortado en cuatro tiras: **el norte a la izquierda y el sur a la derecha**.

[![el mapa](../imagenes/mapa_tiras_peq.png)](../imagenes/mapa_tiras.png)

La residencia del presidente está abajo del todo, y su casa de campo, arriba.

De una pieza, a su tamaño:

[![el mapa, de una pieza](../imagenes/mapa_entero_peq.png)](../imagenes/mapa_entero.png)

## Trampa 1. El camino está escondido

**No hay ningún paso visible de sur a norte.** Los bosques lo cierran.

Pero **diez casillas pintadas de bosque no son bosque**. Se puede tender vía por ellas. Las esconde `camufla`, 0x5E52.

![los pasos escondidos](../imagenes/pasos_escondidos.png)

Están en tres sitios:

| Fila | Columna |
|---|---|
| 130 | 23 |
| 127 | 15 |
| 75 y 76 | de la 18 a la 21 |

Las filas se cuentan desde el norte y las columnas desde la izquierda. Sin pasar por ahí no hay camino: lo hemos comprobado con un programa que prueba todos.

Al pasar, el tren desaparece, como en un túnel:

![el túnel](../imagenes/tunel.gif)

## Trampa 2. Un campo cierra el paso

Casi al final, en la fila 25, un pueblo ocupa todo el ancho. El único hueco es **un campo de cultivo**, y por los campos no pasa la vía.

La solución es hacer que **el pueblo crezca**. Pon una estación cerca y lleva hasta ella un tren de pasajeros desde muy lejos. El campo desaparece:

![el pueblo crece](../imagenes/ciudad.gif)

![el lazo del pueblo](../imagenes/trazado_ciudad.png)

Por qué funciona está en [LAS CUENTAS](LAS-CUENTAS.html).
