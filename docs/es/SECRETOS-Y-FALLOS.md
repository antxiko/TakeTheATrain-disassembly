# Secretos y fallos

## La tecla que para el juego

Pulsa **CTRL y P a la vez**. El juego se para y te quedas en el BASIC del ordenador. **La pantalla no cambia**, pero puedes escribir a ciegas.

Para ver el programa, escribe esto, con RETURN en cada línea:

    SCREEN0
    LIST

Para seguir la partida **con 900.000 de dinero**:

    ZS=90000:WN=0:GOTO21150

Las dos cosas están probadas. Creemos que era la tecla de los autores.

## El camino escondido

Es el gran secreto del juego: diez casillas de bosque que no son bosque. Está en [EL MAPA](EL-MAPA.html).

## Un mes que dura una hora

El día 334 sale un aviso: «アト 1時 デス», **«queda 1 hora»**. En realidad queda **un mes**. En las letras del cartucho no está el signo de «mes»: en su sitio hay otro.

## Las marcas del final están mal

![las marcas](../imagenes/final_bueno.png)

- **Los raíles** se cuentan de 256 en 256 y se pierden: pusimos 341, y pone 85.
- **Las estaciones y los desvíos** salen a 0 si no has abierto nunca el informe.

## Cinco filas que nadie ve

El mapa tiene **cinco filas más al norte** que la pantalla no llega a enseñar.

## Lo que quedó dentro

- **Trozos de otro ordenador.** El programa todavía tiene rutinas que escriben donde el MSX no tiene nada. Creemos que son del PC-8801, porque casan con él.
- Notas de los autores en el programa: «4/7 11:00 AT23», «main.BAS No.200586».
- Dibujos sin usar: cifras de colores y unas flechas rojas. Las hemos usado nosotros en el dibujo de las teclas.
- **Más de la cuarta parte del cartucho está vacía**: es lo que hubiera en la memoria al grabarlo.
