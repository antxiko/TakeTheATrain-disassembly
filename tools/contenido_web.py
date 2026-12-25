#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Take the A Train'
EDITOR = 'Artdink / Pony Canyon'
ANIO = 1989
REPOSITORIO = 'https://github.com/antxiko/TakeTheATrain-disassembly'
SHA1 = '5fd07ed5b7c0492d42ed91a54a0fe80ce6e4e40d'
TAM = 131072
CODIGO = 17761
DATOS = 113311
RUTINAS = 984
INSTRUCCIONES = 7840
COMENTARIOS = 3937


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Take the A Train</em> es un juego de Artdink, en la versi&oacute;n de Pony Canyon de 1989, para MSX. Todos los '
       'derechos sobre el juego siguen siendo de sus titulares. Este trabajo es de preservaci&oacute;n, estudio y '
       'documentaci&oacute;n, y la imagen del original no se distribuye.',
 'en': '<em>Take the A Train</em> is a 1989 Artdink and Pony Canyon game for the MSX. All rights in the game remain with their '
       'holders. This is preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Take the A Train (MSX2) - desensamblado comentado',
        'claim': 'Tienes un a&ntilde;o, algo de dinero y un pa&iacute;s entero por delante: hay que tender la v&iacute;a por la '
                 'que pase <b>el tren del presidente</b>. Aqu&iacute; est&aacute; <b>el mapa entero</b>, con las f&oacute;rmulas '
                 'exactas del dinero y la partida ganada en 51 d&iacute;as. Y su gran secreto: <b>el camino est&aacute; '
                 'escondido</b>, y sin saberlo no se puede ganar.',
        'ficha': ['hecho por <b>Artdink</b>',
                  '&copy; <b>Pony Canyon</b>',
                  '<b>MSX2</b>, <b>128 KB</b> y RAM con pila',
                  'Volcado <b>5fd07ed5...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la ROM</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro.'},
 'en': {'titulo': 'Take the A Train (MSX2) - commented disassembly',
        'claim': "You have a year, some money and a whole country ahead: you must lay the track for <b>the president's "
                 'train</b>. Here is <b>the whole map</b>, with the exact money formulas and the game won in 51 days. And its '
                 'great secret: <b>the way is hidden</b>, and unless you know it you cannot win.',
        'ficha': ['made by <b>Artdink</b>',
                  '&copy; <b>Pony Canyon</b>',
                  '<b>MSX2</b>, <b>128 KB</b> and battery RAM',
                  'Dump <b>5fd07ed5...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the ROM's own data</b> "
                 'or from <b>running it</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'what you have to do, the keys and the trains',
   'qu&eacute; hay que hacer, las teclas y los trenes'),
  ('THE-MAP.html', 'EL-MAPA.html', 'The map', 'El mapa', 'whole, with its two traps', 'entero, con sus dos trampas'),
  ('THE-SOLUTION.html',
   'LA-SOLUCION.html',
   'The solution',
   'La soluci&oacute;n',
   'won in 51 days, step by step',
   'ganado en 51 d&iacute;as, paso a paso'),
  ('THE-SUMS.html',
   'LAS-CUENTAS.html',
   'The sums',
   'Las cuentas',
   'what comes in, what goes out and how a town grows',
   'lo que entra, lo que sale y c&oacute;mo crece un pueblo'),
  ('THE-PICTURES.html',
   'LOS-DIBUJOS.html',
   'The pictures',
   'Los dibujos',
   'the pieces, the screens and the photographs',
   'las piezas, las pantallas y las fotograf&iacute;as'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'two tunes and nine noises',
   'dos m&uacute;sicas y nueve ruidos'),
  ('THE-TEXTS.html', 'LOS-TEXTOS.html', 'The texts', 'Los textos', 'all of them, translated', 'todos, traducidos')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'the key that stops the game and the hour that is a month',
   'la tecla que para el juego y la hora que es un mes')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'a game written in BASIC',
   'un juego escrito en BASIC')]]

VIEJAS = {}

LOGOTIPO = 'titulo.png'
