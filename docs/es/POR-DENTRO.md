# Por dentro

## Medio juego está en BASIC

El programa principal son **340 líneas de BASIC**, el lenguaje que trae el MSX. Van en [src/atrain.bas](https://github.com/antxiko/TakeTheATrain-disassembly/blob/main/src/atrain.bas), tal como están en el cartucho. Para lo que tiene que ir deprisa, el BASIC llama a rutinas en código máquina.

Al encender, el cartucho lo copia todo a la memoria y **reinicia el ordenador**. Entonces el MSX encuentra el programa y lo arranca como si lo hubieras escrito tú.

## Rehacer la ROM

La imagen no se distribuye. Con la tuya en la raíz como `atrain.rom` (131.072 bytes, sha1 `5fd07ed5b7c0492d42ed91a54a0fe80ce6e4e40d`):

    make comprueba    # el sha256 del volcado
    make              # los listados, el reensamblado byte a byte y las comprobaciones
    make test         # las pruebas (las del juego necesitan gcc y la ROM de un MSX2)
    make web          # las páginas, con Jekyll

`python tools/partida.py repite` juega la partida ganada delante de ti.

## Las cifras

| | |
|---|---|
| bytes | 131.072 |
| de ellos, código máquina | 17.761 |
| y datos, con el BASIC | 113.311 |
| bytes sin identificar | 0 |
| instrucciones | 7.840 |
| instrucciones comentadas | 3.937 (50,2 %) |
| rutinas y etiquetas | 984 |

**El mapa, comparado** con el que pinta el cartucho en las 249 filas que se pueden ver: 0 puntos distintos. Todo está medido en nuestro emulador, no en un MSX de verdad. Los precios de la vía y las estaciones, leídos en el programa.

## La pila

Guarda una sola partida, con la **Q**. Del mapa solo guarda las 3.143 casillas que pueden cambiar. **Le sobran nueve bytes.**

## Quién lo hizo

El título dice **Artdink**, y debajo, **Pony Canyon**. Ni una persona, ni el año: 1989 es el de la base de datos de openMSX.

Según [Wikipedia en japonés](https://ja.wikipedia.org/wiki/A%E5%88%97%E8%BB%8A%E3%81%A7%E8%A1%8C%E3%81%93%E3%81%86_%281985%E5%B9%B4%E3%81%AE%E3%82%B3%E3%83%B3%E3%83%94%E3%83%A5%E3%83%BC%E3%82%BF%E3%82%B2%E3%83%BC%E3%83%A0%29), el juego original es de **1985**, de Artdink. Lo dirigió y programó **Tatsuro Nagahama** (永浜達郎; la lectura del nombre es nuestra). De ahí salen también «la residencia» y «la casa de campo»: el cartucho no les pone nombre.

## Las otras copias

Hay **dos traducciones al inglés** de un aficionado, «Django». Solo cambian los textos, y una de ellas unas letras. Las de aquí son nuestras.
