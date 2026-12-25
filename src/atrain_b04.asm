; ==========================================================================
; Take the A Train - Artdink / Pony Canyon - MSX2 - MegaROM de 128 KB (ASCII 16 KB) con RAM con pila
; Banco 4
; ==========================================================================
; Los trozos de este banco, en el orden en que estan en la ROM. Cada uno se ensambla aparte, con su org:
;   b04_C780  ROM 10000-1177F, corre o se lee en C780: codigo que b00:419D copia a la RAM, a 0xC780
;   b04       ROM 11780-13FFF, corre o se lee en 9780: el resto del banco

;#### TROZO b04_C780
; ==========================================================================
; b04_C780 - codigo que b00:419D copia a la RAM, a 0xC780
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c780


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
lca00h:	equ 0x0ca00

; ======================================================================
; CODIGO 0xc780..0xc873  (243 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LO QUE EL BASIC LLAMA CON USR (se copia a la RAM, a 0xC780) =====
; Una tabla de saltos. Casi todas las entradas ponen la RAM en las paginas 0 y 1, llaman a la rutina de 0x3E00 y vuelven a dejar el BASIC.
; ----------------------------------------------------------------------
usr_apunta_ranuras:		; Guarda en C877 y C878 las ranuras con las que corre el BASIC
	jp apunta_ranuras		;c780   ; Guarda en C877 y C878 las ranuras con las que corre el BASIC
usr_escribe:		; El texto de C87B, acabado en 0
	jp escribe		;c783   ; El texto de C87B, acabado en 0
usr_situa:		; Columna D y fila E, en letras de 8 x 8
	jp situa		;c786   ; Columna D y fila E, en letras de 8 x 8
usr_escribe_3_cifras:		; DE en tres cifras, con espacios delante
	jp escribe_3_cifras		;c789   ; DE en tres cifras, con espacios delante
usr_nada_2_C78C:		; Un `ret`
	jp nada_2		;c78c   ; Un `ret`
usr_escribe_d:		; La letra D
	jp escribe_d		;c78f   ; La letra D
usr_nada_2_C792:		; Un `ret`; detras queda la llamada a 0x1E03
	jp usr_nada_2		;c792   ; Un `ret`
usr_pitido:		; B0 ondas en el altavoz del teclado: B1 y B2, lo que duran la mitad de arriba y la de abajo
	jp p_pitido		;c795   ; B0 ondas en el altavoz del teclado
usr_nada_1_C798:		; Un `ret`; detras queda la llamada a 0x1E00 que ha dejado de usarse
	jp usr_nada_1		;c798   ; Un `ret`
usr_teclas_generales:		; Las teclas que valen siempre, el fin del plazo y el paso al tren siguiente
	jp p_teclas_generales		;c79b   ; Las teclas que valen siempre, el fin del plazo y el paso al tren siguiente
usr_avanza_reloj:		; Media hora mas; a medianoche cierra las cuentas del dia
	jp p_avanza_reloj		;c79e   ; Media hora mas
usr_color_de_ahora:		; Pone el color del suelo que toca a la hora que es
	jp p_color_de_ahora		;c7a1   ; Pone el color del suelo que toca a la hora que es
usr_mueve_tren:		; Un paso de un tren: la salida, la via, los puntos y la estacion
	jp p_mueve_tren		;c7a4   ; Un paso de un tren
usr_pinta_si_se_ve:		; Pinta A0 en la casilla (A1, A2) del mapa si cae en la ventana
	jp p_pinta_si_se_ve		;c7a7   ; Pinta A0 en la casilla
usr_carga_material:		; Coge un monton de 25 railes de la estacion
	jp p_carga_material		;c7aa   ; Coge un monton de 25 railes de la estacion
usr_descarga_material:		; Deja 25 railes en la estacion
	jp p_descarga_material		;c7ad   ; Deja 25 railes en la estacion
usr_pinta_panel:		; El panel que toque: ajustes de noche, o el de siempre
	jp p_pinta_panel		;c7b0   ; El panel que toque
usr_intercambia:		; Cambia entre si C87D bytes de C87B y de C87F: las variables A0, A1 y A2
	jp p_intercambia		;c7b3   ; Cambia entre si C87D bytes de C87B y de C87F
usr_cierra_informe:		; Quita el informe y repinta el mapa
	jp p_cierra_informe		;c7b6   ; Quita el informe y repinta el mapa
usr_abre_informe:		; Pone en el informe los trenes y sus cargas
	jp p_abre_informe		;c7b9   ; Pone en el informe los trenes y sus cargas
usr_refresca_informe:		; Repinta el tren que toca
	jp p_refresca_informe		;c7bc   ; Repinta el tren que toca
usr_marcha_de_noche:		; De noche el tren A sigue por la via en la direccion RJ
	jp p_marcha_de_noche		;c7bf   ; De noche el tren A sigue por la via en la direccion RJ
usr_panel_con_pitido:		; Pita, borra y pinta el panel de siempre
	jp p_panel_con_pitido		;c7c2   ; Pita, borra y pinta el panel de siempre
usr_pinta_carga:		; La carga del tren A, en toneladas: 10 por rail
	jp p_pinta_carga		;c7c5   ; La carga del tren A, en toneladas
usr_mira_al_lado:		; MF = lo que hay en el mapa en la direccion MF desde el tren; 255 si cae fuera de la ventana
	jp p_mira_al_lado		;c7c8   ; MF = lo que hay en el mapa en la direccion MF desde el tren
usr_avanza_el_A:		; El tren A da un paso en la direccion M1; si llega a una estacion, carga o descarga
	jp p_avanza_el_A		;c7cb   ; El tren A da un paso en la direccion M1
usr_apunta_punto:		; Da de alta el punto donde esta el tren, si no lo estaba
	jp p_apunta_punto		;c7ce   ; Da de alta el punto donde esta el tren, si no lo estaba
usr_borra_punto:		; Da de baja el punto donde esta el tren
	jp p_borra_punto		;c7d1   ; Da de baja el punto donde esta el tren
usr_turno_de_noche:		; Con el informe abierto o de noche: mueve el tren A una vez de cada cuatro
	jp p_turno_de_noche		;c7d4   ; Con el informe abierto o de noche
usr_panel_ajustes:		; El panel de los puntos y las estaciones
	jp p_panel_ajustes		;c7d7   ; El panel de los puntos y las estaciones
usr_quita_cursor_ajustes:		; Quita el cursor de los ajustes
	jp p_quita_cursor_ajustes		;c7da   ; Quita el cursor de los ajustes
usr_turno_de_ajustes:		; Una tecla del modo de ajustes
	jp p_turno_de_ajustes		;c7dd   ; Una tecla del modo de ajustes
usr_guarda_variables:		; Copia 40 variables del BASIC, de BM a T1 del informe, a la ficha 0x7A80
	jp p_guarda_variables		;c7e0   ; Copia 40 variables del BASIC, de BM a T1 del informe, a la ficha 0x7A80
usr_recupera_variables:		; Al reves: de 0x7A80 a las variables del BASIC
	jp p_recupera_variables		;c7e3   ; Al reves
usr_sigue_la_via:		; Por la via A0 viniendo en la direccion A8: A8 = la salida; en un punto, A9 = la otra
	jp p_sigue_la_via		;c7e6   ; Por la via A0 viniendo en la direccion A8
usr_via_con_ramal:		; A0 = la via que resulta de salir de la via A0 en la direccion A8; 0 si no puede ser
	jp p_via_con_ramal		;c7e9   ; A0 = la via que resulta de salir de la via A0 en la direccion A8
usr_via_entre:		; A0 = la via que entra en la direccion A9 y sale en la A8; 99 si no puede ser
	jp p_via_entre		;c7ec   ; A0 = la via que entra en la direccion A9 y sale en la A8
usr_nada_4_C7EF:		; Un `ret`
	jp usr_nada_4		;c7ef   ; Un `ret`
usr_lee_teclado:		; La tecla pulsada, a KB, con las letras traducidas a cifras y ordenes
	jp lee_teclado		;c7f2   ; La tecla pulsada, a KB, con las letras traducidas a cifras y ordenes
usr_pinta_mapa:		; Pinta las 25 filas de la ventana y los trenes que se vean
	jp p_pinta_mapa		;c7f5   ; Pinta las 25 filas de la ventana y los trenes que se vean
usr_mueve_ventana:		; Sube o baja la ventana ocho filas
	jp p_mueve_ventana		;c7f8   ; Sube o baja la ventana ocho filas
usr_pinta_tren:		; Borra la casilla que deja el tren y pinta sus dos coches
	jp p_pinta_tren		;c7fb   ; Borra la casilla que deja el tren y pinta sus dos coches
usr_trenes_en:		; MF = cuantos trenes tocan la casilla (A1, A2), y los repinta
	jp p_trenes_en		;c7fe   ; MF = cuantos trenes tocan la casilla
usr_danos:		; Lo que cuesta lo que habia en la casilla del accidente, y lo que queda
	jp p_danos		;c801   ; Lo que cuesta lo que habia en la casilla del accidente, y lo que queda
usr_busca_solar:		; En espiral, la primera casilla vacia o con un campo; MF = 1 si no hay
	jp p_busca_solar		;c804   ; En espiral, la primera casilla vacia o con un campo
usr_copia_vecinas:		; Las 25 casillas de alrededor, a la matriz S del BASIC
	jp p_copia_vecinas		;c807   ; Las 25 casillas de alrededor, a la matriz S del BASIC
usr_escribe_mapa:		; Mapa(A1, A2) = A0
	jp p_escribe_mapa		;c80a   ; Mapa
usr_lee_mapa:		; A0 = mapa(A1, A2)
	jp p_lee_mapa		;c80d   ; A0 = mapa
usr_escribe_punto:		; Alta, cambio o baja de una ficha de punto
	jp p_escribe_punto		;c810   ; Alta, cambio o baja de una ficha de punto
usr_lee_punto:		; PD = la posicion del punto para el tren PT; 0xFFFF si no hay punto
	jp p_lee_punto		;c813   ; PD = la posicion del punto para el tren PT
usr_escribe_estacion:		; Alta (SF 0), cambio (SF 1) o baja (SF 255) de una ficha de estacion
	jp p_escribe_estacion		;c816   ; Alta
usr_lee_estacion:		; SI, SH y SS de la estacion que hay ahi; SF = 1 si no hay
	jp p_lee_estacion		;c819   ; SI, SH y SS de la estacion que hay ahi
usr_guarda_tren:		; Las 16 variables del tren, a su ficha
	jp p_guarda_tren		;c81c   ; Las 16 variables del tren, a su ficha
usr_carga_tren:		; Las 16 variables del tren, desde su ficha
	jp p_carga_tren		;c81f   ; Las 16 variables del tren, desde su ficha
usr_busca_choque:		; TZ = 1 + el tren con el que choca, o 0
	jp p_busca_choque		;c822   ; TZ = 1 + el tren con el que choca, o 0
usr_cuenta_fichas:		; NP y NS: puntos y estaciones que hay
	jp p_cuenta_fichas		;c825   ; NP y NS
usr_pinta_fina:		; Copia el dibujo A0 al punto (A1 x 4, A2 x 4) de la pagina C8A4
	jp p_pinta_fina		;c828   ; Copia el dibujo A0 al punto
usr_pinta_celda:		; Copia el dibujo A0 a la casilla (A1, A2) de la ventana, salvo que sea uno de los diez camuflados
	jp p_pinta_celda		;c82b   ; Copia el dibujo A0 a la casilla
usr_pinta_celda_calada:		; Como pinta_celda, pero el color 0 no tapa
	jp p_pinta_celda_calada		;c82e   ; Como pinta_celda, pero el color 0 no tapa
usr_nada_3_C831:		; Un `ret`; detras queda la llamada a 0x8018
	jp usr_nada_3		;c831   ; Un `ret`
usr_borra_pantalla:		; Rellena la pagina 1 entera del color 1
	jp p_borra_pantalla		;c834   ; Rellena la pagina 1 entera del color 1
usr_nada_4_C837:		; Un `ret`
	jp usr_nada_4		;c837   ; Un `ret`
usr_borra_nada:		; Un `ret`: aqui borraba la pantalla el PC-8801
	jp p_borra_nada		;c83a   ; Un `ret`
usr_borra_panel:		; Borra el panel de la derecha si hace falta
	jp p_borra_panel		;c83d   ; Borra el panel de la derecha si hace falta
usr_borra_lista:		; Borra solo la lista de trenes del panel
	jp p_borra_lista		;c840   ; Borra solo la lista de trenes del panel
usr_sin_color:		; Un `ret`: ponia el color en otra version
	jp p_sin_color		;c843   ; Un `ret`
usr_informe_dinero:		; Los gastos y los ingresos de hoy
	jp p_informe_dinero		;c846   ; Los gastos y los ingresos de hoy
usr_coge_el_A:		; Guarda el tren de turno y carga el tren A
	jp p_coge_el_A		;c849   ; Guarda el tren de turno y carga el tren A
usr_tecla_ins_del:		; INS y DEL eligen; el espacio cambia de uno a otro. MF = 1 si la tecla es de construir
	jp p_tecla_ins_del		;c84c   ; INS y DEL eligen
usr_direccion_pedida:		; RD = la cifra de la tecla; MF = lo que hay alli
	jp p_direccion_pedida		;c84f   ; RD = la cifra de la tecla
usr_levanta_via:		; Quita la via donde esta el tren y la carga
	jp p_levanta_via		;c852   ; Quita la via donde esta el tren y la carga
usr_alta_o_baja_punto:		; Segun el dibujo que va a quedar, da de alta o de baja el punto
	jp p_alta_o_baja_punto		;c855   ; Segun el dibujo que va a quedar, da de alta o de baja el punto
usr_tiende_via:		; Pone la via A0 donde esta el tren y la descuenta de la carga
	jp p_tiende_via		;c858   ; Pone la via A0 donde esta el tren y la descuenta de la carga
usr_empalma:		; Une la via a la que ya habia en la casilla de llegada
	jp p_empalma		;c85b   ; Une la via a la que ya habia en la casilla de llegada
usr_pantalla_de_juego:		; SCREEN 5, los dibujos del banco 2 y la pagina de los recuadros
	jp pantalla_de_juego		;c85e   ; SCREEN 5, los dibujos del banco 2 y la pagina de los recuadros
usr_paleta_y_borra:		; Borra la pagina y pone la paleta del banco 5
	jp paleta_y_borra		;c861   ; Borra la pagina y pone la paleta del banco 5
usr_gasto_tren:		; 200: comprar un tren
	jp p_gasto_tren		;c864   ; 200
usr_gasto_grua:		; 100: retirar un tren accidentado
	jp p_gasto_grua		;c867   ; 100
usr_gasto_estacion:		; 400: construir una estacion
	jp p_gasto_estacion		;c86a   ; 400
usr_gasto_quitar_estacion:		; 200: quitar una estacion
	jp p_gasto_quitar_estacion		;c86d   ; 200
usr_gasto_accidente:		; 1800 mas 51 por pasajero
	jp p_gasto_accidente		;c870   ; 1800 mas 51 por pasajero

; ----------------------------------------------------------------------
; DATOS ranuras_y_punteros: C873 y C874, las ranuras de la RAM; C877 y C878,
;   las del BASIC; C87B, C87D y C87F, los tres punteros de trabajo; C881, el
;   resultado de una pregunta
;   0xc873..0xc883  (16 bytes)
DATA_ranuras_y_punteros:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c873  ................

; ======================================================================
; CODIGO 0xc883..0xc89e  (27 bytes)
; ======================================================================


usr_ensena_mapa:		; Pone a la vista la pagina 1, el mapa
	jp ensena_mapa		;c883   ; Pone a la vista la pagina 1, el mapa
usr_ensena_informe:		; Pone a la vista la pagina 2, el informe
	jp ensena_informe		;c886   ; Pone a la vista la pagina 2, el informe
usr_vuelve_al_mapa:		; Pone a la vista la pagina 1 y la borra
	jp vuelve_al_mapa		;c889   ; Pone a la vista la pagina 1 y la borra
usr_mensaje_de_salida:		; La hora y la palabra de que un tren sale
	jp mensaje_de_salida		;c88c   ; La hora y la palabra de que un tren sale
usr_escribe_letra:		; La letra A en (C8A2, C8A3), 8 x 8, tapando
	jp escribe_letra		;c88f   ; La letra A en
usr_hay_partida:		; C8B8 = 255 si en la RAM con pila estan 55 y AA
	jp hay_partida		;c892   ; C8B8 = 255 si en la RAM con pila estan 55 y AA
usr_graba:		; A la RAM con pila: lo que ha cambiado del mapa y todas las fichas
	jp graba		;c895   ; A la RAM con pila
usr_recupera:		; Al reves
	jp recupera		;c898   ; Al reves
usr_partida_nueva:		; El mapa y las fichas, de la ROM
	jp partida_nueva		;c89b   ; El mapa y las fichas, de la ROM

; ----------------------------------------------------------------------
; DATOS ranuras_y_vdp: C89E y C89F, ranuras con el cartucho; C8A0 y C8A1, con
;   la RAM abajo; C8A2 a C8A8, los datos de la orden del VDP: X, Y, pagina,
;   ancho, alto, color y direccion
;   0xc89e..0xc8a9  (11 bytes)
DATA_ranuras_y_vdp:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c89e  ...........

; ======================================================================
; CODIGO 0xc8a9..0xc8b8  (15 bytes)
; ======================================================================


usr_informe_empresa:		; Railes, puntos, estaciones y progreso
	jp informe_empresa		;c8a9   ; Railes, puntos, estaciones y progreso
usr_informe_cuentas:		; El dinero, y los gastos y los ingresos de ayer y de antes de ayer
	jp informe_cuentas		;c8ac   ; El dinero, y los gastos y los ingresos de ayer y de antes de ayer
usr_se_puede_comprar:		; El rotulo de las teclas 0 a 5
	jp se_puede_comprar		;c8af   ; El rotulo de las teclas 0 a 5
usr_no_se_puede_comprar:		; El rotulo de que no se puede comprar
	jp no_se_puede_comprar		;c8b2   ; El rotulo de que no se puede comprar
usr_escribe_5_cifras:		; DE en cinco cifras, con espacios delante
	jp escribe_5_cifras		;c8b5   ; DE en cinco cifras, con espacios delante

; ----------------------------------------------------------------------
; DATOS hay_partida_guardada: 255 si la hay
;   0xc8b8..0xc8b9  (1 bytes)
DATA_hay_partida_guardada:
	defb 000h	; c8b8

; ======================================================================
; CODIGO 0xc8b9..0xc8ef  (54 bytes)
; ======================================================================


usr_rotulo_sale:		; La palabra de que el tren del presidente anda
	jp rotulo_sale		;c8b9   ; La palabra de que el tren del presidente anda
usr_pregunta_nueva:		; NEW GAME (Y/N)
	jp pregunta_nueva		;c8bc   ; NEW GAME
usr_nada_4_C8BF:		; Un `ret`
	jp nada_4		;c8bf   ; Un `ret`
usr_rotulo_pausa:		; PAUSE(ESC-key)
	jp rotulo_pausa		;c8c2   ; PAUSE
usr_rotulo_grabar:		; To be continued y SAVE THE MAP ? (Y/N)
	jp rotulo_grabar		;c8c5   ; To be continued y SAVE THE MAP ?
usr_final_presidente:		; President was died !
	jp final_presidente		;c8c8   ; President was died !
usr_final_bueno:		; La fotografia, Thank you y las cifras de la partida
	jp final_bueno		;c8cb   ; La fotografia, Thank you y las cifras de la partida
usr_rotulo_sin_grabar:		; NOT SAVE !
	jp rotulo_sin_grabar		;c8ce   ; NOT SAVE !
usr_rotulo_pulsa:		; HIT ANY KEY !
	jp rotulo_pulsa		;c8d1   ; HIT ANY KEY !
usr_final_tren_a:		; A-Train was broken !
	jp final_tren_a		;c8d4   ; A-Train was broken !
usr_final_plazo:		; Time out! over a year.
	jp final_plazo		;c8d7   ; Time out! over a year
usr_final_dinero:		; No money !
	jp final_dinero		;c8da   ; No money !
usr_rotulo_ok:		; OK ? (Y-key)
	jp rotulo_ok		;c8dd   ; OK ?
usr_rehace_codigo:		; Vuelve a copiar del banco 4 el codigo de 0xCA00 en adelante
	jp rehace_codigo		;c8e0   ; Vuelve a copiar del banco 4 el codigo de 0xCA00 en adelante
usr_pinta_titulo:		; Borra y pinta el rotulo del banco 5
	jp pinta_titulo		;c8e3   ; Borra y pinta el rotulo del banco 5
usr_pinta_fotografia:		; La fotografia de la locomotora, de los bancos 6 y 7
	jp pinta_fotografia		;c8e6   ; La fotografia de la locomotora, de los bancos 6 y 7
usr_pregunta_musica:		; THEME MUSIC (Y/N)
	jp pregunta_musica		;c8e9   ; THEME MUSIC
usr_interrupciones_del_vdp:		; R#1 = 0x20: con interrupciones y la pantalla apagada
	jp interrupciones_del_vdp		;c8ec   ; R#1 = 0x20

; ----------------------------------------------------------------------
; DATOS no_es_la_primera: Distinto de 0 despues de jugar: el BASIC no vuelve a
;   borrar las teclas de funcion
;   0xc8ef..0xc8f0  (1 bytes)
DATA_no_es_la_primera:
	defb 000h	; c8ef

; ----------------------------------------------------------------------
; DATOS trabajo_recuadros: C8F0 a C8F2, cuentas de la pantalla del titulo;
;   C8F3 a C8F6, las esquinas del recuadro
;   0xc8f0..0xc8f7  (7 bytes)
DATA_trabajo_recuadros:
	defb 000h,000h,000h,000h,000h,000h,000h	; c8f0

; ======================================================================
; CODIGO 0xc8f7..0xc906  (15 bytes)
; ======================================================================


apunta_ranuras:		; Guarda en C877 y C878 las ranuras con las que corre el BASIC
	di			;c8f7
	in a,(0a8h)		;c8f8
	ld (0c877h),a		;c8fa   ; ranuras del BASIC
	ld a,(0ffffh)		;c8fd   ; las ranuras secundarias
	cpl			;c900
	ld (0c878h),a		;c901   ; y las secundarias
	ei			;c904
	ret			;c905

; ----------------------------------------------------------------------
; DATOS byte_suelto: Un byte a 0 entre dos rutinas
;   0xc906..0xc907  (1 bytes)
DATA_byte_suelto:
	defb 000h	; c906

; ======================================================================
; CODIGO 0xc907..0xcab7  (432 bytes)
; ======================================================================


rehace_codigo:		; Vuelve a copiar del banco 4 el codigo de 0xCA00 en adelante
	call pon_ram		;c907   ; Paginas 0 y 1 a la RAM
	call pon_cartucho		;c90a   ; Pone a la vista el cartucho, con la RAM con pila en 0x8000
	ld a,004h		;c90d   ; el banco 4
	ld (07000h),a		;c90f   ; el registro del banco de 0x8000
	ld de,lca00h		;c912   ; 0xCA00 en adelante, en el banco 4
	ld hl,08280h		;c915
	ld bc,01200h		;c918   ; 0x1200 bytes: hasta 0xDBFF
	ldir		;c91b
	call pon_cartucho		;c91d   ; Pone a la vista el cartucho, con la RAM con pila en 0x8000
	ld a,001h		;c920   ; vuelve el BASIC
	ld (07000h),a		;c922   ; el registro del banco de 0x8000
	jp pon_basic		;c925   ; Las ranuras del BASIC
escribe_letra:		; La letra A en (C8A2, C8A3), 8 x 8, tapando
	push af			;c928
	call espera_orden		;c929   ; Espera a que acabe la orden del VDP
	ld a,020h		;c92c
	out (099h),a		;c92e
	ld a,091h		;c930
	out (099h),a		;c932   ; R#17 = 32
	ld b,000h		;c934
	pop af			;c936
	sla a		;c937   ; A x 8: la columna de la letra
	rl b		;c939
	sla a		;c93b
	rl b		;c93d
	sla a		;c93f
	rl b		;c941
	out (09bh),a		;c943   ; R#32, SX, baja
	xor a			;c945
	out (09bh),a		;c946   ; R#33, SX, alta
	ld a,b			;c948
	sla a		;c949   ; la fila: 192 + 8 x (A / 32), en la pagina 0
	sla a		;c94b
	sla a		;c94d
	add a,0c0h		;c94f
	out (09bh),a		;c951   ; R#34, SY, baja
	ld a,000h		;c953
	out (09bh),a		;c955   ; R#35, SY: la pagina
	ld a,(0c8a2h)		;c957   ; X
	out (09bh),a		;c95a   ; R#36, DX, baja
	xor a			;c95c
	out (09bh),a		;c95d   ; R#37, DX, alta
	ld a,(0c8a3h)		;c95f   ; Y
	out (09bh),a		;c962   ; R#38, DY, baja
	ld a,(0c8a4h)		;c964   ; pagina de la VRAM
	out (09bh),a		;c967   ; R#39, DY: la pagina
	ld a,008h		;c969
	out (09bh),a		;c96b   ; R#40, NX, baja
	xor a			;c96d
	out (09bh),a		;c96e   ; R#41, NX, alta
	ld a,008h		;c970
	out (09bh),a		;c972   ; R#42, NY, baja
	xor a			;c974
	out (09bh),a		;c975   ; R#43, NY, alta
	out (09bh),a		;c977   ; R#44, el color
	out (09bh),a		;c979   ; R#45, hacia donde
	ld a,0d0h		;c97b   ; 0xD0: HMMM
	out (09bh),a		;c97d   ; R#46, la orden
	ld a,(0c8a2h)		;c97f   ; X
	add a,008h		;c982
	ld (0c8a2h),a		;c984   ; X
	ret			;c987
escribe_letra_calada:		; Lo mismo, con el color 0 transparente
	push af			;c988
	call espera_orden		;c989   ; Espera a que acabe la orden del VDP
	ld a,020h		;c98c
	out (099h),a		;c98e
	ld a,091h		;c990
	out (099h),a		;c992   ; R#17 = 32
	ld b,000h		;c994
	pop af			;c996
	sla a		;c997
	rl b		;c999
	sla a		;c99b
	rl b		;c99d
	sla a		;c99f
	rl b		;c9a1
	out (09bh),a		;c9a3   ; R#32, SX, baja
	xor a			;c9a5
	out (09bh),a		;c9a6   ; R#33, SX, alta
	ld a,b			;c9a8
	sla a		;c9a9
	sla a		;c9ab
	sla a		;c9ad
	add a,0c0h		;c9af
	out (09bh),a		;c9b1   ; R#34, SY, baja
	ld a,000h		;c9b3
	out (09bh),a		;c9b5   ; R#35, SY: la pagina
	ld a,(0c8a2h)		;c9b7   ; X
	out (09bh),a		;c9ba   ; R#36, DX, baja
	xor a			;c9bc
	out (09bh),a		;c9bd   ; R#37, DX, alta
	ld a,(0c8a3h)		;c9bf   ; Y
	out (09bh),a		;c9c2   ; R#38, DY, baja
	ld a,(0c8a4h)		;c9c4   ; pagina de la VRAM
	out (09bh),a		;c9c7   ; R#39, DY: la pagina
	ld a,008h		;c9c9
	out (09bh),a		;c9cb   ; R#40, NX, baja
	xor a			;c9cd
	out (09bh),a		;c9ce   ; R#41, NX, alta
	ld a,008h		;c9d0
	out (09bh),a		;c9d2   ; R#42, NY, baja
	xor a			;c9d4
	out (09bh),a		;c9d5   ; R#43, NY, alta
	out (09bh),a		;c9d7   ; R#44, el color
	out (09bh),a		;c9d9   ; R#45, hacia donde
	ld a,098h		;c9db   ; 0x98: LMMM con TIMP
	out (09bh),a		;c9dd   ; R#46, la orden
	ld a,(0c8a2h)		;c9df   ; X
	add a,008h		;c9e2
	ld (0c8a2h),a		;c9e4   ; X
	ret			;c9e7
espera_orden:		; Espera a que acabe la orden del VDP
	ld a,002h		;c9e8
	out (099h),a		;c9ea
	ld a,08fh		;c9ec
	out (099h),a		;c9ee   ; R#15 = 2
	in a,(099h)		;c9f0   ; el registro de estado
	and 001h		;c9f2
	jp nz,espera_orden		;c9f4   ; Espera a que acabe la orden del VDP
	xor a			;c9f7
	out (099h),a		;c9f8
	ld a,08fh		;c9fa
	out (099h),a		;c9fc   ; R#15 = 0
	in a,(099h)		;c9fe   ; el registro de estado
L_CA00:
	ret			;ca00
linea:		; LINE con lo que hay en C8A2 a C8A8
	call prepara_orden		;ca01   ; Los nueve registros comunes, por R#17
	ld a,070h		;ca04   ; 0x70: LINE
	out (09bh),a		;ca06   ; R#46, la orden
	call espera_orden		;ca08   ; Espera a que acabe la orden del VDP
	ret			;ca0b
rectangulo:		; HMMV con lo que hay en C8A2 a C8A8
	call prepara_orden		;ca0c   ; Los nueve registros comunes, por R#17
	ld a,0c0h		;ca0f   ; 0xC0: HMMV
	out (09bh),a		;ca11   ; R#46, la orden
	call espera_orden		;ca13   ; Espera a que acabe la orden del VDP
	ret			;ca16
prepara_orden:		; Los nueve registros comunes, por R#17
	call espera_orden		;ca17   ; Espera a que acabe la orden del VDP
	ld a,024h		;ca1a
	out (099h),a		;ca1c
	ld a,091h		;ca1e
	out (099h),a		;ca20   ; R#17 = 36
	ld a,(0c8a2h)		;ca22   ; X
	out (09bh),a		;ca25   ; R#36, DX, baja
	xor a			;ca27
	out (09bh),a		;ca28   ; R#37, DX, alta
	ld a,(0c8a3h)		;ca2a   ; Y
	out (09bh),a		;ca2d   ; R#38, DY, baja
	ld a,(0c8a4h)		;ca2f   ; pagina de la VRAM
	out (09bh),a		;ca32   ; R#39, DY: la pagina
	ld a,(0c8a5h)		;ca34   ; ancho
	out (09bh),a		;ca37   ; R#40, NX, baja
	xor a			;ca39
	out (09bh),a		;ca3a   ; R#41, NX, alta
	ld a,(0c8a6h)		;ca3c   ; alto
	out (09bh),a		;ca3f   ; R#42, NY, baja
	xor a			;ca41
	out (09bh),a		;ca42   ; R#43, NY, alta
	ld a,(0c8a7h)		;ca44   ; color
	out (09bh),a		;ca47   ; R#44, el color
	ld a,(0c8a8h)		;ca49   ; direccion
	out (09bh),a		;ca4c   ; R#45, hacia donde
	ret			;ca4e
escribe:		; El texto de C87B, acabado en 0
	ld hl,(0c87bh)		;ca4f   ; primer puntero
L_CA52:
	ld a,(hl)			;ca52
	cp 000h		;ca53
	jr z,L_CA5D		;ca55
	call escribe_letra		;ca57   ; La letra A en
	inc hl			;ca5a
	jr L_CA52		;ca5b
L_CA5D:
	ret			;ca5d
escribe_calado:		; El texto de C87B, sin tapar el fondo
	ld hl,(0c87bh)		;ca5e   ; primer puntero
L_CA61:
	ld a,(hl)			;ca61
	cp 000h		;ca62
	jr z,L_CA6C		;ca64
	call escribe_letra_calada		;ca66   ; Lo mismo, con el color 0 transparente
	inc hl			;ca69
	jr L_CA61		;ca6a
L_CA6C:
	ret			;ca6c
situa:		; Columna D y fila E, en letras de 8 x 8
	push hl			;ca6d
	ld a,d			;ca6e
	sla a		;ca6f   ; por ocho
	sla a		;ca71
	sla a		;ca73
	ld (0c8a2h),a		;ca75   ; X
	ld a,e			;ca78
	sla a		;ca79   ; por ocho
	sla a		;ca7b
	sla a		;ca7d
	ld (0c8a3h),a		;ca7f   ; Y
	pop hl			;ca82
	ret			;ca83
escribe_3_cifras:		; DE en tres cifras, con espacios delante
	call a_cifras		;ca84   ; DE en cinco cifras, a CAB8-CABC
	ld a,(0cabah)		;ca87   ; las centenas
	or a			;ca8a
	jr nz,L_CA91		;ca8b
	ld a,020h		;ca8d
	jr L_CA93		;ca8f
L_CA91:
	add a,030h		;ca91
L_CA93:
	call escribe_letra		;ca93   ; La letra A en
	ld a,(0cabah)		;ca96   ; cifra 3 de 5
	or a			;ca99
	jr nz,L_CAA6		;ca9a
	ld a,(0cabbh)		;ca9c   ; cifra 4 de 5
	or a			;ca9f
	jr nz,L_CAA6		;caa0   ; si las centenas y las decenas son 0, otro espacio
	ld a,020h		;caa2
	jr L_CAAB		;caa4
L_CAA6:
	ld a,(0cabbh)		;caa6   ; cifra 4 de 5
	add a,030h		;caa9
L_CAAB:
	call escribe_letra		;caab   ; La letra A en
	ld a,(0cabch)		;caae   ; cifra 5 de 5
	add a,030h		;cab1
	call escribe_letra		;cab3   ; La letra A en
	ret			;cab6

; ----------------------------------------------------------------------
; DATOS cifras: Las cifras que se van a escribir, y un 0 que cierra
;   0xcab7..0xcabf  (8 bytes)
DATA_cifras:
	defb 000h,000h,000h,000h,000h,000h,030h,000h	; cab7  ......0.

; ======================================================================
; CODIGO 0xcabf..0xd0fa  (1595 bytes)
; ======================================================================


escribe_5_cifras:		; DE en cinco cifras, con espacios delante
	call a_cifras		;cabf   ; DE en cinco cifras, a CAB8-CABC
	ld a,(0cab8h)		;cac2   ; cifra 1 de 5
	or a			;cac5
	jr nz,L_CACC		;cac6
	ld a,020h		;cac8
	jr L_CACE		;caca
L_CACC:
	add a,030h		;cacc
L_CACE:
	call escribe_letra		;cace   ; La letra A en
	ld a,(0cab8h)		;cad1   ; cifra 1 de 5
	or a			;cad4
	jr nz,L_CAE1		;cad5
	ld a,(0cab9h)		;cad7   ; cifra 2 de 5
	or a			;cada
	jr nz,L_CAE1		;cadb
	ld a,020h		;cadd
	jr L_CAE6		;cadf
L_CAE1:
	ld a,(0cab9h)		;cae1   ; cifra 2 de 5
	add a,030h		;cae4
L_CAE6:
	call escribe_letra		;cae6   ; La letra A en
	ld a,(0cab8h)		;cae9   ; cifra 1 de 5
	or a			;caec
	jr nz,L_CAFF		;caed
	ld a,(0cab9h)		;caef   ; cifra 2 de 5
	or a			;caf2
	jr nz,L_CAFF		;caf3
	ld a,(0cabah)		;caf5   ; cifra 3 de 5
	or a			;caf8
	jr nz,$-104		;caf9
	ld a,020h		;cafb
	jr L_CB04		;cafd
L_CAFF:
	ld a,(0cabah)		;caff   ; cifra 3 de 5
	add a,030h		;cb02
L_CB04:
	call escribe_letra		;cb04   ; La letra A en
	ld a,(0cab8h)		;cb07   ; cifra 1 de 5
	or a			;cb0a
	jr nz,L_CB23		;cb0b
	ld a,(0cab9h)		;cb0d   ; cifra 2 de 5
	or a			;cb10
	jr nz,L_CB23		;cb11
	ld a,(0cabah)		;cb13   ; cifra 3 de 5
	or a			;cb16
	jr nz,L_CB23		;cb17
	ld a,(0cabbh)		;cb19   ; cifra 4 de 5
	or a			;cb1c
	jr nz,L_CB23		;cb1d
	ld a,020h		;cb1f
	jr L_CB28		;cb21
L_CB23:
	ld a,(0cabbh)		;cb23   ; cifra 4 de 5
	add a,030h		;cb26
L_CB28:
	call escribe_letra		;cb28   ; La letra A en
	ld a,(0cab8h)		;cb2b   ; cifra 1 de 5
	or a			;cb2e
	jr nz,L_CB4D		;cb2f
	ld a,(0cab9h)		;cb31   ; cifra 2 de 5
	or a			;cb34
	jr nz,L_CB4D		;cb35
	ld a,(0cabah)		;cb37   ; cifra 3 de 5
	or a			;cb3a
	jr nz,L_CB4D		;cb3b
	ld a,(0cabbh)		;cb3d   ; cifra 4 de 5
	or a			;cb40
	jr nz,L_CB4D		;cb41
	ld a,(0cabch)		;cb43   ; cifra 5 de 5
	or a			;cb46
	jr nz,L_CB4D		;cb47
	ld a,020h		;cb49
	jr L_CB52		;cb4b
L_CB4D:
	ld a,(0cabch)		;cb4d   ; cifra 5 de 5
	add a,030h		;cb50
L_CB52:
	call escribe_letra		;cb52   ; La letra A en
	ret			;cb55
nada_2:		; Un `ret`
	ret			;cb56
resto_lee_tecla:		; Restos: leia una tecla en KB; no lo llama nadie
	call pon_basic		;cb57   ; Las ranuras del BASIC
	push de			;cb5a
	call 0009fh		;cb5b   ; BIOS CHGET - One character input (waiting) | BIOS CHGET: la lee
	jr z,L_CB66		;cb5e
	ld (0c111h),a		;cb60   ; KB: la tecla
	call 00156h		;cb63   ; BIOS KILBUF - Clears keyboard buffer | BIOS KILBUF
L_CB66:
	pop de			;cb66
	jp pon_ram		;cb67   ; Paginas 0 y 1 a la RAM
a_cifras:		; DE en cinco cifras, a CAB8-CABC
	push hl			;cb6a
	push de			;cb6b
	pop hl			;cb6c
	ld a,000h		;cb6d
	ld (0cabch),a		;cb6f   ; cifra 5 de 5
	ld (0cabbh),a		;cb72   ; cifra 4 de 5
	ld (0cabah),a		;cb75   ; cifra 3 de 5
	ld (0cab9h),a		;cb78   ; cifra 2 de 5
	ld (0cab8h),a		;cb7b   ; cifra 1 de 5
	ld de,02710h		;cb7e
L_CB81:
	or a			;cb81   ; las decenas de millar
	sbc hl,de		;cb82   ; HL = HL - DE
	jr c,L_CB8F		;cb84
	ld a,(0cab8h)		;cb86   ; cifra 1 de 5
	inc a			;cb89
	ld (0cab8h),a		;cb8a   ; cifra 1 de 5
	jr L_CB81		;cb8d
L_CB8F:
	add hl,de			;cb8f
	ld de,003e8h		;cb90
L_CB93:
	or a			;cb93   ; los millares
	sbc hl,de		;cb94   ; HL = HL - DE
	jr c,L_CBA1		;cb96
	ld a,(0cab9h)		;cb98   ; cifra 2 de 5
	inc a			;cb9b
	ld (0cab9h),a		;cb9c   ; cifra 2 de 5
	jr L_CB93		;cb9f
L_CBA1:
	add hl,de			;cba1
	ld de,00064h		;cba2
L_CBA5:
	or a			;cba5   ; las centenas
	sbc hl,de		;cba6   ; HL = HL - DE
	jr c,L_CBB3		;cba8
	ld a,(0cabah)		;cbaa   ; cifra 3 de 5
	inc a			;cbad
	ld (0cabah),a		;cbae   ; cifra 3 de 5
	jr L_CBA5		;cbb1
L_CBB3:
	add hl,de			;cbb3
	ld a,l			;cbb4
L_CBB5:
	sub 00ah		;cbb5   ; las decenas
	jr c,L_CBC4		;cbb7
	push af			;cbb9
	ld a,(0cabbh)		;cbba   ; cifra 4 de 5
	inc a			;cbbd
	ld (0cabbh),a		;cbbe   ; cifra 4 de 5
	pop af			;cbc1
	jr L_CBB5		;cbc2
L_CBC4:
	add a,00ah		;cbc4   ; y las unidades
	ld (0cabch),a		;cbc6   ; cifra 5 de 5
	pop hl			;cbc9
	ret			;cbca
escribe_d:		; La letra D
	ld a,d			;cbcb
	call escribe_letra		;cbcc   ; La letra A en
	ret			;cbcf
p_pitido:		; B0 ondas en el altavoz del teclado: B1 y B2, lo que duran la mitad de arriba y la de abajo
	call pon_ram		;cbd0   ; Paginas 0 y 1 a la RAM
	call 03e4eh		;cbd3   ; B0 ondas en el altavoz del teclado
	jr L_CC40		;cbd6
usr_nada_1:		; Un `ret`; detras queda la llamada a 0x1E00 que ha dejado de usarse
	ret			;cbd8
resto_1E00:		; Restos: llamaba a 0x1E00, donde ahora esta el mapa
	call pon_ram		;cbd9   ; Paginas 0 y 1 a la RAM
	call 01e00h		;cbdc
	jr L_CC40		;cbdf
usr_nada_2:		; Un `ret`; detras queda la llamada a 0x1E03
	ret			;cbe1
resto_1E03:		; Restos: llamaba a 0x1E03, donde ahora esta el mapa
	call pon_ram		;cbe2   ; Paginas 0 y 1 a la RAM
	call 01e03h		;cbe5
	jr L_CC40		;cbe8
p_teclas_generales:		; Las teclas que valen siempre, el fin del plazo y el paso al tren siguiente
	call pon_ram		;cbea   ; Paginas 0 y 1 a la RAM
	call 03e5dh		;cbed   ; Las teclas que valen siempre, el fin del plazo y el paso al tren siguiente
	jr L_CC40		;cbf0
p_avanza_reloj:		; Media hora mas; a medianoche cierra las cuentas del dia
	call pon_ram		;cbf2   ; Paginas 0 y 1 a la RAM
	call 03e60h		;cbf5   ; Media hora mas
	jr L_CC40		;cbf8
p_color_de_ahora:		; Pone el color del suelo que toca a la hora que es
	call pon_ram		;cbfa   ; Paginas 0 y 1 a la RAM
	call 03e66h		;cbfd   ; Pone el color del suelo que toca a la hora que es
	jr L_CC40		;cc00
p_mueve_tren:		; Un paso de un tren: la salida, la via, los puntos y la estacion
	call pon_ram		;cc02   ; Paginas 0 y 1 a la RAM
	call 03e69h		;cc05   ; Un paso de un tren
	jr L_CC40		;cc08
p_pinta_si_se_ve:		; Pinta A0 en la casilla (A1, A2) del mapa si cae en la ventana
	call pon_ram		;cc0a   ; Paginas 0 y 1 a la RAM
	call 03e72h		;cc0d   ; Pinta A0 en la casilla
	jr L_CC40		;cc10
p_carga_material:		; Coge un monton de 25 railes de la estacion
	call pon_ram		;cc12   ; Paginas 0 y 1 a la RAM
	call 03e75h		;cc15   ; Coge un monton de 25 railes de la estacion
	jr L_CC40		;cc18
p_descarga_material:		; Deja 25 railes en la estacion
	call pon_ram		;cc1a   ; Paginas 0 y 1 a la RAM
	call 03e78h		;cc1d   ; Deja 25 railes en la estacion
	jr L_CC40		;cc20
p_pinta_panel:		; El panel que toque: ajustes de noche, o el de siempre
	call pon_ram		;cc22   ; Paginas 0 y 1 a la RAM
	call 03e7eh		;cc25   ; El panel que toque
	jr L_CC40		;cc28
p_intercambia:		; Cambia entre si C87D bytes de C87B y de C87F: las variables A0, A1 y A2
	call pon_ram		;cc2a   ; Paginas 0 y 1 a la RAM
	call intercambia		;cc2d   ; Cambia entre si C87D bytes de C87B y de C87F
	jr L_CC40		;cc30
p_cierra_informe:		; Quita el informe y repinta el mapa
	call pon_ram		;cc32   ; Paginas 0 y 1 a la RAM
	call 03eabh		;cc35   ; Quita el informe y repinta el mapa
	jr L_CC40		;cc38
p_abre_informe:		; Pone en el informe los trenes y sus cargas
	call pon_ram		;cc3a   ; Paginas 0 y 1 a la RAM
	call 03eaeh		;cc3d   ; Pone en el informe los trenes y sus cargas
L_CC40:
	jp pon_basic		;cc40   ; Las ranuras del BASIC
p_refresca_informe:		; Repinta el tren que toca
	call pon_ram		;cc43   ; Paginas 0 y 1 a la RAM
	call 03eb1h		;cc46   ; Repinta el tren que toca
	jr L_CC40		;cc49
p_informe_dinero:		; Los gastos y los ingresos de hoy
	call pon_ram		;cc4b   ; Paginas 0 y 1 a la RAM
	call 03eb4h		;cc4e   ; Los gastos y los ingresos de hoy
	jr L_CC40		;cc51
p_marcha_de_noche:		; De noche el tren A sigue por la via en la direccion RJ
	call pon_ram		;cc53   ; Paginas 0 y 1 a la RAM
	call 03e99h		;cc56   ; De noche el tren A sigue por la via en la direccion RJ
	jr L_CC40		;cc59
p_panel_con_pitido:		; Pita, borra y pinta el panel de siempre
	call pon_ram		;cc5b   ; Paginas 0 y 1 a la RAM
	call 03e84h		;cc5e   ; Pita, borra y pinta el panel de siempre
	jr L_CC40		;cc61
p_pinta_carga:		; La carga del tren A, en toneladas: 10 por rail
	call pon_ram		;cc63   ; Paginas 0 y 1 a la RAM
	call 03e87h		;cc66   ; La carga del tren A, en toneladas
	jr L_CC40		;cc69
p_mira_al_lado:		; MF = lo que hay en el mapa en la direccion MF desde el tren; 255 si cae fuera de la ventana
	call pon_ram		;cc6b   ; Paginas 0 y 1 a la RAM
	call 03e8ah		;cc6e   ; MF = lo que hay en el mapa en la direccion MF desde el tren
	jr L_CC40		;cc71
p_avanza_el_A:		; El tren A da un paso en la direccion M1; si llega a una estacion, carga o descarga
	call pon_ram		;cc73   ; Paginas 0 y 1 a la RAM
	call 03e8dh		;cc76   ; El tren A da un paso en la direccion M1
	jr L_CC40		;cc79
p_apunta_punto:		; Da de alta el punto donde esta el tren, si no lo estaba
	call pon_ram		;cc7b   ; Paginas 0 y 1 a la RAM
	call 03e90h		;cc7e   ; Da de alta el punto donde esta el tren, si no lo estaba
	jr L_CC40		;cc81
p_borra_punto:		; Da de baja el punto donde esta el tren
	call pon_ram		;cc83   ; Paginas 0 y 1 a la RAM
	call 03e93h		;cc86   ; Da de baja el punto donde esta el tren
	jr L_CC40		;cc89
p_turno_de_noche:		; Con el informe abierto o de noche: mueve el tren A una vez de cada cuatro
	call pon_ram		;cc8b   ; Paginas 0 y 1 a la RAM
	call 03e9ch		;cc8e   ; Con el informe abierto o de noche
	jr L_CC40		;cc91
p_panel_ajustes:		; El panel de los puntos y las estaciones
	call pon_ram		;cc93   ; Paginas 0 y 1 a la RAM
	call 03ea2h		;cc96   ; El panel de los puntos y las estaciones
	jr L_CC40		;cc99
p_quita_cursor_ajustes:		; Quita el cursor de los ajustes
	call pon_ram		;cc9b   ; Paginas 0 y 1 a la RAM
	call 03ea5h		;cc9e   ; Quita el cursor de los ajustes
	jr L_CC40		;cca1
p_turno_de_ajustes:		; Una tecla del modo de ajustes
	call pon_ram		;cca3   ; Paginas 0 y 1 a la RAM
	call 03ea8h		;cca6   ; Una tecla del modo de ajustes
	jr L_CC40		;cca9
p_guarda_variables:		; Copia 40 variables del BASIC, de BM a T1 del informe, a la ficha 0x7A80
	call pon_ram		;ccab   ; Paginas 0 y 1 a la RAM
	call 03e12h		;ccae   ; Copia 40 variables del BASIC, de BM a T1 del informe, a la ficha 0x7A80
	jr L_CC40		;ccb1
p_recupera_variables:		; Al reves: de 0x7A80 a las variables del BASIC
	call pon_ram		;ccb3   ; Paginas 0 y 1 a la RAM
	call 03e15h		;ccb6   ; Al reves
	jr L_CC40		;ccb9
p_sigue_la_via:		; Por la via A0 viniendo en la direccion A8: A8 = la salida; en un punto, A9 = la otra
	call pon_ram		;ccbb   ; Paginas 0 y 1 a la RAM
	call 07ae0h		;ccbe   ; Por la via A0 viniendo en la direccion A8
	jr L_CD21		;ccc1
p_via_con_ramal:		; A0 = la via que resulta de salir de la via A0 en la direccion A8; 0 si no puede ser
	call pon_ram		;ccc3   ; Paginas 0 y 1 a la RAM
	call 07ae3h		;ccc6   ; A0 = la via que resulta de salir de la via A0 en la direccion A8
	jr L_CD21		;ccc9
p_via_entre:		; A0 = la via que entra en la direccion A9 y sale en la A8; 99 si no puede ser
	call pon_ram		;cccb   ; Paginas 0 y 1 a la RAM
	call 07ae9h		;ccce   ; A0 = la via que entra en la direccion A9 y sale en la A8
	jr L_CD21		;ccd1
resto_800F:		; Restos: llamaba a 0x800F
	call pon_ram		;ccd3   ; Paginas 0 y 1 a la RAM
	call 0800fh		;ccd6
	jr L_CD21		;ccd9
p_danos:		; Lo que cuesta lo que habia en la casilla del accidente, y lo que queda
	call pon_ram		;ccdb   ; Paginas 0 y 1 a la RAM
	call 03efch		;ccde   ; Lo que cuesta lo que habia en la casilla del accidente, y lo que queda
	jr L_CD21		;cce1
p_pinta_mapa:		; Pinta las 25 filas de la ventana y los trenes que se vean
	call pon_ram		;cce3   ; Paginas 0 y 1 a la RAM
	call 03e51h		;cce6   ; Pinta las 25 filas de la ventana y los trenes que se vean
	jr L_CD21		;cce9
p_mueve_ventana:		; Sube o baja la ventana ocho filas
	call pon_ram		;cceb   ; Paginas 0 y 1 a la RAM
	call 03e54h		;ccee   ; Sube o baja la ventana ocho filas
	jr L_CD21		;ccf1
p_pinta_tren:		; Borra la casilla que deja el tren y pinta sus dos coches
	call pon_ram		;ccf3   ; Paginas 0 y 1 a la RAM
	call 03e57h		;ccf6   ; Borra la casilla que deja el tren y pinta sus dos coches
	jr L_CD21		;ccf9
p_trenes_en:		; MF = cuantos trenes tocan la casilla (A1, A2), y los repinta
	call pon_ram		;ccfb   ; Paginas 0 y 1 a la RAM
	call 03e5ah		;ccfe   ; MF = cuantos trenes tocan la casilla
	jr L_CD21		;cd01
p_busca_solar:		; En espiral, la primera casilla vacia o con un campo; MF = 1 si no hay
	call pon_ram		;cd03   ; Paginas 0 y 1 a la RAM
	call 03effh		;cd06   ; En espiral, la primera casilla vacia o con un campo
	jr L_CD21		;cd09
p_copia_vecinas:		; Las 25 casillas de alrededor, a la matriz S del BASIC
	call pon_ram		;cd0b   ; Paginas 0 y 1 a la RAM
	call 03f02h		;cd0e   ; Las 25 casillas de alrededor, a la matriz S del BASIC
	jr L_CD21		;cd11
p_escribe_mapa:		; Mapa(A1, A2) = A0
	call pon_ram		;cd13   ; Paginas 0 y 1 a la RAM
	call 03f05h		;cd16   ; Mapa
	jr L_CD21		;cd19
p_lee_mapa:		; A0 = mapa(A1, A2)
	call pon_ram		;cd1b   ; Paginas 0 y 1 a la RAM
	call 03f08h		;cd1e   ; A0 = mapa
L_CD21:
	jp pon_basic		;cd21   ; Las ranuras del BASIC
p_escribe_punto:		; Alta, cambio o baja de una ficha de punto
	call pon_ram		;cd24   ; Paginas 0 y 1 a la RAM
	call 03f0bh		;cd27   ; Alta, cambio o baja de una ficha de punto
	jr L_CD21		;cd2a
p_lee_punto:		; PD = la posicion del punto para el tren PT; 0xFFFF si no hay punto
	call pon_ram		;cd2c   ; Paginas 0 y 1 a la RAM
	call 03f0eh		;cd2f   ; PD = la posicion del punto para el tren PT
	jr L_CD21		;cd32
p_escribe_estacion:		; Alta (SF 0), cambio (SF 1) o baja (SF 255) de una ficha de estacion
	call pon_ram		;cd34   ; Paginas 0 y 1 a la RAM
	call 03f11h		;cd37   ; Alta
	jr L_CD21		;cd3a
p_lee_estacion:		; SI, SH y SS de la estacion que hay ahi; SF = 1 si no hay
	call pon_ram		;cd3c   ; Paginas 0 y 1 a la RAM
	call 03f14h		;cd3f   ; SI, SH y SS de la estacion que hay ahi
	jr L_CD21		;cd42
p_guarda_tren:		; Las 16 variables del tren, a su ficha
	call pon_ram		;cd44   ; Paginas 0 y 1 a la RAM
	call 03f17h		;cd47   ; Las 16 variables del tren, a su ficha
	jr L_CD21		;cd4a
p_carga_tren:		; Las 16 variables del tren, desde su ficha
	call pon_ram		;cd4c   ; Paginas 0 y 1 a la RAM
	call 03f1ah		;cd4f   ; Las 16 variables del tren, desde su ficha
	jr L_CD21		;cd52
p_busca_choque:		; TZ = 1 + el tren con el que choca, o 0
	call pon_ram		;cd54   ; Paginas 0 y 1 a la RAM
	call 03f1dh		;cd57   ; TZ = 1 + el tren con el que choca, o 0
	jr L_CD21		;cd5a
p_cuenta_fichas:		; NP y NS: puntos y estaciones que hay
	call pon_ram		;cd5c   ; Paginas 0 y 1 a la RAM
	call 03f23h		;cd5f   ; NP y NS
	jr L_CD21		;cd62
p_pinta_fina:		; Copia el dibujo A0 al punto (A1 x 4, A2 x 4) de la pagina C8A4
	call pon_ram		;cd64   ; Paginas 0 y 1 a la RAM
	call 03e00h		;cd67   ; Copia el dibujo A0 al punto
	jr L_CD21		;cd6a
p_pinta_celda:		; Copia el dibujo A0 a la casilla (A1, A2) de la ventana, salvo que sea uno de los diez camuflados
	call pon_ram		;cd6c   ; Paginas 0 y 1 a la RAM
	call 03e06h		;cd6f   ; Copia el dibujo A0 a la casilla
	jr L_CD21		;cd72
p_pinta_celda_calada:		; Como pinta_celda, pero el color 0 no tapa
	call pon_ram		;cd74   ; Paginas 0 y 1 a la RAM
	call 03e09h		;cd77   ; Como pinta_celda, pero el color 0 no tapa
	jr L_CD21		;cd7a
usr_nada_3:		; Un `ret`; detras queda la llamada a 0x8018
	ret			;cd7c
resto_8018:		; Restos: llamaba a 0x8018
	call pon_ram		;cd7d   ; Paginas 0 y 1 a la RAM
	call 08018h		;cd80
	jr L_CD21		;cd83
p_borra_pantalla:		; Rellena la pagina 1 entera del color 1
	call pon_ram		;cd85   ; Paginas 0 y 1 a la RAM
	call 03e1bh		;cd88   ; Rellena la pagina 1 entera del color 1
	jr L_CD21		;cd8b
p_borra_nada:		; Un `ret`: aqui borraba la pantalla el PC-8801
	call pon_ram		;cd8d   ; Paginas 0 y 1 a la RAM
	call 03e1eh		;cd90   ; Un `ret`
	jr pon_basic		;cd93
p_borra_panel:		; Borra el panel de la derecha si hace falta
	call pon_ram		;cd95   ; Paginas 0 y 1 a la RAM
	call 03e21h		;cd98   ; Borra el panel de la derecha si hace falta
	jr pon_basic		;cd9b
p_borra_lista:		; Borra solo la lista de trenes del panel
	call pon_ram		;cd9d   ; Paginas 0 y 1 a la RAM
	call 03e24h		;cda0   ; Borra solo la lista de trenes del panel
	jr pon_basic		;cda3
p_sin_color:		; Un `ret`: ponia el color en otra version
	call pon_ram		;cda5   ; Paginas 0 y 1 a la RAM
	call 03e27h		;cda8   ; Un `ret`
	jr pon_basic		;cdab
p_coge_el_A:		; Guarda el tren de turno y carga el tren A
	call pon_ram		;cdad   ; Paginas 0 y 1 a la RAM
	call 03ec3h		;cdb0   ; Guarda el tren de turno y carga el tren A
	jr pon_basic		;cdb3
p_tecla_ins_del:		; INS y DEL eligen; el espacio cambia de uno a otro. MF = 1 si la tecla es de construir
	call pon_ram		;cdb5   ; Paginas 0 y 1 a la RAM
	call 03ec6h		;cdb8   ; INS y DEL eligen
	jr pon_basic		;cdbb
p_direccion_pedida:		; RD = la cifra de la tecla; MF = lo que hay alli
	call pon_ram		;cdbd   ; Paginas 0 y 1 a la RAM
	call 03ec9h		;cdc0   ; RD = la cifra de la tecla
	jr pon_basic		;cdc3
p_levanta_via:		; Quita la via donde esta el tren y la carga
	call pon_ram		;cdc5   ; Paginas 0 y 1 a la RAM
	call 03ecch		;cdc8   ; Quita la via donde esta el tren y la carga
	jr pon_basic		;cdcb
p_alta_o_baja_punto:		; Segun el dibujo que va a quedar, da de alta o de baja el punto
	call pon_ram		;cdcd   ; Paginas 0 y 1 a la RAM
	call 03ecfh		;cdd0   ; Segun el dibujo que va a quedar, da de alta o de baja el punto
	jr pon_basic		;cdd3
p_tiende_via:		; Pone la via A0 donde esta el tren y la descuenta de la carga
	call pon_ram		;cdd5   ; Paginas 0 y 1 a la RAM
	call 03ed2h		;cdd8   ; Pone la via A0 donde esta el tren y la descuenta de la carga
	jr pon_basic		;cddb
p_empalma:		; Une la via a la que ya habia en la casilla de llegada
	call pon_ram		;cddd   ; Paginas 0 y 1 a la RAM
	call 03ed5h		;cde0   ; Une la via a la que ya habia en la casilla de llegada
	jr pon_basic		;cde3
pon_ram:		; Paginas 0 y 1 a la RAM; sin interrupciones
	push af			;cde5
	di			;cde6   ; sin interrupciones: la BIOS no esta
	ld a,(0c873h)		;cde7   ; ranuras: RAM en las paginas 0 y 1
	out (0a8h),a		;cdea
	ld a,(0c874h)		;cdec   ; y las secundarias
	ld (0ffffh),a		;cdef   ; las ranuras secundarias
	pop af			;cdf2
	ret			;cdf3
pon_basic:		; Las ranuras del BASIC; con interrupciones
	push af			;cdf4
	ld a,(0c877h)		;cdf5   ; ranuras del BASIC
	out (0a8h),a		;cdf8
	ld a,(0c878h)		;cdfa   ; y las secundarias
	ld (0ffffh),a		;cdfd   ; las ranuras secundarias
	ei			;ce00
	pop af			;ce01
usr_nada_4:		; Un `ret`
	ret			;ce02
p_gasto_tren:		; 200: comprar un tren
	call pon_ram		;ce03   ; lo gastado al comprar un tren
	call 03eeah		;ce06   ; 200
	jr pon_basic		;ce09
p_gasto_grua:		; 100: retirar un tren accidentado
	call pon_ram		;ce0b   ; Paginas 0 y 1 a la RAM
	call 03eedh		;ce0e   ; 100
	jr pon_basic		;ce11
p_gasto_estacion:		; 400: construir una estacion
	call pon_ram		;ce13   ; Paginas 0 y 1 a la RAM
	call 03ef0h		;ce16   ; 400
	jr pon_basic		;ce19
p_gasto_quitar_estacion:		; 200: quitar una estacion
	call pon_ram		;ce1b   ; Paginas 0 y 1 a la RAM
	call 03ef3h		;ce1e   ; 200
	jr pon_basic		;ce21
p_gasto_accidente:		; 1800 mas 51 por pasajero
	call pon_ram		;ce23   ; Paginas 0 y 1 a la RAM
	call 03ef6h		;ce26   ; 1800 mas 51 por pasajero
	jr pon_basic		;ce29
intercambia:		; Cambia entre si C87D bytes de C87B y de C87F: las variables A0, A1 y A2
	ld bc,(0c003h)		;ce2b   ; A0: dibujo, o dato de paso
	ld (0c87bh),bc		;ce2f   ; primer puntero
	ld bc,(0c008h)		;ce33   ; A1: columna
	ld (0c87fh),bc		;ce37   ; tercer puntero
	ld bc,(0c00dh)		;ce3b   ; A2: fila
	ld (0c87dh),bc		;ce3f   ; segundo puntero
L_CE43:
	ld hl,(0c87fh)		;ce43   ; tercer puntero
	ld e,(hl)			;ce46
	ld hl,(0c87bh)		;ce47   ; primer puntero
	ld d,(hl)			;ce4a
	ld a,e			;ce4b
	ld (hl),a			;ce4c
	inc hl			;ce4d
	ld (0c87bh),hl		;ce4e   ; primer puntero
	ld a,d			;ce51
	ld hl,(0c87fh)		;ce52   ; tercer puntero
	ld (hl),a			;ce55
	inc hl			;ce56
	ld (0c87fh),hl		;ce57   ; tercer puntero
	ld hl,(0c87dh)		;ce5a   ; segundo puntero
	dec hl			;ce5d   ; cuenta los bytes
	ld (0c87dh),hl		;ce5e   ; segundo puntero
	ld a,h			;ce61
	or l			;ce62   ; HL = 0?
	jp nz,L_CE43		;ce63
	ret			;ce66
pantalla_de_juego:		; SCREEN 5, los dibujos del banco 2 y la pagina de los recuadros
	di			;ce67
	ld a,(0c873h)		;ce68   ; ranuras: RAM en las paginas 0 y 1
	out (0a8h),a		;ce6b
	ld a,(0c874h)		;ce6d   ; y las secundarias
	ld (0ffffh),a		;ce70   ; las ranuras secundarias
	call pon_modo		;ce73   ; Los registros del VDP
	ld a,000h		;ce76
	out (099h),a		;ce78   ; desde la direccion 0x4000 de la VRAM, por el R#14
	ld a,040h		;ce7a
	out (099h),a		;ce7c
	call pon_cartucho		;ce7e   ; Pone a la vista el cartucho, con la RAM con pila en 0x8000
	ld a,002h		;ce81   ; el banco 2: los 256 dibujos y las 256 letras
	ld (07000h),a		;ce83   ; el registro del banco de 0x8000
	ld bc,04000h		;ce86
	ld hl,08000h		;ce89
L_CE8C:
	ld a,(hl)			;ce8c
	out (098h),a		;ce8d   ; a la VRAM
	inc hl			;ce8f
	dec bc			;ce90
	ld a,b			;ce91
	or c			;ce92
	jp nz,L_CE8C		;ce93
	ld a,001h		;ce96
	ld (07000h),a		;ce98   ; el registro del banco de 0x8000
	ld a,002h		;ce9b
	ld (0c8a4h),a		;ce9d   ; pagina de la VRAM
	call borra_pagina		;cea0   ; la pagina 2 es la del informe
	call pinta_informe		;cea3   ; Los cuatro recuadros del informe, en la pagina 2, y sus rotulos
	ld a,001h		;cea6
	ld (0c8a4h),a		;cea8   ; pagina de la VRAM
	ld a,(0c877h)		;ceab   ; ranuras del BASIC
	out (0a8h),a		;ceae
	ld a,(0c878h)		;ceb0   ; y las secundarias
	ld (0ffffh),a		;ceb3   ; las ranuras secundarias
	ei			;ceb6
	ret			;ceb7
pon_modo:		; Los registros del VDP
	in a,(099h)		;ceb8   ; R#0 = 6: SCREEN 5
	ld a,006h		;ceba
	out (099h),a		;cebc
	ld a,080h		;cebe
	out (099h),a		;cec0   ; R#1 = 0x60
	ld a,060h		;cec2
	out (099h),a		;cec4
	ld a,081h		;cec6
	out (099h),a		;cec8   ; R#9 = 0x80: 212 lineas
	ld a,080h		;ceca
	out (099h),a		;cecc   ; R#0 = 129
	ld a,089h		;cece
	out (099h),a		;ced0   ; R#8 = 0x0A: sin sprites
	ld a,00ah		;ced2
	out (099h),a		;ced4
	ld a,088h		;ced6
	out (099h),a		;ced8   ; R#7: el borde
	ld a,000h		;ceda
	out (099h),a		;cedc
	ld a,087h		;cede
	out (099h),a		;cee0   ; R#7 = 0
	ld a,03fh		;cee2   ; R#2 = 0x3F: a la vista la pagina 1
	out (099h),a		;cee4
	ld a,082h		;cee6
	out (099h),a		;cee8   ; R#2 = 63
	ld a,001h		;ceea   ; R#14 = 1
	out (099h),a		;ceec
	ld a,08eh		;ceee
	out (099h),a		;cef0   ; R#14 = 1
	ret			;cef2
pinta_informe:		; Los cuatro recuadros del informe, en la pagina 2, y sus rotulos
	ld a,006h		;cef3
	ld (0c8a2h),a		;cef5   ; X
	ld (0c8a3h),a		;cef8   ; Y
	ld a,002h		;cefb
	ld (0c8a4h),a		;cefd   ; pagina de la VRAM
	ld a,05fh		;cf00
	ld (0c8a5h),a		;cf02   ; ancho
	ld a,00eh		;cf05
	ld (0c8a6h),a		;cf07   ; alto
	ld a,022h		;cf0a
	ld (0c8a7h),a		;cf0c   ; color
	ld a,000h		;cf0f
	ld (0c8a8h),a		;cf11   ; direccion
	call rectangulo		;cf14   ; HMMV con lo que hay en C8A2 a C8A8
	ld a,005h		;cf17
	ld (0c8f3h),a		;cf19   ; izquierda del recuadro
	ld a,005h		;cf1c
	ld (0c8f4h),a		;cf1e   ; arriba
	ld a,064h		;cf21
	ld (0c8f5h),a		;cf23   ; derecha
	ld a,04ch		;cf26
	ld (0c8f6h),a		;cf28   ; abajo
	call borde		;cf2b   ; Las cuatro rayas blancas de un recuadro
	ld a,08eh		;cf2e
	ld (0c8a2h),a		;cf30   ; X
	ld a,006h		;cf33
	ld (0c8a3h),a		;cf35   ; Y
	ld a,002h		;cf38
	ld (0c8a4h),a		;cf3a   ; pagina de la VRAM
	ld a,056h		;cf3d
	ld (0c8a5h),a		;cf3f   ; ancho
	ld a,00eh		;cf42
	ld (0c8a6h),a		;cf44   ; alto
	ld a,055h		;cf47
	ld (0c8a7h),a		;cf49   ; color
	ld a,000h		;cf4c
	ld (0c8a8h),a		;cf4e   ; direccion
	call rectangulo		;cf51   ; HMMV con lo que hay en C8A2 a C8A8
	ld a,08dh		;cf54
	ld (0c8f3h),a		;cf56   ; izquierda del recuadro
	ld a,005h		;cf59
	ld (0c8f4h),a		;cf5b   ; arriba
	ld a,0e4h		;cf5e
	ld (0c8f5h),a		;cf60   ; derecha
	ld a,051h		;cf63
	ld (0c8f6h),a		;cf65   ; abajo
	call borde		;cf68   ; Las cuatro rayas blancas de un recuadro
	ld a,005h		;cf6b
	ld (0c8a2h),a		;cf6d   ; X
	ld a,054h		;cf70
	ld (0c8a3h),a		;cf72   ; Y
	ld a,002h		;cf75
	ld (0c8a4h),a		;cf77   ; pagina de la VRAM
	ld a,080h		;cf7a
	ld (0c8a5h),a		;cf7c   ; ancho
	ld a,010h		;cf7f
	ld (0c8a6h),a		;cf81   ; alto
	ld a,088h		;cf84
	ld (0c8a7h),a		;cf86   ; color
	ld a,000h		;cf89
	ld (0c8a8h),a		;cf8b   ; direccion
	call rectangulo		;cf8e   ; HMMV con lo que hay en C8A2 a C8A8
	ld a,005h		;cf91
	ld (0c8f3h),a		;cf93   ; izquierda del recuadro
	ld a,054h		;cf96
	ld (0c8f4h),a		;cf98   ; arriba
	ld a,084h		;cf9b
	ld (0c8f5h),a		;cf9d   ; derecha
	ld a,0bch		;cfa0
	ld (0c8f6h),a		;cfa2   ; abajo
	call borde		;cfa5   ; Las cuatro rayas blancas de un recuadro
	ld a,08ch		;cfa8
	ld (0c8a2h),a		;cfaa   ; X
	ld a,054h		;cfad
	ld (0c8a3h),a		;cfaf   ; Y
	ld a,002h		;cfb2
	ld (0c8a4h),a		;cfb4   ; pagina de la VRAM
	ld a,050h		;cfb7
	ld (0c8a5h),a		;cfb9   ; ancho
	ld a,010h		;cfbc
	ld (0c8a6h),a		;cfbe   ; alto
	ld a,0ddh		;cfc1
	ld (0c8a7h),a		;cfc3   ; color
	ld a,000h		;cfc6
	ld (0c8a8h),a		;cfc8   ; direccion
	call rectangulo		;cfcb   ; HMMV con lo que hay en C8A2 a C8A8
	ld a,08ch		;cfce
	ld (0c8f3h),a		;cfd0   ; izquierda del recuadro
	ld a,054h		;cfd3
	ld (0c8f4h),a		;cfd5   ; arriba
	ld a,0dch		;cfd8
	ld (0c8f5h),a		;cfda   ; derecha
	ld a,09ch		;cfdd
	ld (0c8f6h),a		;cfdf   ; abajo
	call borde		;cfe2   ; Las cuatro rayas blancas de un recuadro
	ld a,074h		;cfe5
	ld (0c8f4h),a		;cfe7   ; arriba
	call borde		;cfea   ; Las cuatro rayas blancas de un recuadro
	ld a,0b4h		;cfed
	ld (0c8f5h),a		;cfef   ; derecha
	call borde		;cff2   ; Las cuatro rayas blancas de un recuadro
	ld de,00101h		;cff5
	call situa		;cff8   ; Columna D y fila E, en letras de 8 x 8
	ld hl,0d0fah		;cffb
	ld (0c87bh),hl		;cffe   ; primer puntero
	call escribe_calado		;d001   ; El texto de C87B, sin tapar el fondo
	ld de,01201h		;d004
	call situa		;d007   ; Columna D y fila E, en letras de 8 x 8
	ld hl,0d105h		;d00a
	ld (0c87bh),hl		;d00d   ; primer puntero
	call escribe_calado		;d010   ; El texto de C87B, sin tapar el fondo
	ld de,0010bh		;d013
	call situa		;d016   ; Columna D y fila E, en letras de 8 x 8
	ld hl,0d110h		;d019
	ld (0c87bh),hl		;d01c   ; primer puntero
	call escribe_calado		;d01f   ; El texto de C87B, sin tapar el fondo
	ld de,0120bh		;d022
	call situa		;d025   ; Columna D y fila E, en letras de 8 x 8
	ld hl,0d114h		;d028
	ld (0c87bh),hl		;d02b   ; primer puntero
	call escribe_calado		;d02e   ; El texto de C87B, sin tapar el fondo
	ld a,002h		;d031
	ld (0c8a4h),a		;d033   ; pagina de la VRAM
	ld de,00103h		;d036
	call situa		;d039   ; Columna D y fila E, en letras de 8 x 8
	ld hl,0d11eh		;d03c
	ld (0c87bh),hl		;d03f   ; primer puntero
	call escribe		;d042   ; El texto de C87B, acabado en 0
	ld de,00105h		;d045
	call situa		;d048   ; Columna D y fila E, en letras de 8 x 8
	ld hl,0d126h		;d04b
	ld (0c87bh),hl		;d04e   ; primer puntero
	call escribe		;d051   ; El texto de C87B, acabado en 0
	ld de,00106h		;d054
	call situa		;d057   ; Columna D y fila E, en letras de 8 x 8
	ld hl,0d12eh		;d05a
	ld (0c87bh),hl		;d05d   ; primer puntero
	call escribe		;d060   ; El texto de C87B, acabado en 0
	ld de,00108h		;d063
	call situa		;d066   ; Columna D y fila E, en letras de 8 x 8
	ld hl,0d136h		;d069
	ld (0c87bh),hl		;d06c   ; primer puntero
	call escribe		;d06f   ; El texto de C87B, acabado en 0
	ld de,0010dh		;d072
	call situa		;d075   ; Columna D y fila E, en letras de 8 x 8
	ld hl,0d13eh		;d078
	ld (0c87bh),hl		;d07b   ; primer puntero
	call escribe		;d07e   ; El texto de C87B, acabado en 0
	ld de,0010eh		;d081
	call situa		;d084   ; Columna D y fila E, en letras de 8 x 8
	ld hl,0d142h		;d087
	ld (0c87bh),hl		;d08a   ; primer puntero
	call escribe		;d08d   ; El texto de C87B, acabado en 0
	ld de,00110h		;d090
	call situa		;d093   ; Columna D y fila E, en letras de 8 x 8
	ld hl,0d148h		;d096
	ld (0c87bh),hl		;d099   ; primer puntero
	call escribe		;d09c   ; El texto de C87B, acabado en 0
	ld de,00511h		;d09f
	call situa		;d0a2   ; Columna D y fila E, en letras de 8 x 8
	ld hl,0d151h		;d0a5
	ld (0c87bh),hl		;d0a8   ; primer puntero
	call escribe		;d0ab   ; El texto de C87B, acabado en 0
	ld de,00512h		;d0ae
	call situa		;d0b1   ; Columna D y fila E, en letras de 8 x 8
	ld hl,0d156h		;d0b4
	ld (0c87bh),hl		;d0b7   ; primer puntero
	call escribe		;d0ba   ; El texto de C87B, acabado en 0
	ld de,00114h		;d0bd
	call situa		;d0c0   ; Columna D y fila E, en letras de 8 x 8
	ld hl,0d15bh		;d0c3
	ld (0c87bh),hl		;d0c6   ; primer puntero
	call escribe		;d0c9   ; El texto de C87B, acabado en 0
	ld de,00515h		;d0cc
	call situa		;d0cf   ; Columna D y fila E, en letras de 8 x 8
	ld hl,0d164h		;d0d2
	ld (0c87bh),hl		;d0d5   ; primer puntero
	call escribe		;d0d8   ; El texto de C87B, acabado en 0
	ld de,00516h		;d0db
	call situa		;d0de   ; Columna D y fila E, en letras de 8 x 8
	ld hl,0d169h		;d0e1
	ld (0c87bh),hl		;d0e4   ; primer puntero
	call escribe		;d0e7   ; El texto de C87B, acabado en 0
	ld de,01215h		;d0ea
	call situa		;d0ed   ; Columna D y fila E, en letras de 8 x 8
	ld hl,0d16eh		;d0f0
	ld (0c87bh),hl		;d0f3   ; primer puntero
	call escribe		;d0f6   ; El texto de C87B, acabado en 0
	ret			;d0f9

; ----------------------------------------------------------------------
; DATOS texto_informe_grande: Los rotulos del informe
;   0xd0fa..0xd175  (123 bytes)
DATA_texto_informe_grande:
	defb 0b6h,0b2h,0bch,0ach,020h,0c9h,020h,0b7h,0ceh,0deh,000h,0bch,0ach,0d8h,0aeh,0b3h	; d0fa  .... . .........
	defb 020h,0c3h,0deh,0b0h,0c0h,000h,0bch,0b7h,0ddh,000h,0bch,0ach,0d8h,0aeh,0b3h,0a6h	; d10a   ...............
	defb 020h,0b6h,0b3h,000h,0dah,0b0h,0d9h,020h,0a5h,0a5h,0a5h,000h,0ceh,0dfh,0b2h,0ddh	; d11a   ...... ........
	defb 0c4h,020h,0a5h,000h,0b4h,0b7h,020h,0a5h,0a5h,0a5h,0a5h,000h,0bah,0b0h,0c3h,0b2h	; d12a  . .... .........
	defb 020h,0a5h,0a5h,000h,0bch,0b7h,0ddh,000h,0bfh,0b3h,0b6h,0deh,0b8h,000h,0b9h,0b2h	; d13a   ...............
	defb 0cbh,020h,020h,0b7h,0aeh,0b3h,000h,031h,007h,0cfh,0b4h,000h,032h,007h,0cfh,0b4h	; d14a  .  ....1....2...
	defb 000h,0b3h,0d8h,0b1h,0b9h,0deh,0b7h,0aeh,0b3h,000h,031h,007h,0cfh,0b4h,000h,032h	; d15a  ..........1....2
	defb 007h,0cfh,0b4h,000h,052h,045h,050h,04fh,052h,054h,000h	; d16a  ....REPORT.

; ======================================================================
; CODIGO 0xd175..0xd2f7  (386 bytes)
; ======================================================================


borra_pagina:		; Rellena de negro la pagina C8A4
	ld a,000h		;d175
	ld (0c8a2h),a		;d177   ; X
	ld (0c8a3h),a		;d17a   ; Y
	ld a,000h		;d17d
	ld (0c8a5h),a		;d17f   ; ancho
	ld a,0d3h		;d182
	ld (0c8a6h),a		;d184   ; alto
	ld a,011h		;d187
	ld (0c8a7h),a		;d189   ; color
	ld a,000h		;d18c
	ld (0c8a8h),a		;d18e   ; direccion
	call rectangulo		;d191   ; HMMV con lo que hay en C8A2 a C8A8
	ret			;d194
paleta_y_borra:		; Borra la pagina y pone la paleta del banco 5
	di			;d195
	call borra_pagina		;d196   ; Rellena de negro la pagina C8A4
	call pon_cartucho		;d199   ; Pone a la vista el cartucho, con la RAM con pila en 0x8000
	ld a,005h		;d19c   ; el banco 5
	ld (07000h),a		;d19e   ; el registro del banco de 0x8000
	call 08000h		;d1a1
	call pon_cartucho		;d1a4   ; Pone a la vista el cartucho, con la RAM con pila en 0x8000
	ld a,001h		;d1a7
	ld (07000h),a		;d1a9   ; el registro del banco de 0x8000
	jp pon_basic		;d1ac   ; Las ranuras del BASIC
ret_suelto:		; Un `ret`
	ret			;d1af
lee_teclado:		; La tecla pulsada, a KB, con las letras traducidas a cifras y ordenes
	push de			;d1b0
	call 0009ch		;d1b1   ; BIOS CHSNS - Tests the status of the keyboard buffer | BIOS CHSNS: hay una tecla?
	jr z,L_D1BB		;d1b4
	call 0009fh		;d1b6   ; BIOS CHGET - One character input (waiting) | BIOS CHGET: la lee
	jr L_D1BD		;d1b9
L_D1BB:
	ld a,000h		;d1bb
L_D1BD:
	cp 04ah		;d1bd   ; J, 1: abajo a la izquierda
	jr z,L_D1C5		;d1bf
	cp 06ah		;d1c1
	jr nz,L_D1CA		;d1c3
L_D1C5:
	ld a,031h		;d1c5
	jp L_D27E		;d1c7
L_D1CA:
	cp 04bh		;d1ca   ; K, 2: abajo
	jr z,L_D1D2		;d1cc
	cp 06bh		;d1ce
	jr nz,L_D1D7		;d1d0
L_D1D2:
	ld a,032h		;d1d2
	jp L_D27E		;d1d4
L_D1D7:
	cp 04ch		;d1d7   ; L, 3: abajo a la derecha
	jr z,L_D1DF		;d1d9
	cp 06ch		;d1db
	jr nz,L_D1E4		;d1dd
L_D1DF:
	ld a,033h		;d1df
	jp L_D27E		;d1e1
L_D1E4:
	cp 055h		;d1e4   ; U, 4: a la izquierda
	jr z,L_D1EC		;d1e6
	cp 075h		;d1e8
	jr nz,L_D1F1		;d1ea
L_D1EC:
	ld a,034h		;d1ec
	jp L_D27E		;d1ee
L_D1F1:
	cp 049h		;d1f1   ; I, 5: parado
	jr z,L_D1F9		;d1f3
	cp 069h		;d1f5
	jr nz,L_D1FE		;d1f7
L_D1F9:
	ld a,035h		;d1f9
	jp L_D27E		;d1fb
L_D1FE:
	cp 04fh		;d1fe   ; O, 6: a la derecha
	jr z,L_D206		;d200
	cp 06fh		;d202
	jr nz,L_D20A		;d204
L_D206:
	ld a,036h		;d206
	jr L_D27E		;d208
L_D20A:
	cp 04eh		;d20a   ; N y los dos puntos, 0x2A
	jr z,L_D212		;d20c
	cp 03ah		;d20e
	jr nz,L_D216		;d210
L_D212:
	ld a,02ah		;d212
	jr L_D27E		;d214
L_D216:
	cp 02ch		;d216   ; coma y punto y coma, 0x2B: construir una estacion
	jr z,L_D21E		;d218
	cp 03bh		;d21a
	jr nz,L_D222		;d21c
L_D21E:
	ld a,02bh		;d21e
	jr L_D27E		;d220
L_D222:
	cp 04dh		;d222   ; M, 0x2D: quitarla
	jr nz,L_D22A		;d224
	ld a,02dh		;d226
	jr L_D27E		;d228
L_D22A:
	cp 045h		;d22a   ; E, 0x1E: arriba
	jr z,L_D232		;d22c
	cp 065h		;d22e
	jr nz,L_D236		;d230
L_D232:
	ld a,01eh		;d232
	jr L_D27E		;d234
L_D236:
	cp 043h		;d236   ; C, 0x1F: abajo
	jr z,L_D23E		;d238
	cp 063h		;d23a
	jr nz,L_D242		;d23c
L_D23E:
	ld a,01fh		;d23e
	jr L_D27E		;d240
L_D242:
	cp 052h		;d242   ; R, 0x2B: construir una estacion
	jr z,L_D24A		;d244
	cp 072h		;d246
	jr nz,L_D24E		;d248
L_D24A:
	ld a,02bh		;d24a
	jr L_D27E		;d24c
L_D24E:
	cp 056h		;d24e   ; V, 0x2D: quitarla
	jr z,L_D256		;d250
	cp 076h		;d252
	jr nz,L_D25A		;d254
L_D256:
	ld a,02dh		;d256
	jr L_D27E		;d258
L_D25A:
	cp 044h		;d25a   ; D, 0x2E: los ajustes de noche
	jr z,L_D262		;d25c
	cp 064h		;d25e
	jr nz,L_D266		;d260
L_D262:
	ld a,02eh		;d262
	jr L_D27E		;d264
L_D266:
	cp 053h		;d266   ; S, 0x1D: el anterior
	jr z,L_D26E		;d268
	cp 073h		;d26a
	jr nz,L_D272		;d26c
L_D26E:
	ld a,01dh		;d26e
	jr L_D27E		;d270
L_D272:
	cp 046h		;d272   ; F, 0x1C: el siguiente
	jr z,L_D27A		;d274
	cp 066h		;d276
	jr nz,L_D27E		;d278
L_D27A:
	ld a,01ch		;d27a
	jr L_D27E		;d27c
L_D27E:
	ld (0c111h),a		;d27e   ; a la variable KB del BASIC
	call 00156h		;d281   ; BIOS KILBUF - Clears keyboard buffer | BIOS KILBUF: las que esten esperando se pierden
	pop de			;d284
	ret			;d285
ensena_mapa:		; Pone a la vista la pagina 1, el mapa
	di			;d286
	call espera_orden		;d287   ; Espera a que acabe la orden del VDP
	ld a,03fh		;d28a
	out (099h),a		;d28c
	ld a,082h		;d28e
	out (099h),a		;d290   ; R#2 = 63
	ld a,001h		;d292
	ld (0c8a4h),a		;d294   ; pagina de la VRAM
	call borra_pagina		;d297   ; Rellena de negro la pagina C8A4
	ei			;d29a
	ret			;d29b
ensena_informe:		; Pone a la vista la pagina 2, el informe
	di			;d29c
	call espera_orden		;d29d   ; Espera a que acabe la orden del VDP
	ld a,05fh		;d2a0
	out (099h),a		;d2a2
	ld a,082h		;d2a4
	out (099h),a		;d2a6   ; R#2 = 95
	ld a,002h		;d2a8
	ld (0c8a4h),a		;d2aa   ; pagina de la VRAM
	call borra_pagina		;d2ad   ; Rellena de negro la pagina C8A4
	call pinta_informe		;d2b0   ; Los cuatro recuadros del informe, en la pagina 2, y sus rotulos
	ei			;d2b3
	ret			;d2b4
vuelve_al_mapa:		; Pone a la vista la pagina 1 y la borra
	call espera_orden		;d2b5   ; Espera a que acabe la orden del VDP
	ld a,03fh		;d2b8
	out (099h),a		;d2ba
	ld a,082h		;d2bc
	out (099h),a		;d2be   ; R#2 = 63
	ld a,001h		;d2c0
	ld (0c8a4h),a		;d2c2   ; pagina de la VRAM
	call borra_pagina		;d2c5   ; Rellena de negro la pagina C8A4
	ret			;d2c8
mensaje_de_salida:		; La hora y la palabra de que un tren sale
	di			;d2c9
	ld d,01ah		;d2ca
	ld e,014h		;d2cc
	call situa		;d2ce   ; Columna D y fila E, en letras de 8 x 8
	ld a,(0c0dfh)		;d2d1   ; TI: hora
	ld e,a			;d2d4
	ld d,000h		;d2d5
	call escribe_3_cifras		;d2d7   ; DE en tres cifras, con espacios delante
	ld bc,0d2f7h		;d2da
	ld (0c87bh),bc		;d2dd   ; primer puntero
	call escribe		;d2e1   ; El texto de C87B, acabado en 0
	ld d,01ah		;d2e4
	ld e,015h		;d2e6
	call situa		;d2e8   ; Columna D y fila E, en letras de 8 x 8
	ld bc,0d2f9h		;d2eb
	ld (0c87bh),bc		;d2ee   ; primer puntero
	call escribe		;d2f2   ; El texto de C87B, acabado en 0
	ei			;d2f5
	ret			;d2f6

; ----------------------------------------------------------------------
; DATOS texto_salida: El signo de hora y la palabra de la salida
;   0xd2f7..0xd2fe  (7 bytes)
DATA_texto_salida:
	defb 00ah,000h,0bdh,0c0h,0b0h,0c4h,000h	; d2f7

; ======================================================================
; CODIGO 0xd2fe..0xd46f  (369 bytes)
; ======================================================================


hay_partida:		; C8B8 = 255 si en la RAM con pila estan 55 y AA
	di			;d2fe
	call pon_ram		;d2ff   ; Paginas 0 y 1 a la RAM
	call pon_cartucho		;d302   ; Pone a la vista el cartucho, con la RAM con pila en 0x8000
	ld a,(08000h)		;d305   ; la firma: 55 y AA
	cp 055h		;d308
	jr nz,L_D31A		;d30a
	ld a,(08001h)		;d30c
	cp 0aah		;d30f
	jr nz,L_D31A		;d311
	ld a,0ffh		;d313
	ld (0c8b8h),a		;d315   ; hay partida guardada
	jr L_D31F		;d318
L_D31A:
	ld a,000h		;d31a
	ld (0c8b8h),a		;d31c   ; hay partida guardada
L_D31F:
	call pon_cartucho		;d31f   ; Pone a la vista el cartucho, con la RAM con pila en 0x8000
	ld a,001h		;d322
	ld (07000h),a		;d324   ; el registro del banco de 0x8000
	jp pon_basic		;d327   ; Las ranuras del BASIC
graba:		; A la RAM con pila: lo que ha cambiado del mapa y todas las fichas
	call pon_ram		;d32a   ; Paginas 0 y 1 a la RAM
	call pon_cartucho		;d32d   ; Pone a la vista el cartucho, con la RAM con pila en 0x8000
	call graba_mapa		;d330   ; Recorre el mapa y guarda las casillas que pueden cambiar
	ld a,(0c8a0h)		;d333   ; la RAM en la pagina 1, y la de pila en la 2
	out (0a8h),a		;d336
	ld a,(0c8a1h)		;d338   ; y las secundarias
	ld (0ffffh),a		;d33b   ; las ranuras secundarias
	ld de,08c60h		;d33e   ; las fichas: 0x6E00 a 0x7ACF, 3280 bytes, a 0x8C60
	ld hl,06e00h		;d341
	ld bc,00cd0h		;d344
	ldir		;d347
	ld a,055h		;d349   ; la firma, lo ultimo
	ld (08000h),a		;d34b
	ld a,0aah		;d34e
	ld (08001h),a		;d350
	call pon_cartucho		;d353   ; Pone a la vista el cartucho, con la RAM con pila en 0x8000
	ld a,001h		;d356
	ld (07000h),a		;d358   ; el registro del banco de 0x8000
	jp pon_basic		;d35b   ; Las ranuras del BASIC
recupera:		; Al reves
	call pon_ram		;d35e   ; Paginas 0 y 1 a la RAM
	call pon_cartucho		;d361   ; Pone a la vista el cartucho, con la RAM con pila en 0x8000
	call recupera_mapa		;d364   ; Recorre el mapa y repone las casillas que pueden cambiar
	ld a,(0c8a0h)		;d367   ; ranuras: RAM abajo y cartucho en 0x8000
	out (0a8h),a		;d36a
	ld a,(0c8a1h)		;d36c   ; y las secundarias
	ld (0ffffh),a		;d36f   ; las ranuras secundarias
	ld de,06e00h		;d372   ; de 0x8C60 a 0x6E00
	ld hl,08c60h		;d375
	ld bc,00cd0h		;d378
	ldir		;d37b
	call pon_cartucho		;d37d   ; Pone a la vista el cartucho, con la RAM con pila en 0x8000
	ld a,001h		;d380
	ld (07000h),a		;d382   ; el registro del banco de 0x8000
	jp pon_basic		;d385   ; Las ranuras del BASIC
partida_nueva:		; El mapa y las fichas, de la ROM
	call pon_ram		;d388   ; Paginas 0 y 1 a la RAM
	call pon_cartucho		;d38b   ; Pone a la vista el cartucho, con la RAM con pila en 0x8000
	ld a,000h		;d38e
	ld (07000h),a		;d390   ; el registro del banco de 0x8000
	ld de,01e00h		;d393   ; el mapa: 0x2000 bytes del banco 0
	ld hl,0a000h		;d396
	ld bc,02000h		;d399
	ldir		;d39c
	ld a,(0c8a0h)		;d39e   ; ranuras: RAM abajo y cartucho en 0x8000
	out (0a8h),a		;d3a1
	ld a,(0c8a1h)		;d3a3   ; y las secundarias
	ld (0ffffh),a		;d3a6   ; las ranuras secundarias
	ld de,06e00h		;d3a9   ; las fichas: 4603 bytes del banco 0
	ld hl,08e00h		;d3ac
	ld bc,011fbh		;d3af
	ldir		;d3b2
	call pon_cartucho		;d3b4   ; Pone a la vista el cartucho, con la RAM con pila en 0x8000
	ld a,001h		;d3b7
	ld (07000h),a		;d3b9   ; el registro del banco de 0x8000
	jp pon_basic		;d3bc   ; Las ranuras del BASIC
pon_cartucho:		; Pone a la vista el cartucho, con la RAM con pila en 0x8000
	ld a,(0c89eh)		;d3bf   ; ranuras: cartucho
	out (0a8h),a		;d3c2
	ld a,(0c89fh)		;d3c4   ; y las secundarias
	ld (0ffffh),a		;d3c7   ; las ranuras secundarias
	ld a,010h		;d3ca   ; 0x10: la RAM con pila
	ld (07000h),a		;d3cc   ; el registro del banco de 0x8000
	ret			;d3cf
graba_mapa:		; Recorre el mapa y guarda las casillas que pueden cambiar
	ld de,00006h		;d3d0   ; seis casillas de cada fila no son mapa
	ld ix,08010h		;d3d3   ; el primer byte guardado, en 0x8010
	ld hl,01e21h		;d3d7   ; desde la fila 1, columna 1
	ld b,0feh		;d3da   ; 254 filas
L_D3DC:
	ld c,01ah		;d3dc   ; 26 columnas
L_D3DE:
	ld a,(hl)			;d3de
	call se_guarda		;d3df   ; Acarreo si la casilla es de las que se guardan
	jr nc,L_D3E9		;d3e2   ; si no cambia nunca, no la guarda
	ld (ix+000h),a		;d3e4
	inc ix		;d3e7
L_D3E9:
	inc hl			;d3e9
	dec c			;d3ea
	jr nz,L_D3DE		;d3eb
	add hl,de			;d3ed
	dec b			;d3ee
	jr nz,L_D3DC		;d3ef
	ret			;d3f1
recupera_mapa:		; Recorre el mapa y repone las casillas que pueden cambiar
	ld de,00006h		;d3f2
	ld ix,08010h		;d3f5
	ld hl,01e21h		;d3f9
	ld b,0feh		;d3fc
L_D3FE:
	ld c,01ah		;d3fe
L_D400:
	ld a,(hl)			;d400
	call se_guarda		;d401   ; Acarreo si la casilla es de las que se guardan
	jr nc,L_D40C		;d404
	ld a,(ix+000h)		;d406
	ld (hl),a			;d409
	inc ix		;d40a
L_D40C:
	inc hl			;d40c
	dec c			;d40d
	jr nz,L_D400		;d40e
	add hl,de			;d410
	dec b			;d411
	jr nz,L_D3FE		;d412
	ret			;d414
se_guarda:		; Acarreo si la casilla es de las que se guardan: menos de 0x40, 0x80 a 0x8F y 0x98 a 0xAF
	cp 040h		;d415   ; menos de 0x40: suelo, vias, estaciones y montones
	ret c			;d417
	cp 0b0h		;d418   ; de 0xB0 en adelante, no
	ret nc			;d41a
	cp 080h		;d41b   ; de 0x40 a 0x7F, bosque y agua, no
	jr c,L_D428		;d41d
	cp 090h		;d41f   ; de 0x80 a 0x8F, casas, si
	ret c			;d421
	cp 098h		;d422   ; de 0x90 a 0x97, no
	jr c,L_D428		;d424
	scf			;d426   ; de 0x98 a 0xAF, si
	ret			;d427
L_D428:
	or a			;d428
	ret			;d429
informe_empresa:		; Railes, puntos, estaciones y progreso
	di			;d42a
	ld d,009h		;d42b
	ld e,003h		;d42d
	call situa		;d42f   ; Columna D y fila E, en letras de 8 x 8
	ld de,(0c0f3h)		;d432   ; RN: railes puestos
	call escribe_3_cifras		;d436   ; DE en tres cifras, con espacios delante
	ld d,009h		;d439
	ld e,005h		;d43b
	call situa		;d43d   ; Columna D y fila E, en letras de 8 x 8
	ld de,(0c12fh)		;d440   ; NP: puntos
	call escribe_3_cifras		;d444   ; DE en tres cifras, con espacios delante
	ld d,009h		;d447
	ld e,006h		;d449
	call situa		;d44b   ; Columna D y fila E, en letras de 8 x 8
	ld de,(0c134h)		;d44e   ; NS: estaciones
	call escribe_3_cifras		;d452   ; DE en tres cifras, con espacios delante
	ld d,008h		;d455
	ld e,008h		;d457
	call situa		;d459   ; Columna D y fila E, en letras de 8 x 8
	ld de,(0c18eh)		;d45c   ; YX: progreso, en tanto por ciento
	call escribe_3_cifras		;d460   ; DE en tres cifras, con espacios delante
	ld bc,0d46fh		;d463
	ld (0c87bh),bc		;d466   ; primer puntero
	call escribe		;d46a   ; El texto de C87B, acabado en 0
	ei			;d46d
	ret			;d46e

; ----------------------------------------------------------------------
; DATOS texto_porcentaje: El signo de tanto por ciento
;   0xd46f..0xd471  (2 bytes)
DATA_texto_porcentaje:
	defb 025h,000h	; d46f

; ======================================================================
; CODIGO 0xd471..0xd50c  (155 bytes)
; ======================================================================


informe_cuentas:		; El dinero, y los gastos y los ingresos de ayer y de antes de ayer
	di			;d471
	call dinero_a_cifras		;d472   ; El dinero, ZS, en seis cifras y el signo
	ld d,008h		;d475
	ld e,00eh		;d477
	call situa		;d479   ; Columna D y fila E, en letras de 8 x 8
	ld bc,0cab7h		;d47c
	ld (0c87bh),bc		;d47f   ; primer puntero
	call escribe		;d483   ; El texto de C87B, acabado en 0
	ld d,009h		;d486
	ld e,011h		;d488
	call situa		;d48a   ; Columna D y fila E, en letras de 8 x 8
	ld de,(0c16bh)		;d48d   ; Q1: gastos de ayer
	call escribe_5_cifras		;d491   ; DE en cinco cifras, con espacios delante
	ld bc,0d51ch		;d494
	ld (0c87bh),bc		;d497   ; primer puntero
	call escribe		;d49b   ; El texto de C87B, acabado en 0
	ld d,009h		;d49e
	ld e,012h		;d4a0
	call situa		;d4a2   ; Columna D y fila E, en letras de 8 x 8
	ld de,(0c170h)		;d4a5   ; Q2: gastos de antes de ayer
	call escribe_5_cifras		;d4a9   ; DE en cinco cifras, con espacios delante
	ld bc,0d51ch		;d4ac
	ld (0c87bh),bc		;d4af   ; primer puntero
	call escribe		;d4b3   ; El texto de C87B, acabado en 0
	ld d,009h		;d4b6
	ld e,015h		;d4b8
	call situa		;d4ba   ; Columna D y fila E, en letras de 8 x 8
	ld de,(0c175h)		;d4bd   ; Q3: ingresos de ayer
	call escribe_5_cifras		;d4c1   ; DE en cinco cifras, con espacios delante
	ld bc,0d51ch		;d4c4
	ld (0c87bh),bc		;d4c7   ; primer puntero
	call escribe		;d4cb   ; El texto de C87B, acabado en 0
	ld d,009h		;d4ce
	ld e,016h		;d4d0
	call situa		;d4d2   ; Columna D y fila E, en letras de 8 x 8
	ld de,(0c17ah)		;d4d5   ; Q4: ingresos de antes de ayer
	call escribe_5_cifras		;d4d9   ; DE en cinco cifras, con espacios delante
	ld bc,0d51ch		;d4dc
	ld (0c87bh),bc		;d4df   ; primer puntero
	call escribe		;d4e3   ; El texto de C87B, acabado en 0
	ei			;d4e6
	ret			;d4e7
se_puede_comprar:		; El rotulo de las teclas 0 a 5
	di			;d4e8
	ld de,0130dh		;d4e9
	call situa		;d4ec   ; Columna D y fila E, en letras de 8 x 8
	ld hl,0d50ch		;d4ef
	ld (0c87bh),hl		;d4f2   ; primer puntero
	call escribe		;d4f5   ; El texto de C87B, acabado en 0
	ei			;d4f8
	ret			;d4f9
no_se_puede_comprar:		; El rotulo de que no se puede comprar
	di			;d4fa
	ld de,0130dh		;d4fb
	call situa		;d4fe   ; Columna D y fila E, en letras de 8 x 8
	ld hl,0d514h		;d501
	ld (0c87bh),hl		;d504   ; primer puntero
	call escribe		;d507   ; El texto de C87B, acabado en 0
	ei			;d50a
	ret			;d50b

; ----------------------------------------------------------------------
; DATOS texto_compra: Los dos rotulos de comprar trenes, el 0 que se escribe
;   detras de las cantidades y el signo del dinero
;   0xd50c..0xd51f  (19 bytes)
DATA_texto_compra:
	defb 028h,030h,02dh,035h,029h,0b7h,0b0h,000h,020h,0b6h,0b4h,0cfh,0beh,0ddh,020h,000h	; d50c  (0-5)... ..... .
	defb 030h,000h,000h	; d51c

; ======================================================================
; CODIGO 0xd51f..0xd67d  (350 bytes)
; ======================================================================


dinero_a_cifras:		; El dinero, ZS, en seis cifras y el signo
	ld a,020h		;d51f
	ld (0cabch),a		;d521   ; cifra 5 de 5
	ld (0cabbh),a		;d524   ; cifra 4 de 5
	ld (0cabah),a		;d527   ; cifra 3 de 5
	ld (0cab9h),a		;d52a   ; cifra 2 de 5
	ld (0cab8h),a		;d52d   ; cifra 1 de 5
	ld (0cab7h),a		;d530   ; cifra 1
	ld (0d51eh),a		;d533   ; el signo
	ld a,(0c210h)		;d536   ; el signo de ZS: bit 7 del primer byte
	and 080h		;d539
	jr z,L_D542		;d53b
	ld a,02dh		;d53d   ; un guion
	ld (0d51eh),a		;d53f   ; el signo
L_D542:
	ld a,(0c210h)		;d542   ; el exponente: 6, seis cifras enteras
	and 00fh		;d545
	cp 006h		;d547
	jr nz,L_D58B		;d549
	ld a,(0c211h)		;d54b   ; ZS: las cifras 1 y 2
	call cifra_alta		;d54e   ; La cifra de arriba de un byte
	add a,030h		;d551
	ld (0cab7h),a		;d553   ; cifra 1
	ld a,(0c211h)		;d556   ; ZS: las cifras 1 y 2
	and 00fh		;d559
	add a,030h		;d55b
	ld (0cab8h),a		;d55d   ; cifra 1 de 5
	ld a,(0c212h)		;d560   ; ZS: las cifras 3 y 4
	call cifra_alta		;d563   ; La cifra de arriba de un byte
	add a,030h		;d566
	ld (0cab9h),a		;d568   ; cifra 2 de 5
	ld a,(0c212h)		;d56b   ; ZS: las cifras 3 y 4
	and 00fh		;d56e
	add a,030h		;d570
	ld (0cabah),a		;d572   ; cifra 3 de 5
	ld a,(0c213h)		;d575   ; ZS: las cifras 5 y 6
	call cifra_alta		;d578   ; La cifra de arriba de un byte
	add a,030h		;d57b
	ld (0cabbh),a		;d57d   ; cifra 4 de 5
	ld a,(0c213h)		;d580   ; ZS: las cifras 5 y 6
	and 00fh		;d583
	add a,030h		;d585
	ld (0cabch),a		;d587   ; cifra 5 de 5
	ret			;d58a
L_D58B:
	cp 005h		;d58b   ; cinco
	jr nz,L_D5CB		;d58d
	ld a,(0d51eh)		;d58f   ; el signo
	ld (0cab7h),a		;d592   ; cifra 1
	ld a,(0c211h)		;d595   ; ZS: las cifras 1 y 2
	call cifra_alta		;d598   ; La cifra de arriba de un byte
	add a,030h		;d59b
	ld (0cab8h),a		;d59d   ; cifra 1 de 5
	ld a,(0c211h)		;d5a0   ; ZS: las cifras 1 y 2
	and 00fh		;d5a3
	add a,030h		;d5a5
	ld (0cab9h),a		;d5a7   ; cifra 2 de 5
	ld a,(0c212h)		;d5aa   ; ZS: las cifras 3 y 4
	call cifra_alta		;d5ad   ; La cifra de arriba de un byte
	add a,030h		;d5b0
	ld (0cabah),a		;d5b2   ; cifra 3 de 5
	ld a,(0c212h)		;d5b5   ; ZS: las cifras 3 y 4
	and 00fh		;d5b8
	add a,030h		;d5ba
	ld (0cabbh),a		;d5bc   ; cifra 4 de 5
	ld a,(0c213h)		;d5bf   ; ZS: las cifras 5 y 6
	call cifra_alta		;d5c2   ; La cifra de arriba de un byte
	add a,030h		;d5c5
	ld (0cabch),a		;d5c7   ; cifra 5 de 5
	ret			;d5ca
L_D5CB:
	cp 004h		;d5cb   ; cuatro
	jr nz,L_D600		;d5cd
	ld a,(0d51eh)		;d5cf   ; el signo
	ld (0cab8h),a		;d5d2   ; cifra 1 de 5
	ld a,(0c211h)		;d5d5   ; ZS: las cifras 1 y 2
	call cifra_alta		;d5d8   ; La cifra de arriba de un byte
	add a,030h		;d5db
	ld (0cab9h),a		;d5dd   ; cifra 2 de 5
	ld a,(0c211h)		;d5e0   ; ZS: las cifras 1 y 2
	and 00fh		;d5e3
	add a,030h		;d5e5
	ld (0cabah),a		;d5e7   ; cifra 3 de 5
	ld a,(0c212h)		;d5ea   ; ZS: las cifras 3 y 4
	call cifra_alta		;d5ed   ; La cifra de arriba de un byte
	add a,030h		;d5f0
	ld (0cabbh),a		;d5f2   ; cifra 4 de 5
	ld a,(0c212h)		;d5f5   ; ZS: las cifras 3 y 4
	and 00fh		;d5f8
	add a,030h		;d5fa
	ld (0cabch),a		;d5fc   ; cifra 5 de 5
	ret			;d5ff
L_D600:
	cp 003h		;d600   ; tres
	jr nz,L_D62B		;d602
	ld a,(0d51eh)		;d604   ; el signo
	ld (0cab9h),a		;d607   ; cifra 2 de 5
	ld a,(0c211h)		;d60a   ; ZS: las cifras 1 y 2
	call cifra_alta		;d60d   ; La cifra de arriba de un byte
	add a,030h		;d610
	ld (0cabah),a		;d612   ; cifra 3 de 5
	ld a,(0c211h)		;d615   ; ZS: las cifras 1 y 2
	and 00fh		;d618
	add a,030h		;d61a
	ld (0cabbh),a		;d61c   ; cifra 4 de 5
	ld a,(0c212h)		;d61f   ; ZS: las cifras 3 y 4
	call cifra_alta		;d622   ; La cifra de arriba de un byte
	add a,030h		;d625
	ld (0cabch),a		;d627   ; cifra 5 de 5
	ret			;d62a
L_D62B:
	cp 002h		;d62b   ; dos
	jr nz,L_D64B		;d62d
	ld a,(0d51eh)		;d62f   ; el signo
	ld (0cabah),a		;d632   ; cifra 3 de 5
	ld a,(0c211h)		;d635   ; ZS: las cifras 1 y 2
	call cifra_alta		;d638   ; La cifra de arriba de un byte
	add a,030h		;d63b
	ld (0cabbh),a		;d63d   ; cifra 4 de 5
	ld a,(0c211h)		;d640   ; ZS: las cifras 1 y 2
	and 00fh		;d643
	add a,030h		;d645
	ld (0cabch),a		;d647   ; cifra 5 de 5
	ret			;d64a
L_D64B:
	cp 001h		;d64b   ; una
	ret nz			;d64d
	ld a,(0d51eh)		;d64e   ; el signo
	ld (0cabbh),a		;d651   ; cifra 4 de 5
	ld a,(0c211h)		;d654   ; ZS: las cifras 1 y 2
	call cifra_alta		;d657   ; La cifra de arriba de un byte
	add a,030h		;d65a
	ld (0cabch),a		;d65c   ; cifra 5 de 5
	ret			;d65f
cifra_alta:		; La cifra de arriba de un byte
	srl a		;d660
	srl a		;d662
	srl a		;d664
	srl a		;d666
	ret			;d668
rotulo_sale:		; La palabra de que el tren del presidente anda
	di			;d669
	ld d,01bh		;d66a
	ld e,013h		;d66c
	call situa		;d66e   ; Columna D y fila E, en letras de 8 x 8
	ld bc,0d67dh		;d671
	ld (0c87bh),bc		;d674   ; primer puntero
	call escribe		;d678   ; El texto de C87B, acabado en 0
	ei			;d67b
	ret			;d67c

; ----------------------------------------------------------------------
; DATOS texto_sale: La palabra de que el tren del presidente anda
;   0xd67d..0xd682  (5 bytes)
DATA_texto_sale:
	defb 0b3h,0ddh,0bah,0b3h,000h	; d67d

; ======================================================================
; CODIGO 0xd682..0xd699  (23 bytes)
; ======================================================================


pregunta_nueva:		; NEW GAME (Y/N)
	di			;d682
	call recuadro_abajo		;d683   ; El recuadro de las preguntas del principio
	ld d,008h		;d686
	ld e,018h		;d688
	call situa		;d68a   ; Columna D y fila E, en letras de 8 x 8
	ld bc,0d699h		;d68d
	ld (0c87bh),bc		;d690   ; primer puntero
	call escribe_calado		;d694   ; El texto de C87B, sin tapar el fondo
	ei			;d697
	ret			;d698

; ----------------------------------------------------------------------
; DATOS texto_nueva: NEW GAME (Y/N)
;   0xd699..0xd6a8  (15 bytes)
DATA_texto_nueva:
	defb 04eh,045h,057h,020h,047h,041h,04dh,045h,020h,028h,059h,02fh,04eh,029h,000h	; d699  NEW GAME (Y/N).

; ======================================================================
; CODIGO 0xd6a8..0xd848  (416 bytes)
; ======================================================================


recuadro_medio:		; Un recuadro en el centro, sobre negro
	call espera_orden		;d6a8   ; Espera a que acabe la orden del VDP
	ld a,020h		;d6ab
	out (099h),a		;d6ad
	ld a,081h		;d6af
	out (099h),a		;d6b1   ; R#1 = 32
	ld a,05fh		;d6b3
	out (099h),a		;d6b5
	ld a,082h		;d6b7
	out (099h),a		;d6b9   ; R#2 = 95
	ld a,002h		;d6bb
	ld (0c8a4h),a		;d6bd   ; pagina de la VRAM
	call borra_pagina		;d6c0   ; Rellena de negro la pagina C8A4
	ld a,030h		;d6c3
	ld (0c8a2h),a		;d6c5   ; X
	ld a,054h		;d6c8
	ld (0c8a3h),a		;d6ca   ; Y
	ld a,002h		;d6cd
	ld (0c8a4h),a		;d6cf   ; pagina de la VRAM
	ld a,090h		;d6d2
	ld (0c8a5h),a		;d6d4   ; ancho
	ld a,010h		;d6d7
	ld (0c8a6h),a		;d6d9   ; alto
	ld a,088h		;d6dc
	ld (0c8a7h),a		;d6de   ; color
	ld a,000h		;d6e1
	ld (0c8a8h),a		;d6e3   ; direccion
	call rectangulo		;d6e6   ; HMMV con lo que hay en C8A2 a C8A8
	ld a,030h		;d6e9
	ld (0c8f3h),a		;d6eb   ; izquierda del recuadro
	ld a,054h		;d6ee
	ld (0c8f4h),a		;d6f0   ; arriba
	ld a,0c0h		;d6f3
	ld (0c8f5h),a		;d6f5   ; derecha
	ld a,064h		;d6f8
	ld (0c8f6h),a		;d6fa   ; abajo
	call borde		;d6fd   ; Las cuatro rayas blancas de un recuadro
	call espera_orden		;d700   ; Espera a que acabe la orden del VDP
	ld a,060h		;d703
	out (099h),a		;d705
	ld a,081h		;d707
	out (099h),a		;d709   ; R#1 = 96
	ret			;d70b
recuadro_final:		; El recuadro de los finales
	ld a,020h		;d70c
	ld (0c8a2h),a		;d70e   ; X
	ld a,040h		;d711
	ld (0c8a3h),a		;d713   ; Y
	ld a,0c0h		;d716
	ld (0c8a5h),a		;d718   ; ancho
	ld a,028h		;d71b
	ld (0c8a6h),a		;d71d   ; alto
	ld a,088h		;d720
	ld (0c8a7h),a		;d722   ; color
	ld a,000h		;d725
	ld (0c8a8h),a		;d727   ; direccion
	call rectangulo		;d72a   ; HMMV con lo que hay en C8A2 a C8A8
	ld a,020h		;d72d
	ld (0c8f3h),a		;d72f   ; izquierda del recuadro
	ld a,040h		;d732
	ld (0c8f4h),a		;d734   ; arriba
	ld a,0e0h		;d737
	ld (0c8f5h),a		;d739   ; derecha
	ld a,068h		;d73c
	ld (0c8f6h),a		;d73e   ; abajo
	call borde		;d741   ; Las cuatro rayas blancas de un recuadro
	ret			;d744
recuadro_grabar:		; El recuadro de grabar, sobre negro
	call espera_orden		;d745   ; Espera a que acabe la orden del VDP
	ld a,020h		;d748
	out (099h),a		;d74a
	ld a,081h		;d74c
	out (099h),a		;d74e   ; R#1 = 32
	ld a,05fh		;d750
	out (099h),a		;d752
	ld a,082h		;d754
	out (099h),a		;d756   ; R#2 = 95
	ld a,002h		;d758
	ld (0c8a4h),a		;d75a   ; pagina de la VRAM
	call borra_pagina		;d75d   ; Rellena de negro la pagina C8A4
	ld a,010h		;d760
	ld (0c8a2h),a		;d762   ; X
	ld a,040h		;d765
	ld (0c8a3h),a		;d767   ; Y
	ld a,002h		;d76a
	ld (0c8a4h),a		;d76c   ; pagina de la VRAM
	ld a,0e0h		;d76f
	ld (0c8a5h),a		;d771   ; ancho
	ld a,018h		;d774
	ld (0c8a6h),a		;d776   ; alto
	ld a,088h		;d779
	ld (0c8a7h),a		;d77b   ; color
	ld a,000h		;d77e
	ld (0c8a8h),a		;d780   ; direccion
	call rectangulo		;d783   ; HMMV con lo que hay en C8A2 a C8A8
	ld a,010h		;d786
	ld (0c8f3h),a		;d788   ; izquierda del recuadro
	ld a,040h		;d78b
	ld (0c8f4h),a		;d78d   ; arriba
	ld a,0f0h		;d790
	ld (0c8f5h),a		;d792   ; derecha
	ld a,058h		;d795
	ld (0c8f6h),a		;d797   ; abajo
	call borde		;d79a   ; Las cuatro rayas blancas de un recuadro
	call espera_orden		;d79d   ; Espera a que acabe la orden del VDP
	ld a,060h		;d7a0
	out (099h),a		;d7a2
	ld a,081h		;d7a4
	out (099h),a		;d7a6   ; R#1 = 96
	ret			;d7a8
recuadro_abajo:		; El recuadro de las preguntas del principio
	ld a,030h		;d7a9
	ld (0c8a2h),a		;d7ab   ; X
	ld a,0bch		;d7ae
	ld (0c8a3h),a		;d7b0   ; Y
	ld a,098h		;d7b3
	ld (0c8a5h),a		;d7b5   ; ancho
	ld a,010h		;d7b8
	ld (0c8a6h),a		;d7ba   ; alto
	ld a,088h		;d7bd
	ld (0c8a7h),a		;d7bf   ; color
	ld a,000h		;d7c2
	ld (0c8a8h),a		;d7c4   ; direccion
	call rectangulo		;d7c7   ; HMMV con lo que hay en C8A2 a C8A8
	ld a,030h		;d7ca
	ld (0c8f3h),a		;d7cc   ; izquierda del recuadro
	ld a,0bch		;d7cf
	ld (0c8f4h),a		;d7d1   ; arriba
	ld a,0c8h		;d7d4
	ld (0c8f5h),a		;d7d6   ; derecha
	ld a,0cch		;d7d9
	ld (0c8f6h),a		;d7db   ; abajo
	call borde		;d7de   ; Las cuatro rayas blancas de un recuadro
	ret			;d7e1
borde:		; Las cuatro rayas blancas de un recuadro
	ld a,(0c8f3h)		;d7e2   ; izquierda del recuadro
	ld (0c8a2h),a		;d7e5   ; X
	ld b,a			;d7e8
	ld a,(0c8f5h)		;d7e9   ; derecha
	sub b			;d7ec
	ld (0c8a5h),a		;d7ed   ; ancho
	ld a,(0c8f4h)		;d7f0   ; arriba
	ld (0c8a3h),a		;d7f3   ; Y
	xor a			;d7f6
	ld (0c8a6h),a		;d7f7   ; alto
	ld (0c8a8h),a		;d7fa   ; direccion
	dec a			;d7fd
	ld (0c8a7h),a		;d7fe   ; color
	call linea		;d801   ; LINE con lo que hay en C8A2 a C8A8
	ld a,(0c8f6h)		;d804   ; abajo
	ld (0c8a3h),a		;d807   ; Y
	call linea		;d80a   ; LINE con lo que hay en C8A2 a C8A8
	ld a,(0c8f4h)		;d80d   ; arriba
	ld b,a			;d810
	ld a,(0c8f6h)		;d811   ; abajo
	sub b			;d814
	ld (0c8a5h),a		;d815   ; ancho
	ld a,(0c8f4h)		;d818   ; arriba
	ld (0c8a3h),a		;d81b   ; Y
	ld a,001h		;d81e
	ld (0c8a8h),a		;d820   ; direccion
	call linea		;d823   ; LINE con lo que hay en C8A2 a C8A8
	ld a,(0c8f5h)		;d826   ; derecha
	ld (0c8a2h),a		;d829   ; X
	call linea		;d82c   ; LINE con lo que hay en C8A2 a C8A8
	ret			;d82f
nada_4:		; Un `ret`
	ret			;d830
rotulo_pausa:		; PAUSE(ESC-key)
	di			;d831
	call recuadro_medio		;d832   ; Un recuadro en el centro, sobre negro
	ld d,008h		;d835
	ld e,00bh		;d837
	call situa		;d839   ; Columna D y fila E, en letras de 8 x 8
	ld bc,0d848h		;d83c
	ld (0c87bh),bc		;d83f   ; primer puntero
	call escribe_calado		;d843   ; El texto de C87B, sin tapar el fondo
	ei			;d846
	ret			;d847

; ----------------------------------------------------------------------
; DATOS texto_pausa: PAUSE(ESC-key)
;   0xd848..0xd857  (15 bytes)
DATA_texto_pausa:
	defb 050h,041h,055h,053h,045h,028h,045h,053h,043h,02dh,06bh,065h,079h,029h,000h	; d848  PAUSE(ESC-key).

; ======================================================================
; CODIGO 0xd857..0xd87f  (40 bytes)
; ======================================================================


rotulo_grabar:		; To be continued y SAVE THE MAP ? (Y/N)
	di			;d857
	call recuadro_grabar		;d858   ; El recuadro de grabar, sobre negro
	ld d,008h		;d85b
	ld e,009h		;d85d
	call situa		;d85f   ; Columna D y fila E, en letras de 8 x 8
	ld bc,0d87fh		;d862
	ld (0c87bh),bc		;d865   ; primer puntero
	call escribe_calado		;d869   ; El texto de C87B, sin tapar el fondo
	ld d,006h		;d86c
	ld e,00ch		;d86e
	call situa		;d870   ; Columna D y fila E, en letras de 8 x 8
	ld bc,0d88fh		;d873
	ld (0c87bh),bc		;d876   ; primer puntero
	call escribe		;d87a   ; El texto de C87B, acabado en 0
	ei			;d87d
	ret			;d87e

; ----------------------------------------------------------------------
; DATOS texto_grabar: To be continued y SAVE THE MAP ? (Y/N)
;   0xd87f..0xd8a4  (37 bytes)
DATA_texto_grabar:
	defb 054h,06fh,020h,062h,065h,020h,063h,06fh,06eh,074h,069h,06eh,075h,065h,064h,000h	; d87f  To be continued.
	defb 053h,041h,056h,045h,020h,054h,048h,045h,020h,04dh,041h,050h,020h,03fh,020h,028h	; d88f  SAVE THE MAP ? (
	defb 059h,02fh,04eh,029h,000h	; d89f

; ======================================================================
; CODIGO 0xd8a4..0xd8cc  (40 bytes)
; ======================================================================


final_presidente:		; President was died !
	di			;d8a4
	call recuadro_final		;d8a5   ; El recuadro de los finales
	ld d,006h		;d8a8
	ld e,009h		;d8aa
	call situa		;d8ac   ; Columna D y fila E, en letras de 8 x 8
	ld bc,0d8cch		;d8af
	ld (0c87bh),bc		;d8b2   ; primer puntero
	call escribe_calado		;d8b6   ; El texto de C87B, sin tapar el fondo
	ld d,007h		;d8b9
	ld e,00bh		;d8bb
	call situa		;d8bd   ; Columna D y fila E, en letras de 8 x 8
	ld bc,0d8e1h		;d8c0
	ld (0c87bh),bc		;d8c3   ; primer puntero
	call escribe_calado		;d8c7   ; El texto de C87B, sin tapar el fondo
	ei			;d8ca
	ret			;d8cb

; ----------------------------------------------------------------------
; DATOS texto_presidente: President was died ! y Retry (space-key)
;   0xd8cc..0xd8f3  (39 bytes)
DATA_texto_presidente:
	defb 050h,072h,065h,073h,069h,064h,065h,06eh,074h,020h,077h,061h,073h,020h,064h,069h	; d8cc  President was di
	defb 065h,064h,020h,021h,000h,052h,065h,074h,072h,079h,020h,028h,073h,070h,061h,063h	; d8dc  ed !.Retry (spac
	defb 065h,02dh,06bh,065h,079h,029h,000h	; d8ec

; ======================================================================
; CODIGO 0xd8f3..0xd9d6  (227 bytes)
; ======================================================================


final_bueno:		; La fotografia, Thank you y las cifras de la partida
	di			;d8f3
	call pon_cartucho		;d8f4   ; Pone a la vista el cartucho, con la RAM con pila en 0x8000
	ld a,005h		;d8f7   ; el banco 5
	ld (07000h),a		;d8f9   ; el registro del banco de 0x8000
	call 0a000h		;d8fc   ; la fotografia del final y la paleta de grises
	call pon_cartucho		;d8ff   ; Pone a la vista el cartucho, con la RAM con pila en 0x8000
	ld a,001h		;d902
	ld (07000h),a		;d904   ; el registro del banco de 0x8000
	ld d,014h		;d907
	ld e,009h		;d909
	call situa		;d90b   ; Columna D y fila E, en letras de 8 x 8
	ld bc,0d9d6h		;d90e
	ld (0c87bh),bc		;d911   ; primer puntero
	call escribe_calado		;d915   ; El texto de C87B, sin tapar el fondo
	ld d,009h		;d918
	ld e,00fh		;d91a
	call situa		;d91c   ; Columna D y fila E, en letras de 8 x 8
	ld bc,0d9e0h		;d91f
	ld (0c87bh),bc		;d922   ; primer puntero
	call escribe		;d926   ; El texto de C87B, acabado en 0
	ld d,007h		;d929
	ld e,011h		;d92b
	call situa		;d92d   ; Columna D y fila E, en letras de 8 x 8
	ld bc,0d9edh		;d930
	ld (0c87bh),bc		;d933   ; primer puntero
	call escribe		;d937   ; El texto de C87B, acabado en 0
	ld a,(0c0dah)		;d93a   ; DY: dia
	ld e,a			;d93d
	ld d,000h		;d93e
	call escribe_3_cifras		;d940   ; DE en tres cifras, con espacios delante
	ld d,007h		;d943
	ld e,012h		;d945
	call situa		;d947   ; Columna D y fila E, en letras de 8 x 8
	ld bc,0d9fch		;d94a
	ld (0c87bh),bc		;d94d   ; primer puntero
	call escribe		;d951   ; El texto de C87B, acabado en 0
	ld a,(0c0dfh)		;d954   ; TI: hora
	ld e,a			;d957
	ld d,000h		;d958
	call escribe_3_cifras		;d95a   ; DE en tres cifras, con espacios delante
	ld bc,0da47h		;d95d
	ld (0c87bh),bc		;d960   ; primer puntero
	call escribe		;d964   ; El texto de C87B, acabado en 0
	ld d,007h		;d967
	ld e,013h		;d969
	call situa		;d96b   ; Columna D y fila E, en letras de 8 x 8
	ld bc,0da0bh		;d96e
	ld (0c87bh),bc		;d971   ; primer puntero
	call escribe		;d975   ; El texto de C87B, acabado en 0
	call dinero_a_cifras		;d978   ; El dinero, ZS, en seis cifras y el signo
	ld bc,0cab7h		;d97b
	ld (0c87bh),bc		;d97e   ; primer puntero
	call escribe		;d982   ; El texto de C87B, acabado en 0
	ld d,007h		;d985
	ld e,014h		;d987
	call situa		;d989   ; Columna D y fila E, en letras de 8 x 8
	ld bc,0da1ah		;d98c
	ld (0c87bh),bc		;d98f   ; primer puntero
	call escribe		;d993   ; El texto de C87B, acabado en 0
	ld a,(0c0f3h)		;d996   ; RN: railes puestos
	ld e,a			;d999
	ld d,000h		;d99a
	call escribe_3_cifras		;d99c   ; DE en tres cifras, con espacios delante
	ld d,007h		;d99f
	ld e,015h		;d9a1
	call situa		;d9a3   ; Columna D y fila E, en letras de 8 x 8
	ld bc,0da29h		;d9a6
	ld (0c87bh),bc		;d9a9   ; primer puntero
	call escribe		;d9ad   ; El texto de C87B, acabado en 0
	ld a,(0c134h)		;d9b0   ; NS: estaciones
	ld e,a			;d9b3
	ld d,000h		;d9b4
	call escribe_3_cifras		;d9b6   ; DE en tres cifras, con espacios delante
	ld d,007h		;d9b9
	ld e,016h		;d9bb
	call situa		;d9bd   ; Columna D y fila E, en letras de 8 x 8
	ld bc,0da38h		;d9c0
	ld (0c87bh),bc		;d9c3   ; primer puntero
	call escribe		;d9c7   ; El texto de C87B, acabado en 0
	ld a,(0c12fh)		;d9ca   ; NP: puntos
	ld e,a			;d9cd
	ld d,000h		;d9ce
	call escribe_3_cifras		;d9d0   ; DE en tres cifras, con espacios delante
	jp pon_basic		;d9d3   ; Las ranuras del BASIC

; ----------------------------------------------------------------------
; DATOS texto_final: Thank you, YOUR RECORDS y las seis cifras
;   0xd9d6..0xda4b  (117 bytes)
DATA_texto_final:
	defb 054h,068h,061h,06eh,06bh,020h,079h,06fh,075h,000h,059h,04fh,055h,052h,020h,052h	; d9d6  Thank you.YOUR R
	defb 045h,043h,04fh,052h,044h,053h,000h,044h,061h,074h,065h,020h,02eh,02eh,02eh,02eh	; d9e6  ECORDS.Date ....
	defb 02eh,02eh,02eh,02eh,020h,000h,054h,069h,06dh,065h,020h,02eh,02eh,02eh,02eh,02eh	; d9f6  .... .Time .....
	defb 02eh,02eh,02eh,020h,000h,04dh,06fh,06eh,065h,079h,020h,02eh,02eh,02eh,02eh,02eh	; da06  ... .Money .....
	defb 02eh,02eh,020h,000h,052h,061h,069h,06ch,020h,02eh,02eh,02eh,02eh,02eh,02eh,02eh	; da16  .. .Rail .......
	defb 02eh,020h,000h,053h,074h,061h,074h,069h,06fh,06eh,020h,02eh,02eh,02eh,02eh,02eh	; da26  . .Station .....
	defb 020h,000h,050h,06fh,069h,06eh,074h,020h,02eh,02eh,02eh,02eh,02eh,02eh,02eh,020h	; da36   .Point .......
	defb 000h,03ah,030h,030h,000h	; da46

; ======================================================================
; CODIGO 0xda4b..0xda62  (23 bytes)
; ======================================================================


rotulo_sin_grabar:		; NOT SAVE !
	di			;da4b
	call recuadro_abajo		;da4c   ; El recuadro de las preguntas del principio
	ld d,00ah		;da4f
	ld e,018h		;da51
	call situa		;da53   ; Columna D y fila E, en letras de 8 x 8
	ld bc,0da62h		;da56
	ld (0c87bh),bc		;da59   ; primer puntero
	call escribe_calado		;da5d   ; El texto de C87B, sin tapar el fondo
	ei			;da60
	ret			;da61

; ----------------------------------------------------------------------
; DATOS texto_sin_grabar: NOT SAVE !
;   0xda62..0xda6d  (11 bytes)
DATA_texto_sin_grabar:
	defb 04eh,04fh,054h,020h,053h,041h,056h,045h,020h,021h,000h	; da62  NOT SAVE !.

; ======================================================================
; CODIGO 0xda6d..0xda81  (20 bytes)
; ======================================================================


rotulo_pulsa:		; HIT ANY KEY !
	di			;da6d
	ld d,00bh		;da6e
	ld e,018h		;da70
	call situa		;da72   ; Columna D y fila E, en letras de 8 x 8
	ld bc,0da81h		;da75
	ld (0c87bh),bc		;da78   ; primer puntero
	call escribe		;da7c   ; El texto de C87B, acabado en 0
	ei			;da7f
	ret			;da80

; ----------------------------------------------------------------------
; DATOS texto_pulsa: HIT ANY KEY !
;   0xda81..0xda8f  (14 bytes)
DATA_texto_pulsa:
	defb 048h,049h,054h,020h,041h,04eh,059h,020h,04bh,045h,059h,020h,021h,000h	; da81  HIT ANY KEY !.

; ======================================================================
; CODIGO 0xda8f..0xdab7  (40 bytes)
; ======================================================================


final_tren_a:		; A-Train was broken !
	di			;da8f
	call recuadro_final		;da90   ; El recuadro de los finales
	ld d,006h		;da93
	ld e,009h		;da95
	call situa		;da97   ; Columna D y fila E, en letras de 8 x 8
	ld bc,0dab7h		;da9a
	ld (0c87bh),bc		;da9d   ; primer puntero
	call escribe_calado		;daa1   ; El texto de C87B, sin tapar el fondo
	ld d,007h		;daa4
	ld e,00bh		;daa6
	call situa		;daa8   ; Columna D y fila E, en letras de 8 x 8
	ld bc,0d8e1h		;daab
	ld (0c87bh),bc		;daae   ; primer puntero
	call escribe_calado		;dab2   ; El texto de C87B, sin tapar el fondo
	ei			;dab5
	ret			;dab6

; ----------------------------------------------------------------------
; DATOS texto_tren_a: A-Train was broken !
;   0xdab7..0xdacc  (21 bytes)
DATA_texto_tren_a:
	defb 041h,02dh,054h,072h,061h,069h,06eh,020h,077h,061h,073h,020h,062h,072h,06fh,06bh	; dab7  A-Train was brok
	defb 065h,06eh,020h,021h,000h	; dac7

; ======================================================================
; CODIGO 0xdacc..0xdaf4  (40 bytes)
; ======================================================================


final_plazo:		; Time out! over a year.
	di			;dacc
	call recuadro_final		;dacd   ; El recuadro de los finales
	ld d,005h		;dad0
	ld e,009h		;dad2
	call situa		;dad4   ; Columna D y fila E, en letras de 8 x 8
	ld bc,0daf4h		;dad7
	ld (0c87bh),bc		;dada   ; primer puntero
	call escribe_calado		;dade   ; El texto de C87B, sin tapar el fondo
	ld d,007h		;dae1
	ld e,00bh		;dae3
	call situa		;dae5   ; Columna D y fila E, en letras de 8 x 8
	ld bc,0d8e1h		;dae8
	ld (0c87bh),bc		;daeb   ; primer puntero
	call escribe_calado		;daef   ; El texto de C87B, sin tapar el fondo
	ei			;daf2
	ret			;daf3

; ----------------------------------------------------------------------
; DATOS texto_plazo: Time out! over a year.
;   0xdaf4..0xdb0b  (23 bytes)
DATA_texto_plazo:
	defb 054h,069h,06dh,065h,020h,06fh,075h,074h,021h,020h,06fh,076h,065h,072h,020h,061h	; daf4  Time out! over a
	defb 020h,079h,065h,061h,072h,02eh,000h	; db04

; ======================================================================
; CODIGO 0xdb0b..0xdb33  (40 bytes)
; ======================================================================


final_dinero:		; No money !
	di			;db0b
	call recuadro_final		;db0c   ; El recuadro de los finales
	ld d,00bh		;db0f
	ld e,009h		;db11
	call situa		;db13   ; Columna D y fila E, en letras de 8 x 8
	ld bc,0db33h		;db16
	ld (0c87bh),bc		;db19   ; primer puntero
	call escribe_calado		;db1d   ; El texto de C87B, sin tapar el fondo
	ld d,007h		;db20
	ld e,00bh		;db22
	call situa		;db24   ; Columna D y fila E, en letras de 8 x 8
	ld bc,0d8e1h		;db27
	ld (0c87bh),bc		;db2a   ; primer puntero
	call escribe_calado		;db2e   ; El texto de C87B, sin tapar el fondo
	ei			;db31
	ret			;db32

; ----------------------------------------------------------------------
; DATOS texto_dinero: No money !
;   0xdb33..0xdb3e  (11 bytes)
DATA_texto_dinero:
	defb 04eh,06fh,020h,06dh,06fh,06eh,065h,079h,020h,021h,000h	; db33  No money !.

; ======================================================================
; CODIGO 0xdb3e..0xdb52  (20 bytes)
; ======================================================================


rotulo_ok:		; OK ? (Y-key)
	di			;db3e
	ld d,00ah		;db3f
	ld e,00eh		;db41
	call situa		;db43   ; Columna D y fila E, en letras de 8 x 8
	ld bc,0db52h		;db46
	ld (0c87bh),bc		;db49   ; primer puntero
	call escribe		;db4d   ; El texto de C87B, acabado en 0
	ei			;db50
	ret			;db51

; ----------------------------------------------------------------------
; DATOS texto_ok: OK ? (Y-key)
;   0xdb52..0xdb5f  (13 bytes)
DATA_texto_ok:
	defb 04fh,04bh,020h,03fh,020h,028h,059h,02dh,06bh,065h,079h,029h,000h	; db52  OK ? (Y-key).

; ======================================================================
; CODIGO 0xdb5f..0xdb76  (23 bytes)
; ======================================================================


pregunta_musica:		; THEME MUSIC (Y/N)
	di			;db5f
	call recuadro_abajo		;db60   ; El recuadro de las preguntas del principio
	ld d,007h		;db63
	ld e,018h		;db65
	call situa		;db67   ; Columna D y fila E, en letras de 8 x 8
	ld bc,0db76h		;db6a
	ld (0c87bh),bc		;db6d   ; primer puntero
	call escribe_calado		;db71   ; El texto de C87B, sin tapar el fondo
	ei			;db74
	ret			;db75

; ----------------------------------------------------------------------
; DATOS texto_musica: THEME MUSIC (Y/N)
;   0xdb76..0xdb88  (18 bytes)
DATA_texto_musica:
	defb 054h,048h,045h,04dh,045h,020h,04dh,055h,053h,049h,043h,020h,028h,059h,02fh,04eh	; db76  THEME MUSIC (Y/N
	defb 029h,000h	; db86

; ======================================================================
; CODIGO 0xdb88..0xdbd4  (76 bytes)
; ======================================================================


pinta_fotografia:		; La fotografia de la locomotora, de los bancos 6 y 7
	di			;db88
	call pon_cartucho		;db89   ; Pone a la vista el cartucho, con la RAM con pila en 0x8000
	ld a,006h		;db8c   ; el banco 6: la mitad de arriba y la paleta de grises
	ld (07000h),a		;db8e   ; el registro del banco de 0x8000
	call 08000h		;db91
	call pon_cartucho		;db94   ; Pone a la vista el cartucho, con la RAM con pila en 0x8000
	ld a,007h		;db97   ; el banco 7: la de abajo
	ld (07000h),a		;db99   ; el registro del banco de 0x8000
	call 08000h		;db9c
	call pon_cartucho		;db9f   ; Pone a la vista el cartucho, con la RAM con pila en 0x8000
	ld a,001h		;dba2
	ld (07000h),a		;dba4   ; el registro del banco de 0x8000
	jp pon_basic		;dba7   ; Las ranuras del BASIC
pinta_titulo:		; Borra y pinta el rotulo del banco 5
	di			;dbaa
	call borra_pagina		;dbab   ; Rellena de negro la pagina C8A4
	call pon_cartucho		;dbae   ; Pone a la vista el cartucho, con la RAM con pila en 0x8000
	ld a,005h		;dbb1   ; el banco 5: la paleta y el rotulo
	ld (07000h),a		;dbb3   ; el registro del banco de 0x8000
	call 08000h		;dbb6
	call 08003h		;dbb9
	call pon_cartucho		;dbbc   ; Pone a la vista el cartucho, con la RAM con pila en 0x8000
	ld a,001h		;dbbf
	ld (07000h),a		;dbc1   ; el registro del banco de 0x8000
	jp pon_basic		;dbc4   ; Las ranuras del BASIC
interrupciones_del_vdp:		; R#1 = 0x20: con interrupciones y la pantalla apagada
	di			;dbc7
	in a,(099h)		;dbc8   ; el registro de estado
	ld a,020h		;dbca
	out (099h),a		;dbcc
	ld a,081h		;dbce
	out (099h),a		;dbd0   ; R#1 = 32
	ei			;dbd2
	ret			;dbd3

; ----------------------------------------------------------------------
; DATOS relleno_C780: Relleno: lo que habia en la memoria al grabar la ROM;
;   tambien se copia
;   0xdbd4..0xdf00  (812 bytes)
DATA_relleno_C780:
	defb 0fbh,0c9h,0c9h,021h,0ffh,0ffh,07fh,06fh,057h,06bh,01eh,004h,0ffh,0f7h,07fh,0ffh	; dbd4  ...!...oWk......
	defb 0aah,0f9h,05ah,040h,0ffh,0ffh,0f7h,0ffh,08bh,0efh,0e7h,02ah,0ffh,0bfh,0ffh,0ffh	; dbe4  ..Z@.......*....
	defb 0cah,05dh,083h,039h,0ffh,0ffh,0feh,03fh,0aah,07bh,068h,030h,0ffh,0ffh,0ffh,0fbh	; dbf4  .].9...?.{h0....
	defb 0c7h,0f7h,064h,001h,0ffh,0ffh,0ffh,0cfh,0b4h,0bdh,066h,0a5h,0ffh,0ffh,0bfh,0ffh	; dc04  ..d.......f.....
	defb 0d6h,07ah,0f7h,030h,0ffh,0bfh,0fbh,0deh,09fh,07bh,039h,028h,0ffh,0ffh,0ffh,07fh	; dc14  .z.0.....{9(....
	defb 09fh,0bfh,048h,023h,0ffh,0ffh,0dfh,0d3h,0e5h,0f4h,02eh,011h,0ffh,0ffh,0bfh,0ffh	; dc24  ..H#............
	defb 09fh,0bdh,04eh,055h,0ffh,0ffh,0ffh,0ffh,0d7h,0deh,0b3h,086h,0ffh,07fh,0efh,0ffh	; dc34  ..NU............
	defb 07ah,09bh,06eh,029h,0ffh,09fh,0f7h,0ffh,0f2h,0c3h,0eah,091h,0ffh,0afh,0ffh,0ffh	; dc44  z.n)............
	defb 0ceh,07eh,08eh,06bh,0ffh,0ffh,0dfh,07fh,0bch,0ebh,0adh,02dh,0ffh,0dfh,0ffh,0efh	; dc54  .~.k.......-....
	defb 012h,036h,0a2h,041h,0ffh,06fh,0ffh,0feh,0fah,05ch,040h,0a2h,0ffh,0fdh,0bfh,0ffh	; dc64  .6.A.o...\@.....
	defb 01ch,0ffh,0a8h,0afh,0ffh,073h,0efh,07ah,076h,068h,027h,029h,0ffh,079h,01eh,074h	; dc74  .....s.zvh').y.t
	defb 008h,0ech,058h,088h,0ffh,0f0h,0ffh,052h,001h,049h,060h,0f8h,0ffh,0ffh,0d9h,085h	; dc84  ..X....R.I`.....
	defb 080h,042h,042h,002h,0ffh,0cfh,030h,000h,008h,080h,000h,06fh,0ffh,0b6h,0bfh,059h	; dc94  .BB...0....o...Y
	defb 002h,028h,000h,0c0h,0ffh,03fh,0ech,0c2h,000h,048h,090h,0fah,0ffh,075h,0feh,007h	; dca4  .(...?...H...u..
	defb 011h,008h,009h,060h,0ffh,0e3h,019h,009h,089h,010h,007h,0deh,0ffh,023h,03bh,026h	; dcb4  ...`.........#.&
	defb 0a1h,0c0h,011h,040h,0ffh,0dbh,0beh,0d4h,000h,000h,000h,0e4h,0ffh,039h,0bfh,000h	; dcc4  ...@.........9..
	defb 020h,06eh,081h,084h,0ffh,0e0h,017h,018h,000h,008h,081h,0edh,0ffh,09ch,0bfh,008h	; dcd4   n..............
	defb 008h,040h,03fh,048h,0ffh,02dh,017h,08eh,040h,0a8h,004h,0fdh,0ffh,0e7h,0d1h,08bh	; dce4  .@?H.-..@.......
	defb 040h,089h,0c0h,0ach,0ffh,091h,00fh,0f1h,000h,020h,082h,0feh,0ffh,079h,0b0h,0c0h	; dcf4  @........ ...y..
	defb 028h,084h,062h,080h,0ffh,0bdh,0c7h,061h,040h,090h,004h,0dah,0ffh,0ddh,086h,008h	; dd04  (.b....a@.......
	defb 008h,0c2h,003h,048h,0ffh,05fh,0f1h,079h,08ah,082h,0a8h,0ffh,0ffh,0b5h,0bfh,013h	; dd14  ...H._.y........
	defb 089h,0edh,020h,0c0h,0ffh,098h,069h,041h,000h,002h,000h,0f8h,0ffh,070h,0f5h,078h	; dd24  .. ...iA.....p.x
	defb 028h,034h,015h,0c9h,0ffh,0d7h,007h,00ch,000h,009h,080h,0fah,0ffh,0fdh,03fh,064h	; dd34  (4............?d
	defb 028h,030h,0a8h,080h,0ffh,0a4h,0bah,0b8h,083h,00ah,092h,0f8h,0ffh,05ch,0e7h,00fh	; dd44  (0...........\..
	defb 00ah,044h,001h,048h,0ffh,099h,039h,0eah,009h,001h,040h,0f7h,0ffh,0bdh,0a7h,022h	; dd54  .D.H..9...@...."
	defb 032h,049h,050h,0d8h,0ffh,08eh,0dfh,097h,080h,0a5h,040h,0f0h,0ffh,070h,0bdh,08eh	; dd64  2IP.......@..p..
	defb 008h,040h,000h,0c4h,0ffh,07bh,096h,083h,004h,001h,002h,0fah,0ffh,0dbh,07fh,0aeh	; dd74  .@...{..........
	defb 0ddh,0ffh,0feh,002h,0ffh,0bfh,047h,0ffh,0f5h,0f7h,08bh,002h,0ffh,0fbh,07fh,0f1h	; dd84  ......G.........
	defb 054h,0e7h,05bh,020h,0ffh,07fh,0ffh,0fbh,0e9h,0bah,05eh,088h,0ffh,0b7h,0fdh,0c7h	; dd94  T.[ ......^.....
	defb 027h,0e7h,0ddh,021h,0ffh,07fh,0efh,09dh,0e7h,06fh,0f5h,060h,0ffh,07fh,077h,0d9h	; dda4  '..!.....o.`..w.
	defb 03eh,0fch,0f7h,024h,0ffh,0ffh,0d7h,05fh,01dh,0dfh,07ch,000h,0ffh,0c7h,0fdh,0fch	; ddb4  >..$..._..|.....
	defb 0cfh,07fh,0f7h,020h,0ffh,0ddh,0ffh,0dfh,0b5h,0f6h,037h,051h,0ffh,077h,0fbh,07ah	; ddc4  ... ......7Q.w.z
	defb 0ffh,0ffh,09bh,014h,0ffh,0f5h,0f7h,0f7h,0b4h,0fbh,0f7h,002h,0ffh,02dh,0efh,0ffh	; ddd4  .............-..
	defb 0f5h,0fah,065h,0c0h,0ffh,0b3h,0fbh,0f7h,0e8h,057h,093h,019h,0ffh,0bfh,0fbh,0dfh	; dde4  ..e......W......
	defb 075h,0bah,09fh,0d0h,0ffh,074h,0ffh,0afh,0edh,0ddh,0dbh,000h,0ffh,0bfh,0ffh,0efh	; ddf4  u....t..........
	defb 0b1h,0d2h,086h,018h,0ffh,0deh,0f7h,07ah,083h,0ffh,0f7h,000h,0ffh,0a7h,0fdh,0e5h	; de04  .......z........
	defb 0f7h,0ebh,0e5h,0dch,0ffh,08fh,07fh,07fh,07ch,0ffh,07fh,080h,0ffh,0bbh,077h,097h	; de14  ........|.....w.
	defb 05eh,0d7h,0fdh,0deh,0ffh,037h,04fh,0deh,087h,0eeh,0ffh,010h,0ffh,0feh,03fh,0ffh	; de24  ^....7O.......?.
	defb 0e5h,07fh,03eh,019h,0ffh,0edh,0ffh,0bbh,04eh,0ech,03fh,018h,0ffh,0afh,0efh,0fdh	; de34  ..>.....N.?.....
	defb 03eh,0feh,0e6h,043h,0ffh,0bbh,06fh,0ebh,06fh,09dh,0abh,001h,0ffh,0dfh,09bh,05fh	; de44  >..C..o.o......_
	defb 0ceh,036h,077h,010h,0ffh,09fh,0edh,0b2h,0c8h,0bbh,0efh,029h,0ffh,0fdh,0dbh,0ffh	; de54  .6w........)....
	defb 0f4h,0afh,0cfh,02bh,0ffh,0ffh,0afh,09bh,0feh,0fdh,0f7h,008h,0ffh,0f7h,077h,07eh	; de64  ...+..........w~
	defb 0bdh,0bfh,07eh,089h,0ffh,0e7h,04eh,0dfh,07dh,078h,0feh,008h,0ffh,080h,082h,030h	; de74  ..~...N.}x.....0
	defb 025h,00eh,0a2h,084h,0ffh,023h,0cfh,03ah,002h,085h,000h,0ffh,0ffh,002h,0c3h,022h	; de84  %....#.:......."
	defb 0d0h,0c4h,004h,0dfh,0ffh,009h,0aeh,002h,088h,004h,030h,0dbh,0ffh,011h,00bh,04ch	; de94  ..........0....L
	defb 019h,020h,040h,0cfh,0ffh,016h,095h,000h,000h,080h,0d2h,0ffh,0ffh,084h,024h,04bh	; dea4  . @...........$K
	defb 018h,012h,070h,0ffh,0ffh,0adh,084h,002h,005h,0d2h,0a6h,0feh,0ffh,008h,04dh,021h	; deb4  ..p...........M!
	defb 008h,084h,082h,061h,0ffh,032h,062h,006h,058h,018h,027h,0afh,0ffh,008h,08ah,083h	; dec4  ...a.2b.X.'.....
	defb 001h,026h,0b0h,0d7h,0ffh,03bh,0d3h,045h,090h,008h,005h,0fdh,0ffh,03ah,0f4h,010h	; ded4  .&.....E.....:..
	defb 051h,00ch,000h,0d7h,0ffh,08ch,0dbh,008h,004h,020h,0deh,0fdh,0ffh,0c7h,0e5h,024h	; dee4  Q........ .....$
	defb 09ah,041h,058h,0efh,0ffh,0eah,025h,0e0h,002h,0c0h,0a6h,0fdh	; def4  .AX...%.....

;#### TROZO b04
; ==========================================================================
; b04 - el resto del banco
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x09780


; ----------------------------------------------------------------------
; DATOS relleno_banco_4: Relleno: lo que habia en la memoria al grabar la ROM.
;   El codigo de 0xC780 acaba en 0x9453
;   0x9780..0xc000  (10368 bytes)
DATA_relleno_banco_4:
	defb 0ffh,0d9h,083h,00ah,044h,080h,010h,0dch,0ffh,000h,0ceh,04eh,000h,0a5h,021h,0f7h,0ffh,0f3h,087h,048h,004h,000h,000h,0ffh,0ffh,032h,0a7h,064h,042h,001h,08ah,075h	; 9780  ....D......N..!....H.....2.dB..u
	defb 0ffh,096h,0a4h,001h,093h,001h,001h,0f8h,0ffh,015h,007h,086h,001h,0c1h,032h,0ffh,0ffh,0c8h,04fh,000h,024h,0b5h,000h,0e7h,0ffh,093h,048h,000h,0b0h,064h,058h,0ffh	; 97a0  ..............2...O.$.....H..dX.
	defb 0ffh,002h,002h,000h,005h,0a0h,00ch,0c4h,0ffh,00bh,02dh,0e0h,01ah,0b6h,011h,0cfh,0ffh,098h,098h,008h,000h,022h,088h,0efh,0ffh,0a6h,0b9h,089h,000h,005h,087h,0fdh	; 97c0  ..........-.........."..........
	defb 0ffh,0bch,0f9h,020h,014h,0d2h,014h,047h,0ffh,0a2h,0c3h,090h,098h,000h,001h,0ffh,0ffh,044h,007h,00ah,09ch,05ch,028h,0d4h,0ffh,08dh,059h,032h,010h,0d0h,088h,0ffh	; 97e0  ... ...G.........D...\(...Y2....
	defb 000h,0ffh,0feh,0ffh,06ah,013h,0f6h,0ffh,000h,0f7h,0ffh,0feh,06fh,063h,07bh,0ffh,000h,0ffh,0ffh,0ffh,059h,0e2h,07fh,0ffh,000h,0fdh,07ch,0ffh,097h,0fdh,056h,0ffh	; 9800  ....j.......oc{.....Y.....|...V.
	defb 000h,0ffh,0f7h,0f9h,073h,0f5h,0dbh,0ffh,000h,0bfh,03dh,0ffh,0eah,077h,0dfh,0ffh,000h,06fh,0ffh,0ffh,0f9h,03eh,099h,0ffh,000h,0ffh,0ffh,0ffh,03fh,0efh,0b6h,0ffh	; 9820  ....s.....=..w...o...>......?...
	defb 000h,0ffh,0b7h,0ffh,0d7h,09eh,098h,0ffh,000h,0feh,0ffh,0dfh,0cfh,0fah,076h,0ffh,000h,0e7h,077h,0fdh,0a3h,012h,0f1h,0ffh,000h,0fdh,0b5h,0dbh,03ch,067h,0adh,0ffh	; 9840  ..............v...w.........<g..
	defb 000h,0dfh,0ffh,0feh,057h,071h,0f6h,0ffh,000h,07bh,0f6h,0ffh,0a5h,0d7h,0bch,0ffh,000h,0ffh,0ffh,0f1h,03fh,0cfh,037h,0ffh,000h,07fh,0e7h,0ffh,03bh,077h,0feh,0ffh	; 9860  ....Wq...{..........?.7......w..
	defb 000h,0ddh,0f7h,0fdh,0b3h,0dbh,0f7h,0ffh,000h,07fh,05dh,0bah,027h,0f7h,0d6h,0ffh,000h,0ffh,0ffh,03fh,0d7h,017h,0d8h,0ffh,000h,0efh,07eh,0f7h,05bh,0dfh,034h,0ffh	; 9880  ..........].'......?......~.[.4.
	defb 000h,0ffh,07fh,0bfh,07dh,0adh,0a9h,0ffh,000h,07fh,0ddh,0fdh,075h,0ffh,0fah,0ffh,000h,0ffh,0feh,0fdh,08fh,027h,0afh,0ffh,080h,0bfh,0bfh,07fh,0beh,05bh,02eh,0ffh	; 98a0  ....}.......u........'.......[..
	defb 000h,0ffh,0ffh,0ddh,00dh,0fbh,0edh,0ffh,000h,0ffh,0ffh,0fbh,0b2h,01eh,0fdh,0ffh,000h,0dfh,0feh,0fdh,0dbh,0ffh,0ffh,0ffh,000h,039h,0d7h,0ffh,05bh,077h,0fdh,0ffh	; 98c0  .........................9..[w..
	defb 000h,0ffh,0feh,0afh,0b7h,0e6h,035h,0ffh,000h,0ebh,0ffh,0ffh,06dh,0efh,0deh,0ffh,000h,0feh,0feh,0ffh,0f3h,09bh,0cfh,0ffh,000h,0e5h,0bfh,07fh,07eh,0ffh,0c3h,0ffh	; 98e0  ......5.....m...............~...
	defb 0ffh,0aah,07fh,066h,043h,000h,00dh,07eh,0ffh,0adh,0b4h,0aeh,0b0h,00ah,090h,0ffh,0ffh,020h,04eh,0a8h,028h,008h,000h,0ffh,0ffh,0e3h,006h,05ch,004h,091h,000h,0ffh	; 9900  ...fC..~......... N.(......\....
	defb 0ffh,0a4h,0e5h,00dh,002h,020h,004h,0ffh,0ffh,032h,036h,023h,000h,008h,061h,0ffh,0ffh,0b1h,0a6h,073h,050h,000h,030h,0ffh,0ffh,031h,076h,072h,001h,000h,0c1h,0ffh	; 9920  ..... ...26#..a....sP.0..1vr....
	defb 0ffh,08dh,07fh,0b6h,088h,002h,0e4h,0f7h,0ffh,0d4h,026h,0b0h,000h,031h,028h,0ffh,0ffh,0adh,035h,0d4h,080h,009h,000h,0ffh,0ffh,015h,026h,00ch,029h,00bh,030h,0ffh	; 9940  ..........&..1(...5.......&.).0.
	defb 0ffh,080h,014h,002h,078h,013h,082h,0ffh,0ffh,02ah,026h,094h,010h,012h,0b8h,0ffh,0ffh,048h,0adh,009h,080h,00ah,035h,0ffh,0ffh,061h,064h,0ech,002h,000h,041h,0ffh	; 9960  ....x....*&......H....5..ad...A.
	defb 0ffh,000h,0a6h,0a8h,010h,000h,000h,0ffh,0ffh,04ah,064h,048h,060h,000h,045h,0ffh,0ffh,061h,087h,00ch,01ah,045h,089h,0ffh,0ffh,003h,0b4h,087h,000h,070h,013h,0ffh	; 9980  .........JdH`.E..a...E.......p..
	defb 0ffh,0c8h,0f7h,050h,042h,008h,043h,0f6h,0ffh,0e3h,035h,0b8h,085h,009h,00ch,0ffh,0ffh,0aeh,054h,0bfh,078h,003h,059h,0ffh,0ffh,069h,054h,020h,081h,001h,082h,0ffh	; 99a0  ...PB.C...5.......T.x.Y..iT ....
	defb 0ffh,014h,0c6h,01fh,0b2h,042h,040h,0feh,0ffh,052h,007h,06ah,000h,013h,030h,0ffh,0ffh,082h,046h,018h,000h,058h,082h,0ffh,0ffh,034h,047h,041h,000h,00bh,018h,0ffh	; 99c0  .....B@..R.j..0...F..X...4GA....
	defb 0ffh,00ah,057h,007h,0b4h,0c8h,019h,0f7h,0ffh,05dh,0bfh,0a5h,011h,0c2h,021h,0ffh,0ffh,001h,0b7h,06ch,038h,029h,092h,0ffh,0ffh,037h,0a5h,0c5h,011h,019h,01ch,0ffh	; 99e0  ..W......]....!....l8)...7......
	defb 000h,0ffh,0ffh,0efh,0fbh,0ebh,09dh,0ffh,000h,0dfh,0ffh,0dfh,0d6h,0c5h,0eah,0ffh,000h,0ffh,0bdh,0ffh,051h,0dfh,0bfh,0ffh,000h,0afh,0fah,00fh,043h,04eh,03eh,0ffh	; 9a00  ....................Q.......CN>.
	defb 000h,0ffh,0eeh,09fh,0fdh,0dfh,0ffh,0ffh,000h,0bfh,0b7h,0dfh,0eah,07fh,0fbh,0ffh,000h,0b7h,05eh,0bfh,0c0h,0f8h,073h,0ffh,000h,0f7h,05dh,07fh,0f0h,03bh,07fh,0ffh	; 9a20  ..................^...s...].....
	defb 000h,0fbh,0deh,00fh,063h,07bh,0ffh,0ffh,000h,05fh,0f7h,0ffh,057h,017h,07fh,0ffh,000h,0dfh,0efh,0ffh,0eeh,0aeh,07fh,0ffh,000h,08fh,055h,097h,04fh,0dfh,0deh,0ffh	; 9a40  ....c{..._..W.............U.O...
	defb 000h,067h,0ffh,0feh,0b6h,0f5h,0fbh,0ffh,000h,0dfh,0fbh,0fbh,0f4h,0efh,053h,0ffh,000h,0fbh,0ffh,0f9h,0e7h,0ffh,0ach,0ffh,000h,0feh,075h,0ffh,062h,0fbh,0bbh,0ffh	; 9a60  .g............S...........u.b...
	defb 000h,0c7h,0ffh,0dfh,049h,03dh,07bh,0ffh,000h,0ffh,0e7h,07bh,04eh,0f6h,0fbh,0ffh,000h,0feh,095h,0ffh,0ech,07fh,03fh,0ffh,000h,0bch,09fh,097h,03ch,05eh,0bfh,0ffh	; 9a80  ....I={....{N.........?.....<^..
	defb 000h,0b7h,0fdh,0bfh,07dh,03fh,0dbh,0ffh,000h,0f7h,03bh,04fh,0cdh,034h,0b9h,0ffh,000h,0f7h,0feh,0fbh,070h,0dbh,0b2h,0ffh,000h,0efh,0ffh,07dh,0f7h,06bh,04bh,0ffh	; 9aa0  ....}?.....O.4......p......}.kK.
	defb 000h,0feh,0fdh,0e3h,0dch,06ch,0beh,0ffh,000h,07fh,0ffh,0f9h,0cfh,00dh,0ffh,0ffh,000h,0ffh,0f5h,0ffh,0fdh,0cdh,0ffh,0ffh,000h,0bfh,0feh,0ffh,0f4h,06fh,05bh,0ffh	; 9ac0  .....l.......................o[.
	defb 000h,07eh,0f5h,0dfh,065h,0feh,07ch,0ffh,000h,0fdh,03bh,0f7h,069h,07fh,0f5h,0ffh,000h,0f7h,0fah,0dfh,0beh,0f9h,017h,0ffh,000h,0fbh,07dh,0cfh,0cdh,0bbh,0ffh,0ffh	; 9ae0  .~..e.|.....i.............}.....
	defb 0ffh,028h,048h,012h,010h,040h,009h,0ffh,0ffh,030h,059h,0c4h,008h,028h,0a1h,0ffh,0ffh,005h,040h,088h,0c0h,00dh,006h,0ffh,0ffh,093h,0ach,008h,03ch,008h,0bdh,0ffh	; 9b00  .(H..@...0Y..(....@.........<...
	defb 0ffh,090h,0bdh,000h,0c4h,0c0h,0f8h,0ffh,0ffh,014h,0aeh,00ch,040h,060h,04ch,0ffh,0ffh,011h,083h,008h,091h,091h,000h,0ffh,0ffh,004h,000h,00ch,022h,006h,0d2h,0ffh	; 9b20  ............@`L............."...
	defb 000h,000h,048h,000h,000h,000h,040h,0ffh,0ffh,020h,058h,0c3h,0c2h,0a4h,088h,0ffh,0ffh,0e8h,0a6h,012h,040h,000h,004h,0ffh,0ffh,080h,068h,001h,000h,000h,083h,0ffh	; 9b40  ..H...@.. X.........@.....h.....
	defb 0ffh,045h,029h,088h,000h,091h,08ah,0ffh,0ffh,054h,040h,091h,010h,00fh,028h,0ffh,0ffh,044h,049h,000h,0c0h,003h,0c8h,0ffh,0ffh,000h,00ah,099h,0d1h,0e2h,025h,0ffh	; 9b60  .E)......T@...(..DI...........%.
	defb 0ffh,000h,0f8h,002h,020h,084h,036h,0ffh,0ffh,001h,0a2h,040h,038h,006h,04ch,0ffh,0ffh,0ach,069h,020h,000h,019h,088h,0ffh,0ffh,09dh,03bh,010h,0b0h,0ebh,048h,0ffh	; 9b80  .... .6....@8.L...i ..........H.
	defb 0ffh,001h,0d4h,009h,008h,0c4h,020h,0ffh,0ffh,041h,08eh,003h,044h,0abh,092h,0ffh,0ffh,071h,055h,012h,084h,001h,034h,0ffh,0ffh,006h,00ah,08ah,008h,092h,081h,0ffh	; 9ba0  ...... ..A..D....qU...4.........
	defb 0ffh,032h,0c7h,008h,049h,094h,0b0h,0ffh,0ffh,061h,051h,04ah,004h,01ch,019h,0ffh,0ffh,016h,0b3h,040h,060h,0c9h,062h,0ffh,0ffh,0a0h,098h,060h,010h,001h,090h,0ffh	; 9bc0  .2..I....aQJ.......@`.b....`....
	defb 0ffh,016h,058h,075h,034h,014h,00eh,0ffh,0ffh,080h,099h,06bh,042h,0e0h,003h,0ffh,0ffh,040h,06ah,089h,06ah,080h,030h,0ffh,07fh,0c4h,0c8h,0c8h,04ah,0e0h,0efh,0ffh	; 9be0  ..Xu4......kB....@j.j.0.....J...
	defb 000h,0feh,0bfh,07fh,0fah,0ffh,0c6h,0ffh,000h,07dh,0ffh,0feh,0bbh,0fch,0ach,0ffh,000h,0ffh,0ffh,06fh,0f6h,05fh,0feh,0ffh,000h,0fbh,0dfh,0dfh,08dh,0fdh,0bah,0ffh	; 9c00  .........}.........o._..........
	defb 000h,03fh,0dch,0ffh,0fch,064h,0d6h,0ffh,000h,0e7h,0ffh,0fbh,0fdh,0ceh,0ceh,0ffh,000h,0feh,0ffh,0efh,0e8h,079h,0bfh,0ffh,000h,0efh,0b7h,0dfh,0fch,0f0h,03eh,0ffh	; 9c20  .?...d...............y........>.
	defb 000h,0ffh,0feh,0ffh,0edh,03ch,05bh,07fh,000h,05fh,07fh,0efh,04fh,0eeh,0cah,07fh,000h,0ffh,07fh,0beh,05bh,0d9h,09eh,0ffh,000h,0feh,0ffh,07fh,0eah,0bbh,021h,07fh	; 9c40  .....<[.._..O.......[.........!.
	defb 000h,0ffh,07fh,0bbh,038h,07dh,0bfh,0ffh,000h,0b7h,0ffh,0ffh,079h,08eh,079h,0ffh,000h,03fh,0beh,0dfh,039h,0efh,0fch,0ffh,000h,0feh,07dh,0feh,0f5h,0afh,024h,0ffh	; 9c60  ....8}......y.y..?..9.....}...$.
	defb 000h,04bh,07fh,0feh,03eh,0ffh,0bdh,0ffh,000h,0f7h,0ffh,0bfh,0deh,0fch,0dbh,0ffh,000h,0d3h,0fbh,0ffh,06eh,0eeh,055h,0ffh,000h,0bfh,06fh,0e7h,0f3h,09dh,0f8h,0ffh	; 9c80  .K..>...............n.U...o.....
	defb 000h,0ffh,0ffh,0dfh,05fh,0ffh,0fch,07fh,000h,0dfh,0ffh,07dh,0b7h,0fbh,0dfh,0ffh,000h,0ffh,0bfh,0efh,0efh,01ch,0d9h,0ffh,000h,07bh,05fh,0fdh,066h,0fdh,05dh,07fh	; 9ca0  ...._......}.............{_.f.].
	defb 000h,0efh,0dfh,0b7h,01fh,0bfh,0adh,0ffh,000h,0afh,0dfh,06fh,0ceh,06bh,0edh,0ffh,000h,0ffh,0fah,0ffh,0c1h,0cfh,096h,0ffh,000h,0fbh,0ffh,0bfh,064h,0bbh,0bfh,0ffh	; 9cc0  ...........o.k..............d...
	defb 000h,0ffh,0fdh,0e7h,067h,0fdh,0d6h,0ffh,000h,0bfh,0feh,07fh,005h,0d9h,0ffh,0ffh,000h,0feh,0fbh,0ffh,069h,0eeh,0ffh,0ffh,000h,0ffh,07dh,0ffh,0f6h,0fbh,0dfh,0ffh	; 9ce0  ....g...............i.....}.....
	defb 0ffh,000h,0d0h,018h,004h,008h,011h,014h,0ffh,06fh,0d9h,0c1h,004h,060h,011h,0dfh,0ffh,06bh,077h,026h,015h,06fh,0b0h,0ffh,0ffh,0eah,0d8h,000h,06bh,038h,080h,0ffh	; 9d00  .........o...`...kw&.o......k8..
	defb 0ffh,027h,0bdh,014h,00ch,000h,084h,0dch,0ffh,0ffh,0ceh,098h,022h,0cdh,001h,0ffh,0ffh,0ceh,027h,040h,002h,008h,000h,0efh,0ffh,06ah,000h,041h,043h,020h,0a0h,0ffh	; 9d20  .'..........".....'@.....j.AC ..
	defb 0ffh,094h,0a6h,024h,0b0h,010h,00ah,09dh,0ffh,026h,0e4h,004h,000h,0bch,004h,0dfh,0ffh,062h,07eh,029h,094h,002h,00ah,0dfh,0ffh,012h,014h,0c4h,011h,004h,051h,0ffh	; 9d40  ...$.....&.......b~)..........Q.
	defb 0ffh,067h,0c5h,000h,00ah,0d8h,040h,0edh,0ffh,08eh,00fh,008h,088h,031h,04ah,0ffh,0ffh,012h,04fh,010h,080h,040h,000h,05fh,0ffh,085h,01ah,000h,000h,050h,030h,0ffh	; 9d60  .g....@......1J...O..@._.....P0.
	defb 0ffh,0a4h,0b3h,027h,0a0h,080h,011h,0ddh,0ffh,049h,0b5h,04eh,032h,0c4h,0c1h,0dfh,0ffh,0a7h,03bh,088h,042h,0c8h,0a0h,0feh,0ffh,0b3h,04ah,089h,000h,00ch,000h,0ffh	; 9d80  ...'.....I.N2.......B.....J.....
	defb 0ffh,053h,01fh,084h,003h,025h,088h,060h,0ffh,042h,072h,042h,0b4h,028h,020h,0ffh,0ffh,026h,096h,090h,010h,004h,004h,0ffh,0ffh,079h,02dh,004h,0d1h,0a5h,000h,0ffh	; 9da0  .S...%.`.BrB.( ..&.......y-.....
	defb 0ffh,022h,088h,011h,000h,000h,022h,064h,0ffh,091h,009h,04ch,0cah,093h,008h,0cfh,0ffh,0ceh,09bh,082h,081h,08bh,010h,06eh,0ffh,087h,07fh,003h,080h,02ch,010h,0ffh	; 9dc0  ."...."d...L...........n.....,..
	defb 0ffh,02ah,080h,000h,080h,014h,094h,07dh,0ffh,0a1h,099h,0b0h,020h,07ah,022h,0ffh,0ffh,0ach,034h,085h,009h,0a5h,012h,0ffh,0ffh,093h,068h,040h,042h,001h,000h,07fh	; 9de0  .*.....}.... z"...4.......h@B...
	defb 000h,0ffh,0cfh,0f7h,03fh,0dbh,056h,0ffh,000h,0c0h,0efh,07bh,03ch,0b5h,0ddh,07fh,000h,0f9h,0bfh,0feh,09fh,06fh,02fh,0ffh,000h,0feh,0d5h,0dch,0f7h,09eh,0d7h,0ffh	; 9e00  ....?.V....{<........o/.........
	defb 000h,0bfh,0ffh,08fh,0f8h,0bdh,0ddh,0ffh,000h,0d7h,09dh,0deh,09dh,0ffh,0deh,0ffh,000h,02fh,066h,0fdh,05dh,0ffh,0fdh,07fh,000h,0ffh,0a5h,0deh,09fh,0edh,0ebh,0ffh	; 9e20  ................./f.]...........
	defb 000h,03fh,0bdh,08bh,0edh,07fh,05eh,0ffh,000h,0bbh,07fh,0fbh,0c4h,07bh,03eh,07fh,000h,0fdh,0ffh,059h,05fh,0fbh,02eh,0ffh,000h,0ffh,017h,0fdh,0bdh,0f8h,023h,0ffh	; 9e40  .?....^......{>....Y_.........#.
	defb 000h,02fh,0feh,03fh,05eh,0cfh,0aeh,07fh,000h,0f1h,06fh,0fdh,0f9h,09fh,03ch,0ffh,000h,03dh,07fh,0cfh,0ebh,0bfh,0f7h,0ffh,000h,0cfh,0bbh,0abh,0b2h,0f7h,07fh,07fh	; 9e60  ./.?^.....o...<..=..............
	defb 000h,07fh,077h,0ffh,0b9h,0f5h,0fdh,0ffh,000h,0dbh,0ebh,075h,07dh,0f7h,0ebh,0ffh,000h,0b7h,00fh,0beh,09dh,0b4h,037h,0ffh,000h,07dh,0feh,038h,08fh,0d7h,0cdh,0ffh	; 9e80  ..w........u}.........7..}.8....
	defb 000h,05bh,0bfh,0d7h,08ah,077h,0deh,07fh,000h,0bfh,02fh,067h,074h,0ceh,0f7h,0ffh,000h,02ch,0e6h,0f5h,0ech,0ffh,0e8h,07fh,004h,0b7h,09eh,0afh,09fh,0cfh,036h,0ffh	; 9ea0  .[...w..../gt....,............6.
	defb 000h,06dh,0e7h,055h,0fbh,0ffh,07fh,0ffh,000h,0feh,0edh,079h,0bfh,0feh,0e7h,0ffh,010h,0b2h,0cfh,03fh,0c0h,0eeh,0edh,0ffh,000h,01eh,06eh,095h,0f6h,0ffh,0ddh,07fh	; 9ec0  .m.U.......y.......?......n.....
	defb 000h,0f8h,0ffh,0ffh,0e7h,0ffh,0b2h,07fh,000h,0abh,03dh,0ebh,03fh,0f7h,0deh,0ffh,000h,0fch,0efh,0ffh,027h,0fdh,0bfh,0ffh,000h,0f7h,06fh,0d6h,0ffh,0efh,0eeh,0ffh	; 9ee0  ..........=.?.......'.....o.....
	defb 0ffh,004h,0c1h,010h,008h,019h,004h,0ffh,0ffh,0a4h,08dh,010h,060h,082h,05eh,0ffh,0ffh,091h,0c0h,004h,000h,000h,02ah,0ffh,0ffh,011h,0c6h,000h,08eh,0abh,040h,07fh	; 9f00  ............`.^.......*.......@.
	defb 0ffh,048h,044h,034h,0e0h,0c4h,008h,0ffh,0ffh,032h,0fbh,068h,020h,050h,002h,07fh,0ffh,0dah,062h,01ch,001h,0e0h,06fh,0ffh,0ffh,020h,0c2h,044h,022h,0aah,000h,0ffh	; 9f20  .HD4.....2.h P....b...o.. .D"...
	defb 07fh,000h,000h,008h,000h,0ffh,000h,089h,0ffh,020h,03ch,001h,034h,0c0h,028h,0ffh,0ffh,06eh,0cdh,000h,022h,0d4h,02ch,07fh,0ffh,089h,02ch,000h,030h,050h,001h,0ffh	; 9f40  ......... <.4.(..n..".,...,.0P..
	defb 0ffh,086h,002h,024h,031h,0a1h,040h,0ffh,0ffh,098h,0cdh,0cah,0c2h,050h,012h,0ffh,0ffh,066h,0e3h,000h,050h,0e3h,003h,07fh,0ffh,000h,072h,000h,0a2h,022h,093h,0ffh	; 9f60  ...$1.@......P...f..P.....r.."..
	defb 0ffh,093h,0c0h,000h,040h,004h,002h,0ffh,0ffh,048h,0c8h,0a0h,092h,020h,04ah,07fh,0ffh,000h,086h,0a2h,041h,000h,0b5h,0ffh,0ffh,098h,024h,080h,082h,06fh,01bh,0ffh	; 9f80  ....@....H... J.....A.....$..o..
	defb 0ffh,030h,091h,002h,002h,0d4h,01ah,0feh,0ffh,04ch,077h,040h,00fh,088h,0d0h,07fh,0ffh,010h,080h,014h,084h,000h,004h,0ffh,0ffh,0f9h,0c4h,008h,08bh,068h,0f1h,0ffh	; 9fa0  .0.......Lw@.................h..
	defb 0ffh,0d0h,019h,019h,004h,000h,088h,07fh,0ffh,003h,04ch,061h,089h,0e7h,011h,0ffh,0ffh,04bh,038h,001h,020h,020h,0dch,0ffh,0ffh,0a4h,078h,051h,064h,0c1h,001h,07fh	; 9fc0  ..........La.....K8.  ....xQd...
	defb 0ffh,01eh,06ch,00ch,01ah,000h,043h,0ffh,0ffh,0cfh,08ah,0a2h,021h,0c4h,082h,07fh,0ffh,010h,04ah,085h,095h,029h,010h,0ffh,07dh,081h,040h,0b0h,0e2h,073h,001h,0ffh	; 9fe0  ..l...C.....!.....J..)..}.@..s..
	defb 0feh,0ffh,0dfh,0ffh,038h,0fbh,0bdh,066h,0feh,0ffh,0ffh,0bfh,084h,0c5h,0e6h,066h,0feh,0ffh,0ffh,0ffh,06fh,0beh,0aah,0d6h,0feh,0ffh,0ffh,0ffh,00ah,0deh,056h,0d4h	; a000  ....8..f.......f....o.........V.
	defb 0feh,0ffh,0ffh,0ffh,0d0h,0deh,0ffh,006h,0ffh,0efh,0ffh,0ffh,074h,0e9h,0fah,056h,0feh,0ffh,0ffh,0ffh,06fh,0d3h,0fbh,09fh,0feh,07dh,0ffh,0ddh,01ah,0f5h,076h,067h	; a020  ............t..V....o....}....vg
	defb 0beh,0ffh,0ffh,07bh,0eeh,0fah,04dh,034h,0feh,0dfh,0efh,0fdh,0f6h,0dfh,0edh,0b4h,0feh,0ffh,0ffh,0ffh,086h,03bh,03fh,006h,0feh,0feh,0bfh,0ffh,02fh,0edh,0bch,02dh	; a040  ...{..M4..............?...../..-
	defb 0feh,0ffh,0e8h,0ffh,057h,0bfh,07eh,086h,0feh,0ffh,0ffh,0ffh,06fh,0f3h,0f0h,05dh,0feh,0ffh,0fdh,0ffh,027h,0f6h,0f6h,0deh,0feh,0ffh,07fh,0f7h,065h,059h,0efh,0bah	; a060  ....W.~.....o..]....'.......eY..
	defb 0feh,0ffh,0ffh,0ffh,075h,0cdh,0f0h,056h,0feh,0f7h,0fdh,0bfh,053h,0a4h,0feh,0aeh,0ffh,0ffh,0f7h,0ffh,0e3h,087h,01fh,006h,0feh,0ffh,0ffh,0fdh,00bh,068h,025h,007h	; a080  ....u..V....S................h%.
	defb 0feh,0ffh,0ffh,0fdh,0f5h,093h,059h,00eh,0feh,0ffh,0bfh,0ffh,02bh,0bfh,0beh,09fh,0feh,0f7h,07dh,0ffh,0e1h,07eh,0f9h,02dh,0feh,0ffh,0feh,0ffh,033h,0c8h,089h,03ch	; a0a0  ......Y.....+.....}..~.-....3..<
	defb 0feh,0fbh,0beh,0ffh,06eh,0a8h,02fh,020h,0feh,0ffh,0eeh,0fbh,0efh,0a7h,0f7h,036h,0feh,07fh,0f7h,0ffh,0e0h,0ffh,0ffh,02eh,0feh,0ffh,0ffh,0dfh,001h,0cch,0dfh,0deh	; a0c0  ....n./ .......6................
	defb 0bah,0dah,0ffh,0ffh,03ch,03ah,0b0h,077h,0feh,0ffh,0ffh,0ffh,0dah,0beh,01bh,05bh,0feh,0ffh,0bdh,0ffh,078h,0fdh,0eah,013h,0feh,0feh,0ffh,0feh,085h,0cch,0b9h,02dh	; a0e0  ....<:.w.......[....x..........-
	defb 0ffh,00dh,067h,012h,0c0h,040h,005h,0b7h,0ffh,0a2h,0b6h,006h,0a4h,043h,060h,0ffh,0ffh,034h,02dh,096h,002h,008h,008h,0ffh,0ffh,05fh,07fh,07fh,000h,048h,042h,0ffh	; a100  ..g..@.......C`..4-......_...HB.
	defb 0ffh,006h,045h,07dh,044h,084h,020h,0ech,0ffh,0c4h,0c6h,0d4h,000h,027h,021h,0ffh,0ffh,0d9h,0c5h,054h,018h,001h,003h,0ffh,0ffh,07ah,06fh,0a9h,000h,0a9h,0eeh,0ffh	; a120  ..E}D. ......'!....T.....zo.....
	defb 0ffh,0a5h,039h,037h,000h,022h,003h,07bh,0ffh,0fdh,026h,0a9h,00ah,040h,067h,0ffh,0ffh,0d1h,0dfh,00ah,0e0h,070h,0c0h,0ceh,0ffh,08dh,0cfh,021h,000h,081h,000h,0ffh	; a140  ..97.".{..&..@g......p.....!....
	defb 0ffh,07fh,0bfh,094h,009h,098h,000h,0aeh,0ffh,0c9h,0a7h,0dch,004h,080h,081h,0ffh,0ffh,0f9h,0beh,021h,086h,00dh,023h,0efh,0ffh,0edh,0bdh,038h,003h,040h,001h,0ffh	; a160  ...................!..#....8.@..
	defb 0ffh,00ch,0cdh,0aeh,000h,0d0h,002h,0cch,0ffh,0fah,0d7h,0bah,006h,082h,003h,0bfh,0ffh,03ch,0f6h,0fdh,060h,0bah,028h,0feh,0ffh,0abh,0f3h,012h,001h,002h,012h,0fdh	; a180  .................<..`.(.........
	defb 0ffh,023h,067h,027h,0a8h,0c9h,02ah,06ch,0ffh,094h,0beh,068h,004h,090h,008h,0ffh,0ffh,009h,03fh,062h,000h,000h,020h,0beh,0ffh,0e4h,0a2h,0fah,080h,018h,000h,0ffh	; a1a0  .#g'..*l...h......?b.. .........
	defb 0ffh,0f6h,0beh,003h,080h,08ah,000h,07dh,0ffh,099h,0ddh,0d0h,010h,020h,020h,0ffh,0ffh,0bfh,079h,0fdh,002h,054h,034h,0bfh,0ffh,0c3h,09dh,0a7h,000h,012h,000h,0ffh	; a1c0  .......}.....  ...y..T4.........
	defb 0ffh,04ch,02fh,064h,080h,022h,082h,0ffh,0ffh,02eh,00ch,07dh,000h,005h,000h,0ffh,0ffh,02bh,00fh,0e9h,022h,001h,090h,0ffh,0ffh,0e2h,043h,035h,000h,030h,000h,0ffh	; a1e0  .L/d.".....}.....+..".....C5.0..
	defb 0feh,0feh,0bfh,0ffh,0afh,0d7h,06bh,031h,0ffh,0bfh,0f5h,0ffh,07dh,0fbh,0f5h,067h,0feh,0ffh,0ffh,0ffh,0aah,07bh,0fbh,079h,0feh,07fh,07fh,0ffh,06bh,0dbh,07fh,008h	; a200  ......k1....}..g.....{.y....k...
	defb 0ffh,0f5h,07bh,0ffh,02fh,0ddh,077h,050h,0feh,0f7h,0efh,07fh,027h,0d3h,072h,0c7h,0ffh,0ffh,0b7h,0ebh,0b7h,0dbh,0ffh,0d0h,0feh,0feh,0f3h,07fh,0f7h,0feh,077h,0d3h	; a220  ..{./.wP....'.r...............w.
	defb 0feh,0f6h,0dfh,0f7h,091h,0ddh,0fdh,06dh,0feh,0e6h,03fh,0ffh,0e9h,073h,0d2h,0e1h,0feh,0ffh,0ffh,0ffh,0feh,01eh,0eeh,097h,0feh,0efh,0ffh,07fh,0bbh,09fh,0fdh,012h	; a240  .......m..?..s..................
	defb 0feh,0ffh,0ffh,075h,0e9h,0a1h,01fh,010h,0feh,0f5h,01fh,0ffh,0d0h,0e3h,0f3h,0e1h,0feh,0fbh,0ffh,0ffh,086h,05ah,0e5h,056h,0feh,0ffh,07fh,0ffh,0b5h,037h,0e4h,087h	; a260  ...u.................Z.V.....7..
	defb 0ffh,0ffh,03dh,0bfh,0deh,04fh,0b3h,02ah,0feh,0abh,07fh,0cfh,01dh,09eh,09eh,0cbh,0feh,0feh,03fh,0feh,0a9h,0dfh,0bbh,097h,0feh,0f7h,0ffh,0efh,094h,0dfh,0fdh,05bh	; a280  ..=..O.*..........?............[
	defb 0ffh,0f7h,0fbh,0dfh,0aah,077h,0f3h,00fh,0feh,0ffh,0dfh,0ffh,09ah,095h,0dfh,033h,0ffh,0d6h,0f9h,0efh,0f3h,04fh,07fh,044h,0feh,0e7h,0ffh,0fbh,09eh,0c7h,0b5h,028h	; a2a0  .....w.........3.....O.D.......(
	defb 0feh,0ffh,07fh,0fdh,06ch,05fh,035h,039h,0feh,0b1h,0f9h,0bfh,0fbh,095h,0b4h,045h,0feh,07bh,0fdh,0ffh,05ch,06fh,07fh,0dfh,0ffh,077h,079h,0fdh,042h,05dh,035h,0a3h	; a2c0  ....l_59.......E.{..\o...wy.B]5.
	defb 0feh,0ffh,0ffh,0ffh,08fh,01fh,0bfh,06bh,0ffh,07dh,0fbh,02fh,0fah,0ddh,0f3h,00dh,0feh,03eh,0afh,067h,0a7h,05ch,02bh,0adh,0feh,07fh,077h,0feh,0ffh,07eh,0beh,020h	; a2e0  .......k.}./.....>.g.\+...w..~.
	defb 0ffh,0e0h,0ddh,040h,00ch,040h,045h,0ffh,0ffh,012h,03fh,0e4h,008h,000h,03eh,0ffh,0ffh,084h,017h,093h,000h,000h,000h,0ffh,0ffh,001h,0e1h,003h,009h,082h,010h,0ffh	; a300  ...@.@E...?...>.................
	defb 0ffh,095h,015h,017h,008h,043h,00ah,0ffh,0ffh,087h,069h,0c0h,000h,040h,040h,0ffh,0ffh,001h,0d7h,022h,010h,000h,048h,0ffh,0ffh,0e0h,0d1h,080h,002h,018h,001h,0ffh	; a320  .....C....i..@@...."..H.........
	defb 0ffh,042h,05fh,000h,088h,01dh,003h,0fbh,0ffh,020h,04bh,0e2h,008h,00ah,007h,0ffh,0ffh,054h,00bh,060h,002h,003h,019h,0ffh,0ffh,032h,0c5h,0e9h,050h,090h,024h,0ffh	; a340  .B_...... K......T.`.....2..P.$.
	defb 0ffh,024h,08fh,03ch,04ch,0b2h,041h,0ffh,0ffh,005h,01bh,04fh,020h,001h,000h,0ffh,0ffh,060h,0d1h,088h,090h,081h,062h,0ffh,0ffh,090h,019h,046h,010h,013h,020h,0ffh	; a360  .$.<L.A....O ....`....b....F.. .
	defb 0ffh,004h,099h,056h,030h,080h,084h,0ffh,0ffh,07bh,015h,071h,0c0h,019h,02ah,0ffh,0ffh,066h,077h,033h,062h,0c6h,004h,0ffh,0ffh,04ch,0c5h,02fh,080h,040h,088h,0ffh	; a380  ...V0....{.q..*..fw3b....L./.@..
	defb 0ffh,020h,047h,082h,060h,040h,040h,0bfh,0ffh,063h,0f9h,00dh,080h,004h,08ch,0ffh,0ffh,0c1h,01dh,062h,030h,012h,099h,0ffh,0ffh,098h,075h,028h,010h,002h,022h,0ffh	; a3a0  . G.`@@..c.........b0.....u(..".
	defb 0ffh,064h,049h,056h,018h,000h,057h,0ffh,0ffh,012h,081h,046h,000h,0c0h,071h,0ffh,0ffh,053h,0f9h,021h,011h,016h,04ch,0ffh,0ffh,011h,045h,050h,022h,050h,028h,0ffh	; a3c0  .dIV..W....F..q..S.!..L...EP"P(.
	defb 0ffh,000h,08dh,0f2h,082h,01ah,002h,0ffh,0ffh,066h,06bh,024h,002h,001h,051h,0ffh,0ffh,095h,013h,0bdh,01ch,099h,020h,0ffh,0ffh,050h,089h,01fh,080h,004h,080h,0ffh	; a3e0  .........fk$..Q....... ..P......
	defb 0ffh,0efh,0f7h,0f7h,0bdh,0bbh,05fh,004h,0ffh,0ffh,0feh,0dfh,086h,0feh,066h,0cah,0ffh,0ffh,0feh,0ffh,0deh,0e1h,01bh,030h,0ffh,07fh,0ffh,0d7h,04eh,0f5h,0a7h,02ah	; a400  ......_.......f........0....N..*
	defb 0ffh,0ffh,0ffh,0ffh,07fh,063h,0f7h,0b0h,0ffh,0ffh,09fh,0f7h,05eh,05bh,098h,0f0h,0ffh,0ffh,0f7h,07fh,0ebh,0efh,0e9h,001h,0ffh,0ffh,0ffh,0bbh,0c7h,08fh,0bbh,02ch	; a420  .....c......^[.................,
	defb 0ffh,0ffh,0ffh,0ffh,0bch,09fh,0f7h,042h,0ffh,0dfh,037h,06ch,0cfh,046h,08fh,019h,0ffh,0ffh,0ffh,0beh,0ach,0aah,07fh,078h,0ffh,0efh,0ffh,0ffh,025h,06dh,097h,011h	; a440  .......B..7l.F.........x....%m..
	defb 0ffh,0ffh,0fdh,07eh,0e9h,0edh,06fh,00ch,0ffh,05fh,0ffh,0dfh,076h,073h,0b8h,04ch,0ffh,0bfh,0ffh,0f7h,0f2h,060h,0aeh,087h,0ffh,0fch,0ffh,0ffh,06ah,050h,0a5h,0a2h	; a460  ...~..o.._..vs.L.....`......jP..
	defb 0ffh,0ffh,0ffh,0ffh,0b4h,0ffh,0eeh,08ah,0ffh,0bfh,0fdh,0feh,0ebh,0b9h,0aeh,039h,0ffh,0ffh,01fh,0ffh,0f9h,0ddh,02ah,06fh,0ffh,0ffh,0ffh,0fbh,0fdh,0bch,092h,026h	; a480  ...............9......*o.......&
	defb 0ffh,0efh,0ffh,05fh,06eh,0bdh,0ceh,045h,0ffh,0ffh,0ffh,0ffh,060h,0beh,0d6h,026h,0ffh,0fbh,0ffh,0efh,08dh,0fah,03bh,025h,0ffh,0bfh,0ffh,0ffh,007h,0bfh,009h,000h	; a4a0  ..._n..E....`..&.......%........
	defb 0ffh,0feh,0fbh,0bfh,0f7h,01fh,0d6h,011h,0ffh,0ffh,0bfh,0e7h,0f5h,08fh,01ah,0f3h,0ffh,0ffh,079h,0ffh,0a5h,03eh,0e9h,00bh,0ffh,0fbh,0ffh,0feh,030h,0dfh,0d3h,060h	; a4c0  ..................y..>......0..`
	defb 0ffh,0ffh,0ffh,0ffh,0d7h,0ffh,0dfh,038h,0ffh,0cfh,0ffh,0dbh,0afh,0d5h,00dh,0ach,0ffh,0beh,0ffh,0ffh,0e6h,039h,041h,011h,0ffh,0fbh,0fdh,0ffh,05fh,02dh,0dfh,038h	; a4e0  .......8.............9A....._-.8
	defb 0ffh,0fdh,0bdh,02dh,006h,01ah,002h,008h,0ffh,0adh,0ddh,041h,010h,01ch,080h,0f2h,0ffh,03dh,0eah,074h,030h,021h,02ah,0a0h,0ffh,0bbh,03fh,01dh,0b0h,040h,020h,0fch	; a500  ...-.......A.....=.t0!*...?..@ .
	defb 0ffh,011h,02ch,027h,064h,019h,088h,000h,0ffh,022h,0b5h,041h,038h,020h,000h,05ah,0ffh,0bbh,027h,095h,002h,0c9h,042h,058h,0ffh,0bdh,0bdh,05ah,080h,06dh,021h,0fbh	; a520  ..,'d....".A8 .Z..'...BX...Z.m!.
	defb 0ffh,0e5h,0e2h,074h,04bh,040h,025h,0c0h,0ffh,05fh,0b5h,008h,080h,001h,024h,0f4h,0ffh,029h,07eh,00dh,080h,004h,062h,083h,0ffh,0bah,0cah,009h,000h,000h,010h,06ch	; a540  ...tK@%.._....$..)~...b........l
	defb 0ffh,0b7h,00bh,04ah,048h,061h,003h,084h,0ffh,0e6h,02dh,04ah,000h,00ch,052h,0eeh,0ffh,033h,00fh,004h,09ah,044h,060h,06ah,0ffh,0b6h,092h,05ch,020h,063h,0a0h,0ech	; a560  ...JHa....-J..R..3...D`j...\ c..
	defb 0ffh,09fh,03bh,052h,0f8h,0a5h,000h,081h,0ffh,00eh,099h,0c0h,011h,088h,04ch,0fch,0ffh,0f2h,0fbh,008h,002h,019h,011h,088h,0ffh,0cbh,0bbh,06dh,002h,0a8h,000h,0feh	; a580  ...R..........L............m....
	defb 0ffh,0b9h,0efh,00ch,009h,0a2h,000h,088h,0ffh,072h,07ah,0e4h,000h,080h,001h,0b4h,0ffh,09bh,0bbh,023h,024h,016h,008h,066h,0ffh,0b1h,0e1h,029h,088h,026h,084h,0eeh	; a5a0  .........rz........#$..f...).&..
	defb 0ffh,0c7h,0bfh,06ch,01ah,001h,005h,0c4h,0ffh,011h,02fh,008h,065h,028h,010h,0e4h,0ffh,0c7h,0d9h,0e1h,020h,04bh,000h,0a4h,0ffh,0a7h,0beh,020h,000h,0d0h,000h,0efh	; a5c0  ...l....../.e(...... K..... ....
	defb 0ffh,0f5h,097h,01bh,001h,01ah,000h,0c8h,0ffh,0abh,0fdh,08eh,040h,082h,092h,0fdh,0ffh,031h,027h,096h,02ch,020h,024h,0c4h,0ffh,0b5h,0f3h,028h,028h,001h,04ah,0ffh	; a5e0  ............@....1'., $....((.J.
	defb 0ffh,0f5h,0feh,0ffh,05fh,0feh,0bfh,04eh,0ffh,0afh,07ch,037h,02fh,037h,0b6h,009h,0ffh,06fh,0ffh,0f7h,073h,0f7h,0ffh,089h,0ffh,00eh,0efh,0e7h,0feh,09bh,0a6h,014h	; a600  ...._..N..|7/7...o..s...........
	defb 0ffh,0ffh,0dfh,0afh,09ah,0bfh,00dh,009h,0ffh,09fh,0bbh,0edh,0fdh,0ddh,0efh,080h,0ffh,09fh,05fh,0ffh,0fbh,0dfh,0ffh,090h,0ffh,06dh,0ffh,0f3h,0bfh,07fh,0dfh,010h	; a620  .................._......m......
	defb 0ffh,09fh,0efh,0efh,00eh,0ddh,0ech,0aeh,0ffh,0ffh,07fh,0f9h,0feh,0bfh,0fbh,00eh,0ffh,0b1h,0ffh,0bfh,017h,0f7h,096h,092h,0ffh,0efh,07ch,0bfh,07eh,0efh,01fh,02bh	; a640  ..........................|.~..+
	defb 0ffh,0b7h,0fbh,07ch,06ah,02fh,07eh,011h,0ffh,097h,07fh,09bh,087h,0edh,070h,015h,0ffh,09fh,06fh,0ebh,092h,06eh,05ah,013h,0ffh,03fh,039h,075h,07eh,0f9h,0ach,031h	; a660  ...|j/~.......p...o..nZ..?9u~..1
	defb 0ffh,0bfh,0ffh,0ffh,03ch,07dh,0fah,083h,0ffh,09eh,0f7h,0ffh,0beh,0ffh,0e4h,003h,0ffh,0bfh,0bfh,0feh,0efh,0e7h,0fch,002h,0ffh,0cfh,0bfh,0ffh,07fh,07eh,03dh,000h	; a680  ....<}.......................~=.
	defb 0ffh,073h,0dfh,06bh,0feh,075h,0b4h,051h,0ffh,0eeh,03fh,0eeh,04eh,0feh,077h,030h,0ffh,0eeh,0bfh,03dh,037h,07dh,07fh,008h,0ffh,02fh,0bfh,0fdh,0dfh,0ffh,03bh,004h	; a6a0  .s.k.u.Q..?.N.w0...=7}.../......
	defb 0ffh,0b6h,0feh,0ffh,0fch,0dfh,07fh,020h,0ffh,0ffh,0feh,0bfh,06eh,0fdh,0d7h,000h,0ffh,0dfh,0dfh,04bh,0dch,067h,0a2h,000h,0ffh,0afh,09dh,0dfh,044h,07fh,0b2h,018h	; a6c0  ....... ....n......K.g......D...
	defb 0ffh,036h,0fbh,0ech,09fh,0f7h,08ch,049h,0ffh,0b6h,0bfh,0bfh,0ffh,0f0h,0b8h,094h,0ffh,026h,0f6h,07fh,072h,0afh,097h,010h,0ffh,09fh,0ffh,0efh,0beh,077h,07fh,008h	; a6e0  .6.....I.........&..r........w..
	defb 0ffh,0aeh,080h,0a0h,000h,0b6h,04bh,04ah,0ffh,04ah,0a3h,058h,022h,082h,010h,0ffh,0ffh,088h,055h,006h,040h,0a8h,001h,0bfh,0ffh,03bh,0cah,092h,0c3h,082h,0b2h,0dfh	; a700  ......KJ.J.X".....U.@...........
	defb 0ffh,04eh,06ah,009h,050h,071h,0c0h,0ddh,0ffh,091h,017h,032h,002h,02eh,002h,0f9h,0ffh,020h,012h,012h,010h,004h,002h,0f9h,0ffh,056h,0a8h,001h,025h,091h,045h,07dh	; a720  .Nj.Pq.....2..... .......V..%.E}
	defb 0ffh,01bh,003h,033h,08ah,050h,028h,0ddh,0ffh,01ch,00ch,050h,081h,022h,019h,0ffh,0ffh,0cdh,086h,050h,051h,00eh,070h,07bh,0ffh,033h,0d8h,010h,001h,020h,014h,0ffh	; a740  ...3.P(....P.".....PQ.p{.3... ..
	defb 0ffh,050h,0beh,000h,005h,088h,040h,07ch,0ffh,070h,0dah,004h,028h,011h,084h,0efh,0ffh,068h,024h,002h,000h,0a0h,053h,0ffh,0ffh,08ah,0f4h,078h,059h,034h,018h,0ffh	; a760  .P....@|.p..(....h$...S....xY4..
	defb 0ffh,0a0h,052h,080h,012h,083h,090h,05ch,0ffh,014h,063h,080h,014h,034h,068h,0ffh,0ffh,068h,0fbh,082h,084h,01ah,095h,0ffh,0ffh,045h,0c1h,001h,0abh,000h,000h,0bfh	; a780  ..R....\..c..4h..h.......E......
	defb 0ffh,083h,0c8h,009h,044h,020h,000h,056h,0ffh,029h,0bch,08ah,007h,004h,010h,0afh,0ffh,0feh,0cah,000h,080h,001h,000h,06fh,0ffh,035h,011h,00ah,0a1h,0d0h,004h,0ffh	; a7a0  ....D .V.).............o.5......
	defb 0ffh,03ah,0b9h,010h,060h,001h,028h,08ah,0ffh,005h,0deh,004h,048h,020h,00ch,0f7h,0ffh,001h,040h,010h,091h,000h,000h,03dh,0ffh,03ch,000h,0c4h,044h,0c0h,008h,0ffh	; a7c0  .:..`.(.....H ....@....=.<..D...
	defb 0ffh,0cch,00bh,060h,022h,021h,040h,0f9h,0ffh,099h,0fbh,011h,088h,0b4h,00ch,0fdh,0ffh,051h,00ch,018h,003h,081h,020h,0ffh,0ffh,062h,0e7h,080h,080h,004h,002h,0ffh	; a7e0  ...`"!@..........Q.... ..b......
	defb 000h,0f7h,0ech,0ffh,0ebh,0fbh,0f4h,0ffh,000h,0bbh,0f5h,0dfh,0f2h,037h,06fh,0ffh,000h,0ffh,0ffh,0aeh,02bh,06dh,0ceh,0ffh,000h,035h,0ffh,0ffh,0d0h,08eh,0b8h,0ffh	; a800  .............7o.....+m...5......
	defb 000h,0ffh,0feh,0fbh,04fh,07dh,0feh,0ffh,000h,0b7h,0ffh,0ffh,0d6h,00eh,03bh,0ffh,000h,0ffh,0f7h,0e7h,0cbh,03dh,0bfh,0ffh,000h,0fdh,0b7h,0dfh,08bh,0a7h,0c7h,0ffh	; a820  ....O}...............=..........
	defb 000h,0e7h,077h,06fh,052h,063h,0e7h,0ffh,000h,0ffh,03fh,0deh,0feh,077h,07eh,0ffh,000h,0ffh,07fh,07fh,0cdh,0ffh,0ech,0ffh,000h,0bfh,07eh,0ffh,0bdh,0a4h,096h,0ffh	; a840  ..woRc....?..w~...........~.....
	defb 000h,0bbh,0ffh,0ffh,0bbh,05bh,0ffh,0ffh,000h,03fh,075h,0f7h,064h,077h,0f7h,0ffh,000h,0feh,0f7h,0ffh,0e7h,07dh,08bh,0ffh,000h,0f3h,0f7h,0bfh,0f1h,06ah,0b9h,0ffh	; a860  .....[...?u.dw.......}.......j..
	defb 000h,0fdh,0ffh,0fbh,08ah,0ffh,0bfh,0ffh,000h,0fah,0ffh,0ffh,07dh,036h,0b7h,0ffh,000h,0ffh,0ffh,0f7h,0a6h,0dbh,0f7h,0ffh,000h,0fdh,0fdh,0fbh,0f1h,0e7h,0bah,0ffh	; a880  ............}6..................
	defb 000h,0efh,0ffh,0feh,0cfh,03bh,08dh,0ffh,000h,0ffh,0ffh,0ffh,0dfh,07bh,0deh,0ffh,000h,0bfh,03ch,0efh,065h,0ddh,0deh,0ffh,000h,0ffh,0feh,0beh,037h,0f3h,077h,0ffh	; a8a0  .............{....<.e.......7.w.
	defb 000h,0ffh,0f5h,0ffh,076h,003h,0ceh,0ffh,000h,07fh,0f7h,0feh,034h,07bh,078h,0ffh,000h,0ffh,07fh,0fdh,0c5h,003h,0b3h,0ffh,000h,0ffh,0ffh,0feh,05bh,056h,0cfh,0ffh	; a8c0  ....v.......4{x.............[V..
	defb 000h,0fbh,0f7h,0f7h,0f7h,097h,0feh,0ffh,000h,0ffh,0e7h,0f6h,057h,0fdh,0ffh,0ffh,000h,0ddh,0ffh,0feh,09ch,002h,01ch,0ffh,001h,03fh,07fh,0efh,075h,017h,02eh,0ffh	; a8e0  ............W............?..u...
	defb 0ffh,06ah,045h,05ah,001h,010h,0c4h,0efh,0ffh,0f0h,086h,0a3h,0c2h,019h,024h,0ffh,0ffh,069h,005h,04ah,030h,049h,0b2h,0ffh,0ffh,09ah,05fh,071h,0a0h,014h,008h,0ffh	; a900  .jEZ..........$..i.J0I...._q....
	defb 0ffh,07dh,0e5h,0c2h,050h,035h,01ch,0ffh,0ffh,09fh,0c4h,070h,080h,049h,080h,0ffh,0ffh,072h,087h,086h,028h,000h,042h,0ffh,0ffh,0c6h,00dh,03ch,046h,061h,040h,0ffh	; a920  .}..P5.....p.I...r..(.B....<Fa@.
	defb 0ffh,08ch,0fch,059h,000h,001h,048h,0fbh,0ffh,088h,054h,0b2h,002h,051h,055h,0ffh,0ffh,000h,03dh,0c9h,000h,044h,022h,0ffh,0ffh,014h,017h,052h,000h,043h,004h,0ffh	; a940  ...Y..H...T..QU...=..D"....R.C..
	defb 0ffh,000h,034h,00eh,0b4h,004h,061h,0ffh,0ffh,043h,02ch,0f8h,000h,070h,001h,0ffh,0ffh,063h,0b7h,0c8h,002h,033h,088h,0ffh,0ffh,051h,00dh,082h,002h,040h,013h,0ffh	; a960  ..4...a..C,..p...c...3...Q...@..
	defb 0ffh,041h,03ch,093h,008h,058h,001h,0ffh,0ffh,0fch,085h,0d4h,060h,010h,001h,0ffh,0ffh,058h,0e6h,002h,002h,022h,080h,0ffh,0ffh,084h,016h,029h,010h,04dh,00ah,0ffh	; a980  .A<..X......`....X...".....).M..
	defb 0ffh,003h,005h,002h,004h,003h,0c6h,0ffh,0ffh,096h,0f7h,01ch,090h,052h,073h,0ffh,0ffh,0d6h,0aeh,098h,000h,013h,07fh,0ffh,0ffh,09ch,086h,082h,001h,088h,087h,0ffh	; a9a0  .............Rs.................
	defb 0ffh,00eh,0a5h,084h,006h,008h,008h,0f7h,0ffh,0fbh,097h,094h,00ah,024h,003h,0ffh,0ffh,068h,027h,058h,0a1h,000h,081h,0ffh,0ffh,0e9h,0efh,04ah,0c0h,018h,0a0h,0ffh	; a9c0  .............$...h'X.......J....
	defb 0ffh,0b8h,0bch,098h,084h,00ch,0c0h,0ffh,0ffh,017h,056h,07dh,090h,003h,01ah,0ffh,0ffh,011h,00dh,009h,02ah,024h,0a3h,0ffh,0ffh,029h,097h,080h,000h,008h,0c3h,0ffh	; a9e0  ..........V}........*$...)......
	defb 000h,09fh,029h,0dfh,05fh,0ffh,0ffh,0ffh,000h,07fh,03fh,0ffh,0f3h,0cfh,06fh,0ffh,000h,07fh,0bfh,0dfh,079h,0f5h,0f9h,0ffh,020h,0e6h,0feh,03fh,0d6h,0fah,0fah,0ffh	; aa00  ..)._.....?...o.....y... ..?....
	defb 000h,0fah,06bh,0eeh,02fh,01fh,0d0h,0ffh,000h,0ffh,07eh,0afh,0cfh,0bfh,0dbh,0ffh,000h,07eh,06fh,0efh,051h,0fah,0ech,0ffh,000h,0d7h,07eh,06fh,0cfh,0ffh,0ffh,0ffh	; aa20  ..k./.....~......~o.Q.....~o....
	defb 000h,0b7h,047h,03fh,0deh,0a3h,0b7h,0ffh,000h,03eh,03fh,09fh,058h,05eh,0deh,0ffh,000h,0fdh,0ddh,0ffh,0d8h,02eh,0f7h,0ffh,008h,0ffh,07fh,0dch,0cfh,0edh,07eh,0ffh	; aa40  ..G?.....>?.X^................~.
	defb 000h,0b5h,01ah,0d7h,04eh,0abh,0fdh,0ffh,000h,07fh,06eh,0fbh,02fh,0a5h,0ffh,0ffh,000h,0dfh,0fdh,0feh,05fh,06dh,02dh,0ffh,000h,0f6h,0f2h,0b7h,0bbh,01fh,0fdh,0ffh	; aa60  ....N.....n./......._m-.........
	defb 000h,0ceh,0cfh,0dfh,0ffh,07fh,076h,0ffh,000h,0a9h,0ffh,0fah,0f4h,083h,00bh,0ffh,000h,06fh,0dfh,0ffh,07ah,07ah,0ebh,0ffh,000h,0ffh,0fdh,0ffh,05fh,05fh,0ebh,0ffh	; aa80  ......v..........o..zz......__..
	defb 000h,0ffh,0afh,0ffh,07fh,0ffh,0efh,0ffh,000h,0bdh,0e9h,0feh,07dh,075h,0ffh,0ffh,000h,0dah,06fh,0dfh,0bbh,01ah,0ffh,0ffh,000h,0afh,0ffh,07eh,0adh,077h,03eh,0ffh	; aaa0  ............}u....o........~.w>.
	defb 000h,0ffh,0a6h,0f5h,0a6h,0dfh,0ffh,0ffh,000h,07fh,0bfh,0dfh,047h,07dh,0dfh,0ffh,000h,0ffh,0a5h,0fch,078h,0d7h,0b8h,0ffh,000h,0feh,0cdh,00eh,057h,077h,055h,0ffh	; aac0  ............G}......x.......WwU.
	defb 000h,0fdh,07eh,0ffh,0b7h,012h,097h,0ffh,000h,0ffh,0e2h,0dfh,03dh,0e6h,0b5h,0ffh,000h,0fdh,05eh,0f3h,0f0h,07fh,092h,0ffh,010h,0bfh,06dh,0efh,03dh,0feh,0bfh,0ffh	; aae0  ..~.........=.....^.......m.=...
	defb 0ffh,001h,0c8h,006h,03ah,010h,041h,0ffh,0ffh,015h,087h,000h,0e3h,0e0h,02dh,0ffh,0ffh,013h,020h,040h,0a0h,0a0h,017h,0ffh,0ffh,050h,0cch,094h,001h,0cah,041h,0ffh	; ab00  ....:.A.......-... @.....P....A.
	defb 0ffh,064h,04eh,008h,0c5h,038h,023h,0ffh,0ffh,024h,086h,005h,088h,0b3h,049h,0ffh,0ffh,0c8h,011h,08dh,002h,040h,01bh,0ffh,0ffh,028h,098h,044h,001h,0b4h,025h,0ffh	; ab20  .dN..8#..$....I......@...(.D..%.
	defb 0ffh,040h,080h,092h,000h,004h,080h,0ffh,0ffh,0c0h,003h,082h,055h,080h,0a1h,0ffh,0ffh,00ch,0d2h,084h,012h,036h,016h,0ffh,0ffh,0c0h,044h,080h,045h,008h,0c7h,0ffh	; ab40  .@..........U........6....D.E...
	defb 0ffh,001h,040h,0d4h,000h,038h,060h,0ffh,0ffh,004h,0bbh,080h,088h,005h,034h,0ffh,0ffh,0a8h,024h,000h,039h,006h,026h,0ffh,0ffh,068h,012h,014h,02eh,00ch,080h,0ffh	; ab60  ..@..8`.......4...$.9.&..h......
	defb 0ffh,002h,034h,00ah,040h,038h,0c8h,0ffh,0ffh,001h,085h,016h,044h,004h,0e0h,0ffh,0ffh,00ch,060h,000h,022h,020h,02bh,0ffh,0ffh,0d6h,0cbh,092h,035h,083h,0dah,0ffh	; ab80  ..4.@8......D.....`." +.....5...
	defb 0ffh,001h,01ch,090h,003h,020h,080h,0ffh,0ffh,000h,038h,042h,04bh,040h,098h,0ffh,0ffh,040h,04dh,010h,000h,0c8h,098h,0ffh,0ffh,062h,024h,026h,002h,004h,0c5h,0ffh	; aba0  ..... ....8BK@...@M......b$&....
	defb 0ffh,024h,0c5h,000h,030h,061h,000h,0ffh,0ffh,001h,004h,01fh,001h,0d2h,000h,0ffh,0ffh,030h,0d9h,092h,040h,080h,020h,0ffh,0ffh,073h,0c9h,001h,02ch,0cah,04ah,0ffh	; abc0  .$..0a...........0..@. ..s..,.J.
	defb 0ffh,001h,04fh,0c1h,000h,001h,068h,0ffh,0ffh,000h,0c2h,003h,0efh,040h,055h,0ffh,0ffh,004h,050h,0cfh,066h,0a1h,0a6h,0ffh,0ffh,004h,081h,030h,012h,03ch,082h,0ffh	; abe0  ..O...h......@U...P.f......0.<..
	defb 000h,0dfh,0ffh,07fh,077h,0ffh,0fbh,0ffh,000h,0ffh,0dfh,06fh,03fh,0f4h,0ffh,0ffh,000h,07fh,0feh,0fdh,0efh,0bdh,0fdh,0ffh,000h,0bfh,07dh,07fh,07ah,0feh,0bdh,0ffh	; ac00  ....w......o?.............}.z...
	defb 000h,0dfh,0dfh,0f7h,063h,03fh,0dfh,0ffh,000h,03fh,07ch,0eeh,074h,03fh,0dfh,0ffh,000h,07fh,0afh,0efh,033h,0ffh,0beh,07fh,000h,0ffh,0fbh,0f5h,0f1h,07eh,0a5h,0ffh	; ac20  ....c?...?|.t?......3........~..
	defb 000h,0ffh,0ffh,0fbh,094h,0fah,06eh,0ffh,000h,0dfh,07fh,0ffh,0f1h,0ddh,0ffh,07fh,000h,0f7h,0ffh,0dfh,021h,0f6h,065h,0ffh,000h,0beh,07fh,0fch,08dh,0ffh,05eh,0ffh	; ac40  ......n.............!.e.......^.
	defb 000h,0fdh,0ddh,0fbh,0c3h,06fh,0fch,0ffh,000h,0feh,0efh,0ffh,07bh,07fh,0f5h,0ffh,000h,0d7h,0fdh,0c7h,0afh,079h,0eeh,07fh,000h,0fdh,04dh,0edh,0cch,04dh,0e8h,07fh	; ac60  .....o......{........y....M..M..
	defb 000h,0feh,0dfh,0ffh,0e5h,0b7h,03fh,0ffh,000h,0ffh,0dfh,0dbh,099h,07eh,030h,0ffh,000h,07dh,07fh,06fh,0feh,0cfh,02bh,0ffh,000h,0efh,0efh,06fh,03dh,0ffh,0feh,0ffh	; ac80  ......?......~0..}.o..+....o=...
	defb 000h,0feh,074h,0f7h,07bh,0fch,0f5h,0ffh,000h,0ddh,0bbh,0dfh,0b8h,0d4h,0efh,0ffh,000h,0ffh,0fbh,0feh,02dh,0feh,074h,07fh,000h,06ah,0ffh,0ddh,058h,0fch,0edh,0ffh	; aca0  ..t.{...............-.t..j..X...
	defb 000h,0eeh,0dfh,0ffh,0dch,0e4h,09fh,07fh,000h,0ffh,0f8h,0ffh,07fh,0dbh,0dch,0ffh,000h,07fh,0b7h,0dfh,03fh,07fh,065h,0ffh,000h,0f5h,0fbh,0ddh,0fch,0cfh,034h,0ffh	; acc0  ....................?.e.......4.
	defb 000h,01dh,0fah,077h,008h,078h,0fdh,0ffh,000h,0bah,0e3h,0feh,0f7h,0cdh,0d6h,0ffh,000h,0ffh,0e7h,0dfh,0a9h,0ddh,096h,0ffh,000h,05eh,07fh,05fh,0bah,0fdh,0deh,07fh	; ace0  ...w.x...................^._....
	defb 0ffh,008h,0eah,004h,020h,0c8h,001h,0d8h,0ffh,0e9h,0bbh,001h,014h,0a0h,040h,07eh,0ffh,017h,0deh,0c0h,0b0h,050h,061h,0efh,0ffh,0dfh,0dbh,004h,004h,00dh,029h,07fh	; ad00  .... .........@~.....Pa.......).
	defb 0ffh,0beh,0b9h,045h,024h,08ch,018h,0ech,0ffh,070h,0c9h,080h,080h,062h,050h,0ffh,0ffh,0deh,0e2h,00bh,022h,032h,024h,0edh,0ffh,026h,0b6h,09eh,008h,030h,0c2h,0ffh	; ad20  ...E$....p...bP....."2$..&...0..
	defb 0ffh,05dh,08fh,014h,0cah,018h,000h,0d8h,0ffh,0b7h,0b5h,040h,081h,010h,0a1h,0ffh,0ffh,08ch,0bdh,06ah,000h,00ch,001h,0ffh,0ffh,00fh,0b3h,003h,040h,0c4h,004h,0fdh	; ad40  .].........@.......j........@...
	defb 0ffh,0a6h,0fbh,02ch,0afh,004h,041h,09ch,0ffh,04dh,0c8h,041h,0c0h,000h,080h,0ffh,0ffh,0d5h,0d3h,081h,044h,0b2h,000h,07fh,0ffh,07ah,083h,004h,070h,070h,032h,0ffh	; ad60  ...,..A..M.A........D....z..pp2.
	defb 0ffh,012h,091h,039h,001h,03eh,081h,09ah,0ffh,06bh,031h,060h,078h,04bh,000h,01eh,0ffh,09bh,0a3h,066h,005h,041h,00ch,0fah,0ffh,090h,058h,002h,00ch,000h,001h,0ffh	; ad80  ...9.>...k1`xK.....f.A....X.....
	defb 0ffh,032h,050h,003h,044h,048h,0b2h,06ah,0ffh,0c1h,02eh,066h,053h,000h,005h,0dfh,0ffh,0bdh,0b2h,05dh,051h,02ch,005h,0ffh,0ffh,00eh,00ah,000h,010h,008h,000h,0ffh	; ada0  .2P.DH.j...fS......]Q,..........
	defb 0ffh,012h,047h,009h,040h,080h,018h,0ceh,0ffh,090h,0f3h,080h,028h,003h,000h,0fdh,0ffh,036h,0f7h,0b8h,042h,070h,000h,0feh,0ffh,02dh,063h,0c5h,03ch,020h,000h,0ffh	; adc0  ..G.@.......(....6..Bp...-c.< ..
	defb 0ffh,0fdh,0bdh,001h,042h,028h,042h,0fdh,0ffh,03bh,0fbh,074h,004h,018h,014h,0dfh,0ffh,0bdh,0ach,028h,036h,0e8h,030h,07eh,0ffh,04eh,080h,000h,024h,004h,010h,0ffh	; ade0  ....B(B....t.......(6.0~.N..$...
	defb 000h,08bh,0efh,0f5h,0fdh,0e7h,09fh,0ffh,000h,0efh,0efh,0bfh,0fbh,097h,07ch,0ffh,000h,0dfh,0b7h,0dfh,0fbh,0ffh,07fh,0ffh,000h,0f9h,0e7h,0beh,0ffh,07fh,0ffh,07fh	; ae00  ..............|.................
	defb 000h,097h,0b7h,019h,04bh,07dh,0feh,0ffh,000h,0adh,0ffh,03fh,079h,0ffh,097h,0ffh,000h,0d4h,06fh,04fh,03fh,05bh,0d7h,0ffh,000h,0ffh,03bh,06fh,0aah,0f7h,0bfh,07fh	; ae20  ....K}.....?y.....oO?[.....o....
	defb 000h,07eh,06eh,077h,053h,0bbh,0afh,07fh,000h,085h,02dh,0fdh,0bah,0fbh,07ah,0ffh,000h,02dh,07fh,08eh,0bbh,0e6h,0e1h,0ffh,000h,0f9h,0fbh,0a9h,0bch,0ffh,057h,0ffh	; ae40  .~nwS.....-...z..-............W.
	defb 000h,0fah,0feh,03fh,0bbh,0c5h,0e5h,0ffh,000h,0f6h,0dbh,0dbh,0e5h,03dh,0beh,0ffh,000h,07eh,0c9h,0dbh,05bh,0ffh,0feh,0ffh,010h,02fh,031h,0bdh,076h,06fh,0eah,0ffh	; ae60  ...?.........=...~..[..../1.vo..
	defb 000h,01fh,0feh,03dh,0dbh,04fh,02bh,0ffh,000h,0f6h,0deh,07dh,07eh,075h,078h,0ffh,000h,0b7h,066h,03fh,07dh,0edh,07dh,0ffh,000h,079h,0fdh,09fh,0cfh,0bfh,0cfh,07fh	; ae80  ...=.O+....}~ux...f?}.}..y......
	defb 000h,06dh,0f7h,03dh,0c1h,0bdh,0c3h,07fh,000h,0cdh,0aeh,0ech,07ah,073h,055h,0ffh,000h,0beh,0ffh,0d5h,036h,0feh,0eeh,0ffh,000h,02bh,0feh,0ffh,0fbh,0ffh,0ffh,0ffh	; aea0  .m.=........zsU.....6....+......
	defb 000h,0b9h,0efh,079h,0ffh,0ffh,0b9h,07fh,000h,0beh,0feh,0fbh,0bfh,0b1h,0c7h,0ffh,000h,0dfh,07fh,03dh,0bfh,0fdh,0c2h,0ffh,000h,099h,0dfh,0c5h,0fah,0bdh,07dh,07fh	; aec0  ...y...............=..........}.
	defb 000h,0f3h,00ch,0bfh,0f9h,0feh,037h,0ffh,000h,04bh,01fh,0b8h,0bdh,07fh,07fh,0ffh,000h,0f9h,08fh,0ffh,035h,0ebh,0e5h,0ffh,000h,0deh,0dfh,09bh,0c2h,0bfh,0b7h,0ffh	; aee0  ......7..K..........5...........
	defb 0ffh,04ah,044h,000h,01bh,046h,010h,0ffh,0ffh,001h,012h,080h,070h,052h,0ceh,0ffh,0ffh,023h,082h,009h,018h,048h,031h,07fh,0ffh,010h,0e2h,000h,0e1h,01fh,04dh,0ffh	; af00  .JD..F......pR...#...H1.......M.
	defb 0ffh,084h,0a5h,010h,00ch,02ch,040h,0feh,0ffh,042h,080h,000h,000h,033h,0dch,07fh,0ffh,0aeh,087h,010h,008h,0a2h,004h,0ffh,0ffh,080h,021h,0a0h,010h,0a3h,080h,0ffh	; af20  .....,@..B...3............!.....
	defb 0ffh,002h,00fh,010h,082h,0d1h,092h,07eh,0ffh,0a3h,0a2h,0a1h,052h,032h,012h,0ffh,0ffh,0aeh,00eh,008h,010h,062h,066h,07eh,0ffh,012h,02ah,078h,00dh,042h,0cbh,0efh	; af40  .......~....R2.......bf~..*x.B..
	defb 0ffh,016h,0e8h,080h,002h,043h,0c5h,0ffh,0ffh,0abh,0cch,008h,005h,020h,059h,0ffh,0ffh,013h,0d8h,080h,016h,0e9h,004h,0ffh,0ffh,025h,098h,008h,0e9h,0cch,000h,0ffh	; af60  .....C....... Y..........%......
	defb 0ffh,078h,066h,001h,001h,044h,004h,0ffh,0ffh,081h,08ah,044h,093h,0e0h,056h,07fh,0ffh,00ah,089h,040h,002h,0c4h,008h,07fh,0ffh,02bh,06ch,020h,0c4h,006h,002h,0ffh	; af80  .xf..D.....D..V....@.....+l ....
	defb 0ffh,095h,02fh,034h,091h,090h,00ch,07fh,0ffh,098h,08dh,000h,09ch,02bh,0a0h,0ffh,0ffh,014h,021h,054h,0f8h,05bh,00dh,0ffh,0ffh,0cch,08ah,020h,030h,0c2h,080h,0ffh	; afa0  ../4.........+....!T.[..... 0...
	defb 0ffh,087h,009h,050h,011h,010h,000h,0feh,0ffh,08eh,027h,041h,014h,0c4h,00bh,0ffh,0ffh,001h,0abh,000h,0e9h,0e1h,040h,07fh,0ffh,0b7h,051h,001h,025h,009h,0b8h,0ffh	; afc0  ...P......'A..........@...Q.%...
	defb 0ffh,030h,00dh,000h,006h,0cfh,008h,0ffh,0ffh,014h,006h,048h,040h,00ch,028h,07fh,0ffh,002h,0cbh,008h,098h,096h,000h,0ffh,0ffh,036h,0a1h,000h,09ch,004h,063h,0ffh	; afe0  .0.........H@.(..........6....c.
	defb 0feh,0ffh,0ffh,0ffh,09dh,036h,06dh,02ah,0feh,0ffh,0ffh,0ffh,09fh,0e3h,0b5h,07ch,0feh,0ffh,0feh,0e7h,00fh,03fh,052h,027h,0feh,07fh,0ffh,0feh,0d2h,0c9h,0f6h,000h	; b000  .....6m*.......|.....?R'........
	defb 0feh,0ffh,0fbh,0fdh,0f2h,0adh,059h,076h,0ffh,0ffh,0ffh,0bfh,068h,07dh,0b1h,04eh,0feh,0ffh,0ffh,0ffh,0b8h,00bh,0bbh,07fh,0ffh,0ffh,0feh,0ffh,0d9h,0f5h,0b7h,067h	; b020  ......Yv....h}.N...............g
	defb 0feh,07fh,0ffh,0ffh,08ch,0ffh,0efh,0fdh,0feh,0ffh,0ffh,0ffh,062h,064h,025h,0ffh,0feh,0ffh,0f5h,0ffh,029h,0ddh,0f1h,0f7h,0feh,0ffh,0ffh,0ffh,0b5h,092h,0feh,05ch	; b040  ............bd%.....)..........\
	defb 0feh,0ffh,0ffh,0fbh,088h,028h,075h,082h,0feh,0ffh,0fbh,07fh,013h,08ch,0fah,03dh,0feh,0ffh,0bfh,0ffh,080h,086h,0b5h,06ch,0feh,03fh,0fbh,0fdh,0e1h,099h,07eh,05eh	; b060  .....(u........=.......l.?....~^
	defb 0feh,0fdh,0ffh,0f6h,0fch,0ceh,0b0h,014h,0feh,0ffh,07fh,0ffh,02bh,07dh,0ebh,0e7h,0feh,0f9h,0efh,07fh,0e5h,096h,01ch,03dh,0feh,0ffh,0ffh,0ffh,035h,094h,06fh,07ah	; b080  ............+}.........=....5.oz
	defb 0beh,0fdh,0ffh,0ffh,05ah,0beh,03fh,010h,0feh,0ffh,0bdh,0ffh,082h,0dbh,0f1h,0d1h,0feh,0fbh,0ffh,05eh,045h,0b9h,0aeh,067h,0feh,0ffh,0ffh,0efh,021h,0f6h,0d5h,01ah	; b0a0  ....Z.?............^E..g....!...
	defb 0feh,0ffh,0fdh,0ffh,096h,0fdh,09fh,011h,0ffh,0dfh,0ffh,0afh,0ebh,0efh,03fh,01ch,0feh,0feh,0fbh,0ffh,097h,091h,0f7h,048h,0feh,07fh,0ffh,0ffh,010h,0b2h,023h,0d7h	; b0c0  ..............?........H......#.
	defb 0feh,0ffh,0feh,0ffh,0dah,09dh,077h,096h,0feh,0ffh,0ffh,0ffh,009h,0ddh,0fdh,0b5h,0feh,0fbh,0ffh,0fbh,073h,05ah,05ah,0d6h,0ffh,0ffh,07eh,0fah,000h,093h,05bh,04fh	; b0e0  ......w.............sZZ...~...[O
	defb 0ffh,0ech,0beh,0c2h,024h,080h,010h,02dh,0ffh,0b0h,057h,05ch,040h,010h,010h,0ffh,0ffh,072h,0ffh,073h,000h,004h,044h,0fch,0ffh,054h,0aeh,099h,07ah,001h,000h,0ffh	; b100  ....$..-..W\@....r.s..D..T..z...
	defb 0ffh,0ach,08fh,005h,024h,081h,086h,03dh,0ffh,0d1h,055h,071h,084h,084h,081h,0ffh,0ffh,05bh,0b8h,088h,040h,080h,008h,0eeh,0ffh,0b9h,0a3h,0f5h,001h,000h,044h,0ffh	; b120  ....$..=..Uq.....[..@.........D.
	defb 0ffh,0bah,053h,073h,000h,0c0h,010h,0f2h,0ffh,09fh,0f7h,0c4h,000h,008h,006h,0ffh,0ffh,033h,0ddh,03ch,006h,080h,022h,0fdh,0ffh,0e9h,0eeh,035h,0a0h,088h,001h,0ffh	; b140  ..Ss.............3.<.."....5....
	defb 0ffh,018h,06bh,014h,010h,030h,0a0h,0f5h,0ffh,027h,0ddh,0fbh,000h,082h,080h,0ffh,0ffh,0c8h,023h,074h,000h,089h,045h,0ffh,0ffh,0c6h,027h,089h,000h,082h,044h,0ffh	; b160  ..k..0...'........#t..E...'...D.
	defb 0ffh,0bfh,067h,01fh,018h,000h,024h,086h,0ffh,03eh,0bbh,0d9h,000h,0d4h,000h,0ffh,0ffh,005h,076h,0d3h,0b0h,074h,0d5h,07eh,0ffh,075h,0feh,035h,011h,001h,080h,0ffh	; b180  ..g...$..>........v..t.~.u.5....
	defb 0ffh,062h,0bch,006h,000h,000h,020h,01eh,0ffh,0d8h,079h,07ch,014h,000h,0c0h,0ffh,0ffh,0dfh,0a9h,0beh,000h,0a2h,0a8h,0ffh,0ffh,038h,07dh,09ch,002h,008h,002h,0ffh	; b1a0  .b.... ...y|.............8}.....
	defb 0ffh,0dfh,0a7h,033h,028h,0d2h,054h,09dh,0ffh,02eh,07fh,074h,022h,011h,0e2h,0ffh,0ffh,0dfh,0fdh,08fh,000h,0a0h,0c0h,097h,0ffh,0b0h,0a9h,0b0h,000h,020h,021h,0ffh	; b1c0  ...3(.T....t"................ !.
	defb 0ffh,09eh,09eh,0d1h,002h,0bch,003h,0b5h,0ffh,031h,0ceh,046h,002h,000h,0a2h,0ffh,0ffh,03eh,09dh,036h,060h,00ah,001h,0ffh,0ffh,0c2h,042h,083h,000h,002h,000h,0ffh	; b1e0  .........1.F.....>.6`.....B.....
	defb 0feh,0feh,0b7h,0bfh,023h,0bbh,05fh,046h,0feh,0ffh,0e7h,0ffh,0c5h,0f1h,0c5h,09ch,0feh,0fdh,0ffh,0beh,0bch,0f6h,0ffh,0b0h,0feh,0ffh,07dh,05fh,053h,0ddh,0f3h,044h	; b200  ....#._F..................}_S..D
	defb 0ffh,0efh,0efh,0bfh,0deh,0cbh,0fdh,0d9h,0feh,0ffh,0dfh,0efh,066h,0bbh,0b3h,0e7h,0feh,05fh,0edh,0beh,0fbh,043h,0feh,0a2h,0feh,0ffh,0ddh,0dfh,0fdh,0dfh,073h,002h	; b220  ............f...._...C........s.
	defb 0feh,0ffh,0fbh,0e7h,076h,067h,04eh,0aeh,0feh,0f5h,0afh,0ffh,0e9h,0fah,0ffh,0a5h,0feh,0feh,0dfh,0ffh,01dh,0bbh,0fdh,0f4h,0feh,0feh,0ffh,0ffh,01dh,04bh,077h,0e9h	; b240  ....vgN......................Kw.
	defb 0feh,0ffh,07fh,0bdh,07eh,0ddh,0dfh,072h,0feh,0ffh,07fh,0ffh,0f9h,0dfh,0f6h,0d1h,0feh,0ffh,0abh,0feh,075h,098h,0dfh,01fh,0ffh,0eeh,0efh,0f9h,03eh,0e7h,0bfh,058h	; b260  ....~..r............u.......>..X
	defb 0feh,0ffh,077h,0fdh,055h,0f9h,0bah,006h,0feh,0bfh,0fbh,0feh,0f4h,0e7h,0dfh,007h,0ffh,0f7h,07bh,0fch,09dh,0d6h,06fh,081h,0feh,0eeh,09dh,0b7h,0fch,076h,0f1h,041h	; b280  ..w.U.............{...o......v.A
	defb 0feh,0f7h,0ffh,07fh,025h,09dh,07eh,0c8h,0feh,0feh,0ffh,0feh,0f7h,02dh,0abh,0ffh,0feh,0bfh,0ffh,0bfh,006h,0ebh,0dbh,03dh,0feh,03bh,0dfh,0efh,0dah,0dch,0efh,05dh	; b2a0  ....%.~......-.........=.......]
	defb 0feh,097h,077h,0fbh,0eeh,0edh,0dah,06dh,0feh,0f7h,0fdh,0ffh,05eh,05dh,097h,059h,0feh,0feh,05dh,0efh,0ffh,0cfh,0fdh,08dh,0feh,0ffh,0bdh,0ffh,06dh,0e2h,097h,014h	; b2c0  ..w....m....^].Y..].........m...
	defb 0ffh,0ffh,0ffh,0dfh,0d7h,072h,05bh,0c5h,0ffh,0fdh,0bdh,0feh,0afh,0b4h,0edh,024h,0feh,0dfh,0efh,07fh,0bdh,088h,0bfh,061h,0ffh,0f7h,0f5h,0f7h,0d7h,0ffh,0beh,0a2h	; b2e0  .....r[........$.......a........
	defb 0ffh,000h,0f1h,008h,003h,010h,024h,0fbh,0ffh,01fh,087h,035h,004h,054h,0c8h,0ffh,0ffh,011h,09fh,032h,040h,0c1h,028h,0ffh,0ffh,032h,06bh,068h,000h,010h,066h,0ffh	; b300  ......$....5.T.....2@.(..2kh..f.
	defb 0ffh,0a4h,07dh,069h,000h,051h,006h,0f7h,0ffh,007h,0cfh,005h,082h,019h,032h,0ffh,0ffh,054h,0abh,049h,002h,099h,071h,0dfh,0ffh,084h,02bh,026h,003h,0d1h,022h,0ffh	; b320  ..}i.Q........2..T.I..q...+&..".
	defb 0ffh,002h,051h,0d1h,081h,01bh,080h,0ffh,0ffh,0a1h,08bh,05ah,080h,08ah,0c4h,0ffh,0ffh,0e2h,015h,03eh,010h,0c1h,08ah,0fbh,0ffh,04ch,0f1h,019h,016h,0d2h,087h,0ffh	; b340  ..Q........Z.......>.....L......
	defb 0ffh,0f1h,075h,021h,042h,0d1h,058h,0ffh,0ffh,082h,087h,012h,050h,002h,040h,0ffh,0ffh,0d0h,04dh,008h,001h,000h,0b6h,0ffh,0ffh,054h,099h,09fh,000h,018h,005h,0ffh	; b360  ..u!B.X.....P.@...M......T......
	defb 0ffh,012h,0b9h,080h,000h,018h,04ch,07eh,0ffh,08eh,065h,00fh,018h,042h,001h,0ffh,0ffh,044h,0a1h,0b4h,080h,009h,009h,0ffh,0ffh,0f3h,07dh,098h,008h,014h,0d0h,0ffh	; b380  ......L~..e..B...D........}.....
	defb 0ffh,026h,0a9h,000h,0b4h,009h,012h,0ffh,0ffh,0e0h,0c7h,0c1h,000h,040h,02dh,0ffh,0ffh,035h,043h,0b1h,008h,020h,022h,0ffh,0ffh,0a1h,031h,04bh,08fh,010h,004h,0ffh	; b3a0  .&...........@-..5C.. "...1K....
	defb 0ffh,011h,0d7h,040h,080h,04ah,050h,0ffh,0ffh,09fh,0d9h,091h,000h,000h,002h,0ffh,0ffh,0ach,0c5h,01ah,010h,06dh,021h,0ffh,0ffh,000h,049h,044h,008h,090h,0bbh,0ffh	; b3c0  ...@.JP..............m!...ID....
	defb 0ffh,021h,00dh,00ah,000h,0c0h,081h,0ffh,0ffh,0a8h,09dh,0c1h,011h,08ah,002h,0ffh,0ffh,0b9h,04dh,01ch,07ch,040h,0f0h,0ffh,0ffh,021h,06dh,02ch,086h,010h,080h,0ffh	; b3e0  .!................M.|@...!m,....
	defb 0ffh,0ffh,0dfh,0ffh,06bh,0ebh,0ffh,000h,0ffh,0bfh,0fbh,0ffh,0e3h,0dah,0fah,038h,0ffh,07fh,0feh,0bfh,04ah,0b9h,027h,0b1h,0ffh,0ffh,03fh,055h,096h,0dch,00fh,007h	; b400  ....k..........8....J.'...?U....
	defb 0ffh,0feh,0ffh,0ffh,0dbh,0d7h,0c6h,020h,0ffh,0fdh,0ffh,0fah,0bdh,05eh,098h,064h,0ffh,07fh,0afh,0feh,0c5h,06eh,0b6h,041h,0ffh,0ffh,0ffh,06fh,089h,05ch,05ch,0e8h	; b420  ....... .....^.d.....n.A...o.\\.
	defb 0ffh,0f7h,0fdh,077h,063h,0efh,02eh,040h,0ffh,0ffh,03fh,0efh,07ch,0ech,06bh,059h,0ffh,0ffh,0fbh,0fdh,06ch,0ddh,0cfh,02dh,0ffh,07fh,0ffh,0ffh,060h,0feh,0f7h,008h	; b440  ...wc..@..?.|.kY....l..-....`...
	defb 0efh,0ffh,0afh,0ffh,07ah,0f7h,00ah,015h,0ffh,0ffh,0ffh,0ffh,0a3h,06fh,054h,064h,0ffh,0ffh,07fh,03fh,05fh,097h,092h,0b3h,0ffh,07fh,0ffh,0ebh,062h,06fh,092h,0c2h	; b460  ....z........oTd...?_.......bo..
	defb 0ffh,0ffh,0ffh,06fh,0d8h,0b7h,07fh,004h,0ffh,0feh,0dfh,0efh,0f5h,0bdh,05ch,061h,0ffh,0ffh,0deh,0ffh,0dbh,04fh,0feh,045h,0ffh,0eeh,0ffh,0ffh,019h,002h,0b8h,030h	; b480  ...o..........\a.....O.E.......0
	defb 0ffh,0bfh,0fdh,0dfh,0fah,0fdh,0bbh,021h,0ffh,0ffh,0ffh,0dbh,0cah,05fh,06bh,001h,0ffh,0dfh,0beh,0efh,04dh,0d7h,0deh,0bbh,0ffh,07fh,0f7h,079h,0b3h,02dh,0c6h,0a0h	; b4a0  .......!....._k.....M......y.-..
	defb 0ffh,0ffh,0ffh,0ffh,072h,01fh,08eh,07ch,0ffh,0dfh,0fbh,0ffh,0cch,0bdh,0deh,028h,0ffh,0bfh,0ffh,0bdh,07bh,074h,0f6h,00ch,0ffh,037h,07fh,0fdh,030h,02eh,000h,030h	; b4c0  ....r..|.......(....{t...7..0..0
	defb 0ffh,0ffh,0ffh,0d6h,0f1h,02ah,0dfh,0f5h,0ffh,0ffh,0f7h,0beh,036h,0f3h,02bh,044h,0ffh,0bfh,0bfh,0ffh,0dch,0abh,015h,0f7h,0ffh,07fh,0bbh,0ffh,0e1h,01bh,054h,020h	; b4e0  .....*......6.+D..............T
	defb 0ffh,00fh,08fh,0d0h,001h,020h,004h,040h,0ffh,087h,0c9h,071h,005h,004h,011h,078h,0ffh,0ceh,0e6h,018h,044h,01ch,008h,0d0h,0ffh,0fdh,0d0h,0bch,003h,000h,000h,0ddh	; b500  ..... .@...q...x....D...........
	defb 0ffh,06ah,0a7h,059h,031h,022h,011h,0e9h,0ffh,037h,0bfh,084h,0c0h,088h,060h,0d6h,0ffh,079h,0fdh,014h,000h,028h,000h,0f4h,0ffh,0b1h,00ch,08dh,020h,028h,016h,0bbh	; b520  .j.Y1"...7....`..y...(...... (..
	defb 0ffh,09fh,093h,039h,000h,020h,0a2h,000h,0ffh,066h,0bbh,040h,040h,044h,040h,0ddh,0ffh,0bfh,03ch,089h,041h,011h,070h,000h,0ffh,07dh,00dh,080h,031h,000h,082h,0b9h	; b540  ...9. ...f.@@D@...<.A.p..}..1...
	defb 0ffh,0bdh,0afh,0e8h,080h,04ch,00eh,045h,0ffh,0fbh,0abh,066h,021h,0e8h,000h,0fch,0ffh,07fh,0bfh,0d3h,0c4h,080h,081h,0dch,0ffh,0bfh,0a1h,078h,000h,0c2h,003h,0fdh	; b560  .....L.E...f!..............x....
	defb 0ffh,03fh,0e7h,020h,003h,0c8h,020h,000h,0ffh,0e1h,0deh,006h,000h,002h,080h,0f9h,0ffh,085h,033h,00bh,008h,01ch,000h,040h,0ffh,09bh,0a5h,0bfh,040h,010h,023h,0d5h	; b580  .?. .. ...........3....@....@.#.
	defb 0ffh,093h,0ffh,027h,085h,008h,00dh,080h,0ffh,035h,07fh,0c1h,000h,000h,080h,0fdh,0ffh,02fh,0a7h,000h,061h,004h,002h,02ch,0ffh,0eah,0eah,026h,08ch,008h,000h,0ebh	; b5a0  ...'.....5......./..a..,...&....
	defb 0ffh,0d3h,0e7h,011h,001h,024h,0a9h,080h,0ffh,0ffh,03ch,007h,0d0h,001h,019h,01fh,0ffh,0cbh,0efh,051h,042h,010h,090h,08ah,0ffh,0f5h,077h,0a5h,022h,0c7h,000h,0efh	; b5c0  .....$....<........QB.....w."...
	defb 0ffh,0ddh,0bfh,05dh,086h,084h,004h,0c8h,0ffh,00dh,0efh,022h,007h,000h,010h,0f7h,0ffh,0afh,02fh,054h,002h,035h,091h,0f8h,0ffh,0d9h,03bh,045h,001h,001h,000h,0efh	; b5e0  ...]......."....../T.5.....E....
	defb 0ffh,0ffh,0f7h,0ffh,07bh,0ebh,0ffh,040h,0ffh,01fh,0efh,0f7h,0f3h,0b7h,00dh,0e8h,0ffh,0cah,0f6h,0ffh,0bfh,07fh,0f6h,041h,0ffh,0ffh,06fh,0ffh,0b0h,07dh,057h,004h	; b600  ....{..@...............A..o..}W.
	defb 0ffh,0f3h,0efh,0f7h,0e5h,0fdh,0f7h,01ah,0ffh,08eh,0feh,07ah,00ch,0b4h,06fh,0c6h,0ffh,036h,09fh,09eh,07ah,0aah,0a7h,001h,0ffh,0b5h,07ch,0efh,0e3h,0ffh,0aeh,052h	; b620  ...........z..o..6..z.....|....R
	defb 0ffh,0beh,0dfh,0fbh,082h,036h,0ffh,004h,0ffh,0ffh,0dfh,0ffh,0ffh,0ech,07dh,014h,0ffh,0bfh,0ffh,0b7h,0a7h,0bfh,0b2h,040h,0ffh,07ch,09fh,07fh,07bh,0ffh,074h,002h	; b640  .....6........}........@.|..{.t.
	defb 0ffh,0f7h,0ffh,0f8h,0efh,04bh,06fh,000h,0ffh,05dh,0cdh,0bfh,0bdh,0a5h,0b7h,089h,0ffh,0f7h,0d0h,09fh,0f7h,07bh,0ebh,010h,0ffh,0d7h,0fch,0bfh,07fh,0f5h,0ffh,084h	; b660  .....Ko..]...........{..........
	defb 0ffh,0bdh,0fbh,0ffh,0fdh,01fh,01fh,02ch,0ffh,0beh,0f1h,0fdh,072h,0d2h,08bh,000h,0ffh,0dbh,0ffh,0ffh,079h,0ffh,0ffh,000h,0ffh,0bbh,0ffh,0dfh,0b3h,079h,0ffh,002h	; b680  .......,....r.......y........y..
	defb 0ffh,05fh,0bfh,0f7h,0b1h,05fh,0beh,0c0h,0ffh,067h,06dh,0ffh,0f3h,0dfh,03ah,00ah,0ffh,0ffh,0ffh,0dfh,07eh,07ah,076h,010h,0ffh,06fh,03fh,07fh,03fh,0ceh,0e2h,004h	; b6a0  ._..._...gm...:.....~zv..o?.?...
	defb 0ffh,02fh,0ebh,01bh,0c5h,0ddh,073h,08bh,0ffh,07dh,0edh,07fh,0f2h,0bfh,0f7h,052h,0ffh,0bfh,0f7h,0efh,0b2h,0edh,02bh,000h,0ffh,09fh,0dfh,0ffh,09dh,0ffh,03bh,00ch	; b6c0  ./....s..}.....R......+.........
	defb 0ffh,07fh,0e6h,06fh,067h,0d9h,0f2h,009h,0ffh,0fdh,077h,0efh,047h,0adh,0edh,0f4h,0ffh,0fdh,0ffh,0f3h,0f7h,0eeh,06fh,000h,0ffh,0bfh,07fh,0feh,0beh,0ffh,05dh,048h	; b6e0  ...og.....w.G.........o.......]H
	defb 0ffh,003h,01ah,000h,003h,088h,000h,0e5h,0ffh,013h,0ceh,024h,08bh,090h,006h,0fah,0ffh,01eh,052h,011h,005h,0a1h,000h,0f9h,0ffh,0adh,04eh,002h,004h,0a8h,089h,0fdh	; b700  ...........$......R.......N.....
	defb 0ffh,096h,002h,036h,00ah,0e0h,08eh,0fch,0ffh,0ech,049h,044h,068h,000h,080h,0ffh,0ffh,0a8h,0c2h,084h,000h,049h,091h,0efh,0ffh,095h,00ah,048h,080h,050h,052h,0fdh	; b720  ...6......IDh........I.....H.PR.
	defb 0ffh,011h,0c9h,040h,091h,002h,018h,0e9h,0ffh,02bh,039h,0c9h,02fh,005h,00dh,0ffh,0ffh,090h,0ddh,000h,052h,0c9h,000h,0fbh,0ffh,0abh,064h,001h,0aah,04bh,089h,0ffh	; b740  ...@.....+9./.......R.....d..K..
	defb 0ffh,084h,0cdh,002h,03eh,080h,008h,0feh,0ffh,082h,092h,002h,01dh,0b0h,058h,0ffh,0ffh,029h,018h,002h,020h,0a3h,048h,0ffh,0ffh,09ch,045h,012h,009h,015h,0a0h,07fh	; b760  ....>.........X..).. .H...E.....
	defb 0ffh,008h,02ah,000h,024h,008h,008h,0d5h,0ffh,03ah,030h,023h,0c3h,040h,035h,0ffh,0ffh,048h,070h,00eh,086h,049h,0c9h,0ffh,0ffh,018h,048h,029h,012h,041h,084h,0feh	; b780  ..*.$....:0#.@5..Hp..I....H).A..
	defb 0ffh,02dh,00bh,005h,002h,090h,009h,0ceh,0ffh,0abh,030h,024h,06ah,0b4h,001h,0ffh,0ffh,020h,083h,062h,01ah,098h,024h,0fbh,0ffh,071h,0d1h,032h,047h,01ch,004h,0ffh	; b7a0  .-........0$j.... .b..$..q.2G...
	defb 0ffh,088h,0c9h,01ah,080h,098h,0cdh,0d8h,0ffh,0bch,0c8h,042h,02eh,017h,012h,0ffh,0ffh,073h,0c5h,080h,084h,060h,030h,0feh,0ffh,0a2h,086h,044h,044h,006h,040h,0ffh	; b7c0  ...........B.....s...`0....DD.@.
	defb 0ffh,062h,041h,000h,011h,005h,024h,0f3h,0ffh,02ch,008h,004h,0f1h,0b6h,00ch,0efh,0ffh,009h,06ah,042h,004h,006h,0c1h,0ffh,0ffh,0a1h,083h,008h,041h,032h,0d0h,0afh	; b7e0  .bA...$..,........jB........A2..
	defb 000h,0feh,0f7h,0ffh,03ch,0fdh,0adh,0ffh,000h,0efh,0ffh,0ffh,078h,07dh,0b6h,0ffh,000h,0feh,0bfh,0ffh,051h,073h,0a9h,0ffh,000h,0ffh,0d7h,0ffh,062h,07ah,0deh,0ffh	; b800  ....<.......x}......Qs......bz..
	defb 000h,0f7h,0ffh,0f7h,003h,07dh,0efh,0ffh,000h,05fh,0f7h,0ffh,0f3h,07ch,0feh,0ffh,000h,0ffh,0feh,0feh,031h,03bh,0f7h,0ffh,000h,06fh,0feh,0f7h,032h,0dfh,0e7h,0ffh	; b820  .....}..._...|......1....o..2...
	defb 000h,0ffh,0feh,0ffh,057h,0f9h,07bh,0ffh,000h,0ffh,0cdh,0ffh,01eh,0ffh,05fh,0ffh,000h,0bfh,0e7h,0dfh,061h,0fah,0dah,0ffh,000h,0bfh,0bdh,0ffh,0a5h,01bh,09fh,0ffh	; b840  ....W.{......._.....a...........
	defb 000h,0ffh,0fdh,0bfh,062h,0c6h,0dfh,0ffh,000h,0ffh,0dfh,0fdh,04ah,06fh,0deh,0ffh,000h,0ffh,0f7h,0bdh,02fh,0d1h,07eh,0ffh,000h,07fh,0ffh,0ffh,0ebh,0dfh,0dbh,0ffh	; b860  ....b.......Jo....../.~.........
	defb 000h,0f7h,0fdh,0dbh,08ch,05fh,08fh,0ffh,000h,0ffh,0fdh,0ffh,06dh,07dh,04eh,0ffh,000h,017h,0dfh,0ffh,069h,0dfh,04bh,0ffh,000h,0ffh,0f7h,0ffh,09eh,0cdh,0feh,0ffh	; b880  ....._......m}N.....i.K.........
	defb 000h,0feh,0f7h,0feh,05ch,0b5h,0b5h,0ffh,000h,0f3h,0afh,0efh,0cbh,03fh,07ah,0ffh,000h,0ffh,0b5h,0ffh,086h,0d3h,0dbh,0ffh,000h,0ffh,0ffh,0ffh,09fh,067h,06bh,0ffh	; b8a0  ....\........?z..............gk.
	defb 000h,0bfh,0dfh,06fh,027h,0d5h,05bh,0ffh,000h,0ffh,07fh,0ffh,0f6h,04bh,0fch,0ffh,000h,0fbh,0ffh,0efh,0b8h,097h,037h,0ffh,000h,0ffh,077h,0ffh,03bh,0d1h,0ffh,0ffh	; b8c0  ...o'.[......K........7...w.....
	defb 000h,0bbh,0ffh,0ech,0e9h,0c7h,037h,0ffh,000h,0efh,0f7h,07bh,08dh,07eh,012h,0ffh,000h,0fdh,077h,0ffh,070h,057h,08fh,0ffh,000h,0ffh,077h,0ffh,0a6h,0bch,07eh,0ffh	; b8e0  ......7....{.~....w.pW....w...~.
	defb 0ffh,018h,015h,040h,000h,00dh,012h,0ffh,0ffh,05ah,0b6h,008h,038h,009h,002h,0ffh,0ffh,0e4h,047h,013h,040h,088h,00ch,0ffh,0ffh,03eh,0b4h,083h,0a8h,009h,0b0h,0ffh	; b900  ...@.....Z..8.....G.@....>......
	defb 0ffh,08dh,037h,0ech,0e0h,028h,022h,0ffh,0ffh,049h,04fh,020h,044h,058h,000h,0ffh,0ffh,061h,034h,029h,060h,002h,041h,0ffh,0ffh,0ceh,014h,0f8h,022h,000h,084h,0ffh	; b920  ..7..("..IO DX...a4)`.A....."...
	defb 0ffh,002h,047h,008h,002h,00ah,02ch,0f7h,0ffh,0e6h,0d6h,094h,0b4h,010h,016h,0ffh,0ffh,066h,014h,0a5h,040h,008h,001h,0ffh,0ffh,06ah,0d5h,03fh,010h,011h,051h,0ffh	; b940  ..G...,..........f..@....j.?..Q.
	defb 0ffh,0b9h,0d5h,0c6h,001h,014h,013h,0ffh,0ffh,046h,0a7h,035h,004h,065h,048h,0ffh,0ffh,042h,054h,000h,088h,028h,042h,0ffh,0ffh,076h,0a5h,024h,044h,048h,0d8h,0ffh	; b960  .........F.5.eH..BT..(B..v.$DH..
	defb 0ffh,05fh,0f5h,075h,020h,000h,000h,0e6h,0ffh,0e1h,075h,03ah,02eh,050h,002h,0ffh,0ffh,09ah,045h,092h,000h,090h,047h,0ffh,0ffh,0f0h,056h,0d3h,043h,042h,03fh,0ffh	; b980  ._.u .....u:.P....E...G...V.CB?.
	defb 0ffh,02dh,0f5h,09bh,008h,008h,080h,0e7h,0ffh,09eh,045h,070h,010h,040h,070h,0ffh,0ffh,018h,02ch,01eh,000h,0a0h,090h,0ffh,0ffh,0ddh,064h,0f0h,000h,085h,014h,0ffh	; b9a0  .-........Ep.@p...,.......d.....
	defb 0ffh,0f1h,06eh,088h,064h,08ah,0e3h,0ffh,0ffh,054h,097h,0d8h,000h,005h,02ch,0ffh,0ffh,075h,005h,00dh,000h,054h,020h,0ffh,0ffh,022h,015h,0a4h,000h,023h,000h,0ffh	; b9c0  ..n.d....T....,..u...T .."...#..
	defb 0ffh,00dh,027h,04ch,058h,041h,04ah,0ffh,0ffh,0bdh,084h,0eeh,046h,041h,090h,0ffh,0ffh,0c8h,07fh,000h,004h,000h,009h,0ffh,0ffh,00ah,0c5h,000h,008h,019h,080h,0ffh	; b9e0  ..'LXAJ.....FA..................
	defb 000h,0ffh,0feh,0cdh,05dh,0f6h,0fbh,0ffh,000h,0feh,0f7h,0dfh,046h,0fbh,0fbh,0ffh,000h,0f7h,09ch,0bfh,07ch,0e3h,03eh,0ffh,000h,02eh,0fah,0bfh,07fh,0d5h,0e5h,0ffh	; ba00  ....].......F.......|.>.........
	defb 000h,0e9h,0eeh,0f9h,05bh,0b7h,01eh,0ffh,001h,0ffh,0b1h,09fh,041h,06fh,0fbh,0ffh,000h,07fh,0e2h,05bh,055h,062h,0dah,0ffh,000h,0fdh,0fdh,0efh,0f2h,0ffh,0efh,0ffh	; ba20  ....[.......Ao.....[Ub..........
	defb 000h,0fdh,0f7h,07eh,0dbh,0f0h,0dah,0ffh,000h,0bfh,07ch,0fah,0fch,0edh,07eh,0ffh,000h,0f7h,07fh,0ffh,0efh,017h,0feh,0ffh,000h,0feh,0feh,0ffh,0e7h,069h,0d4h,0ffh	; ba40  ...~......|...~..............i..
	defb 000h,0feh,0e7h,0dfh,0ech,0dbh,0b8h,0ffh,001h,0ffh,0f7h,09bh,05fh,09bh,0fbh,0ffh,000h,06bh,03dh,0dfh,00eh,075h,05bh,0ffh,000h,071h,0dah,059h,0b7h,0deh,0f7h,0ffh	; ba60  ............_....k=..u[..q.Y....
	defb 000h,07eh,05eh,03fh,0bfh,058h,0bfh,0ffh,000h,0bbh,0efh,0fbh,07fh,05eh,0feh,0ffh,000h,0f6h,0feh,057h,048h,0fah,0dfh,0ffh,000h,0ech,066h,0cbh,05dh,0a2h,076h,0ffh	; ba80  .~^?.X.......^.....WH.....f.].v.
	defb 000h,0f7h,0eeh,06dh,073h,0f6h,06ch,0ffh,000h,0bfh,06ch,04eh,07fh,0ebh,0c4h,0ffh,000h,035h,079h,0ffh,06fh,0cbh,0e8h,0ffh,000h,0beh,096h,0fbh,02dh,0ffh,05fh,0ffh	; baa0  ...ms.l...lN.....5y.o.......-._.
	defb 000h,0ffh,0f7h,0feh,01fh,07dh,0f7h,0ffh,000h,0fbh,0f7h,07fh,0efh,0f9h,087h,0ffh,000h,07fh,0dch,0dfh,06fh,0f7h,0f4h,0ffh,000h,0beh,0f7h,0ffh,07fh,0bdh,0ffh,0ffh	; bac0  .....}..............o...........
	defb 000h,0ffh,0f9h,0dfh,0fbh,0ech,06fh,0ffh,000h,0fbh,0ebh,0bfh,0feh,05eh,0fbh,0ffh,000h,0f7h,0f9h,037h,057h,0deh,0fdh,0ffh,000h,0efh,0beh,0ddh,0f5h,0f1h,0ffh,0ffh	; bae0  ......o......^.....7W...........
	defb 0ffh,030h,0a9h,000h,000h,0b4h,03fh,0ffh,0ffh,000h,044h,00eh,00bh,049h,0a2h,0ffh,0ffh,022h,016h,021h,000h,0e8h,004h,0ffh,0ffh,015h,0e5h,0a9h,0d2h,054h,001h,0ffh	; bb00  .0....?...D..I...".!.........T..
	defb 0ffh,060h,091h,001h,051h,05ch,082h,0ffh,0ffh,0a8h,03ch,00ah,049h,039h,015h,0ffh,0ffh,052h,068h,0c5h,0d2h,010h,038h,0ffh,0ffh,000h,0a4h,00fh,000h,069h,020h,0ffh	; bb20  .`..Q\....<.I9...Rh...8......i .
	defb 020h,000h,081h,000h,000h,020h,018h,0ffh,0ffh,047h,008h,042h,006h,068h,0c1h,0ffh,0ffh,035h,0ach,00eh,0d8h,0a0h,003h,0ffh,0ffh,043h,089h,07dh,004h,001h,092h,0ffh	; bb40   .... ...G.B.h...5.......C.}....
	defb 0ffh,094h,048h,008h,0cdh,033h,058h,0ffh,0ffh,0e3h,0b8h,088h,060h,044h,0a0h,0ffh,0ffh,00ch,0a6h,080h,000h,020h,05dh,0ffh,0ffh,0a1h,05ah,002h,022h,006h,070h,0ffh	; bb60  ..H..3X.....`D....... ]...Z.".p.
	defb 0ffh,020h,000h,0e0h,020h,030h,040h,0ffh,0ffh,001h,061h,089h,019h,094h,013h,0ffh,0ffh,002h,055h,000h,040h,043h,050h,0ffh,0ffh,005h,075h,0e0h,003h,0e0h,013h,0ffh	; bb80  . .. 0@...a.......U.@CP...u.....
	defb 0ffh,001h,068h,084h,084h,028h,089h,0ffh,0ffh,002h,0a8h,063h,041h,029h,022h,0ffh,0ffh,0b2h,0c1h,0c6h,013h,00ch,043h,0ffh,0ffh,001h,0eah,004h,0d0h,020h,024h,0ffh	; bba0  ..h..(.....cA)".......C...... $.
	defb 000h,000h,020h,000h,000h,000h,010h,0ffh,0ffh,042h,087h,019h,0c0h,0d4h,043h,0ffh,004h,000h,000h,000h,000h,000h,020h,0ffh,0ffh,006h,052h,04dh,050h,081h,015h,0ffh	; bbc0  .. ......B....C....... ...RMP...
	defb 0ffh,014h,009h,000h,048h,003h,04ch,0ffh,0ffh,014h,061h,000h,000h,099h,021h,0ffh,0ffh,090h,0b2h,014h,090h,087h,0cfh,0ffh,07fh,0c4h,0c8h,0c8h,04ah,0e0h,0efh,0ffh	; bbe0  ....H.L...a...!.............J...
	defb 000h,0ffh,077h,0f7h,0b9h,0abh,09ah,07fh,000h,07eh,0feh,0bfh,0bdh,0ffh,0fdh,0ffh,000h,0dfh,0d6h,0ffh,0bfh,0feh,0c7h,0ffh,000h,0f7h,0ffh,0fbh,066h,0efh,06dh,0ffh	; bc00  ..w......~..................f.m.
	defb 000h,07fh,0efh,066h,008h,0a7h,0a0h,0ffh,000h,05fh,0dfh,0dch,0e3h,09eh,0fch,0ffh,000h,0fbh,0feh,07fh,01ch,0efh,0d9h,0ffh,000h,0feh,0ffh,0feh,045h,0f9h,0f9h,0ffh	; bc20  ...f....._..................E...
	defb 000h,0efh,0fdh,07fh,0fbh,0f5h,0d9h,0ffh,000h,0f9h,0f7h,0bfh,0c8h,07fh,0ach,0ffh,000h,0ffh,0fdh,0ffh,0bfh,0bfh,06dh,0ffh,000h,0dfh,0fbh,0f7h,06fh,07fh,0cch,0ffh	; bc40  ......................m.....o...
	defb 000h,0cfh,0fdh,0efh,0ffh,0fdh,0b7h,0ffh,000h,07fh,0ffh,0aeh,077h,0fbh,0eeh,0ffh,000h,0efh,07fh,0bfh,0b6h,06fh,0f7h,0ffh,000h,06fh,0ffh,0dfh,036h,0e4h,0fdh,0ffh	; bc60  ............w........o...o..6...
	defb 000h,0a7h,0ffh,0f7h,0d7h,0dfh,0f3h,0ffh,000h,0ffh,0bfh,0bfh,09bh,0dfh,0dfh,0ffh,000h,07eh,0dfh,0feh,02fh,0fdh,06dh,0ffh,000h,0eeh,0bdh,0ffh,09dh,0ffh,077h,0ffh	; bc80  .................~../.m.......w.
	defb 000h,0fdh,0ffh,0bfh,08ah,0a5h,0b7h,0ffh,000h,0fbh,0f7h,0ddh,0ceh,0efh,0d1h,07fh,000h,0ffh,07fh,0d3h,0a5h,0efh,0ddh,0ffh,000h,03dh,0afh,03fh,062h,0beh,0fbh,0ffh	; bca0  .........................=.?b...
	defb 000h,09fh,0ffh,0feh,0c8h,07dh,05ah,0ffh,000h,0bfh,0dfh,0dfh,0bfh,00fh,046h,0ffh,000h,0bdh,0ffh,07fh,0aeh,04bh,0b8h,0ffh,000h,0beh,0efh,0deh,069h,0bfh,06dh,0ffh	; bcc0  .....}Z.......F......K......i.m.
	defb 000h,0bdh,0f5h,0ffh,0f7h,0bfh,0bdh,0ffh,000h,06eh,0fdh,0ffh,01fh,0cch,039h,0ffh,000h,03dh,0dfh,0fbh,0ffh,0bfh,0d2h,0ffh,000h,07fh,0ffh,0ffh,03fh,0f9h,0ffh,0ffh	; bce0  .........n....9..=..........?...
	defb 0ffh,028h,079h,000h,000h,000h,040h,0c5h,0ffh,0c7h,0ddh,020h,002h,004h,046h,0ffh,0ffh,0bbh,002h,060h,054h,0dch,000h,05eh,0ffh,086h,0f1h,0ech,028h,0c2h,008h,0ffh	; bd00  .(y...@.... ..F....`T..^....(...
	defb 0ffh,01ah,071h,090h,083h,08ch,062h,0ceh,0ffh,061h,0b6h,007h,082h,0e9h,020h,0ffh,0ffh,018h,0bdh,00ah,0b8h,078h,001h,0dfh,0ffh,053h,0a3h,062h,000h,088h,080h,0ffh	; bd20  ..q...b..a.... ......x...S.b....
	defb 0ffh,0eah,088h,000h,092h,028h,005h,0c3h,0ffh,06eh,09bh,028h,002h,0a0h,094h,0ffh,0ffh,0dbh,067h,042h,080h,001h,000h,0fdh,0ffh,08bh,09eh,011h,000h,008h,011h,0ffh	; bd40  .....(...n.(......gB............
	defb 0ffh,08eh,00eh,001h,000h,051h,028h,0dfh,0ffh,0b3h,090h,0b0h,095h,09ah,020h,0ffh,0ffh,06bh,01ch,018h,001h,056h,035h,0bfh,0ffh,088h,085h,002h,080h,080h,000h,0ffh	; bd60  .....Q(....... ..k...V5.........
	defb 0ffh,083h,0f2h,052h,083h,029h,002h,0f9h,0ffh,032h,0b9h,014h,000h,09dh,000h,0ffh,0ffh,029h,0b0h,080h,000h,0a4h,000h,0ffh,0ffh,0c8h,08ch,01eh,020h,025h,015h,0ffh	; bd80  ...R.)...2.......).......... %..
	defb 0ffh,0d0h,08eh,030h,030h,029h,000h,0ech,0ffh,069h,0efh,000h,080h,044h,00dh,0ffh,0ffh,0bbh,07bh,083h,0e4h,03ah,024h,0efh,0ffh,0b9h,0d7h,002h,080h,042h,000h,0ffh	; bda0  ...00)...i...D....{..:$......B..
	defb 0ffh,0ech,0bfh,02ah,012h,000h,059h,0cch,0ffh,047h,0aeh,051h,090h,0d4h,001h,0ffh,0ffh,00fh,0b9h,015h,002h,086h,04ch,07bh,0ffh,0a8h,0d7h,021h,041h,03bh,0b0h,0ffh	; bdc0  ...*..Y..G.Q..........L{...!A...
	defb 0ffh,0b4h,01eh,057h,047h,040h,01ch,0fbh,0ffh,0cdh,0ebh,004h,043h,041h,001h,0fbh,0ffh,0ach,0b6h,004h,0d0h,00fh,028h,0dfh,0ffh,0eeh,05ch,001h,08bh,008h,000h,07fh	; bde0  ...WG@......CA........(...\.....
	defb 000h,0bdh,0ebh,0fdh,0fah,0ffh,0c7h,0ffh,020h,037h,0efh,0fdh,0feh,0fbh,06eh,0ffh,000h,03fh,0fah,06dh,0b2h,0d4h,047h,0ffh,000h,01fh,0bfh,0f3h,0efh,0ffh,03dh,0ffh	; be00  ........ 7....n..?.m..G.......=.
	defb 000h,0dah,06bh,0d2h,0a8h,0bdh,0efh,0ffh,000h,0f2h,0dfh,0efh,0fah,03bh,0bbh,0ffh,000h,0bfh,0cfh,0fbh,05fh,0f7h,0bfh,0ffh,002h,0feh,07fh,0afh,0f5h,0ffh,063h,0ffh	; be20  ..k................._.........c.
	defb 000h,06fh,0bbh,075h,02ch,05fh,06bh,0ffh,000h,07fh,0afh,0c9h,0ffh,07fh,0eeh,0ffh,000h,03fh,0d7h,0efh,0b7h,0fbh,068h,0ffh,000h,07fh,0e3h,08dh,0d6h,05fh,068h,07fh	; be40  .o.u,_k..........?....h......_h.
	defb 000h,0ffh,0d7h,0dfh,05bh,0efh,056h,0ffh,004h,0f9h,0e6h,0afh,0b8h,0f7h,077h,07fh,000h,0f2h,0eeh,07eh,0d9h,0eeh,0ffh,0ffh,000h,0efh,07fh,07fh,0b3h,0ffh,0ffh,0ffh	; be60  ....[.V.......w....~............
	defb 000h,0fdh,0f5h,0dfh,0edh,0b7h,08dh,07fh,000h,05bh,0feh,0ddh,0c7h,0ffh,07fh,0ffh,000h,0dfh,0fdh,0bah,0fch,08fh,037h,07fh,000h,0eeh,0bdh,0feh,05fh,0ffh,0edh,07fh	; be80  .........[............7....._...
	defb 000h,07fh,070h,0efh,07eh,0ceh,0f7h,0ffh,000h,07fh,09bh,07dh,0edh,03fh,0deh,0ffh,000h,02fh,0efh,0f5h,0bfh,077h,03eh,07fh,000h,09bh,0e7h,09ah,0fah,0e7h,0aeh,0ffh	; bea0  ..p.~......}.?.../...w>.........
	defb 000h,0d6h,0bbh,0bch,0c4h,0f7h,056h,07fh,000h,0d5h,0dbh,09dh,0b5h,0dfh,07ah,0ffh,000h,09fh,06fh,0dfh,037h,06eh,0feh,0ffh,000h,05fh,0dbh,0fah,077h,0ffh,0fbh,0ffh	; bec0  ......V.......z...o.7n..._..w...
	defb 000h,05fh,06bh,09dh,0deh,0ffh,08ah,0ffh,000h,0b2h,0edh,0eeh,07dh,0feh,0afh,0ffh,002h,047h,0a8h,0beh,0e4h,07dh,03fh,0ffh,004h,063h,0ddh,06ch,0b1h,0ffh,05fh,0ffh	; bee0  ._k.........}....G...}?..c.l.._.
	defb 0ffh,021h,021h,004h,06bh,0b1h,005h,0feh,0ffh,033h,0c6h,000h,0c0h,00fh,001h,0ffh,0ffh,09dh,0c0h,000h,008h,045h,086h,0ffh,0ffh,0b6h,001h,021h,092h,0c9h,042h,0ffh	; bf00  .!!.k....3...........E.....!..B.
	defb 0ffh,00fh,080h,000h,000h,042h,004h,0ffh,0ffh,00fh,095h,000h,092h,018h,000h,0ffh,0ffh,019h,003h,018h,082h,006h,0cch,0ffh,0ffh,085h,083h,0a8h,073h,0fbh,002h,0ffh	; bf20  .....B......................s...
	defb 0cfh,000h,000h,040h,000h,0ffh,000h,0b8h,0ffh,08ch,0d5h,005h,042h,084h,021h,07fh,0ffh,0aeh,00ah,002h,088h,047h,001h,0ffh,0ffh,0b0h,0ceh,02ch,0a2h,047h,084h,0ffh	; bf40  ...@........B.!......G.....,.G..
	defb 0ffh,0b0h,014h,010h,0a8h,030h,028h,0ffh,0ffh,040h,0e0h,01ch,090h,0a0h,08ah,0ffh,0ffh,000h,0a4h,008h,002h,008h,0b2h,0ffh,0ffh,011h,00eh,042h,0a0h,0c0h,041h,0ffh	; bf60  .....0(..@.................B..A.
	defb 0ffh,001h,00bh,020h,008h,0c6h,088h,0eeh,0ffh,086h,016h,004h,0b9h,004h,064h,07fh,0ffh,0c0h,030h,000h,040h,0e0h,048h,0ffh,0ffh,04eh,024h,008h,0b8h,020h,03ah,0ffh	; bf80  ... ..........d...0.@.H..N$.. :.
	defb 0ffh,027h,040h,004h,000h,040h,000h,07eh,0ffh,008h,042h,000h,00ch,0c9h,0e7h,07fh,0ffh,006h,050h,000h,016h,09ch,024h,0ffh,0ffh,094h,034h,03ch,003h,015h,024h,0ffh	; bfa0  .'@..@.~..B.......P...$...4<..$.
	defb 0ffh,000h,008h,000h,080h,004h,000h,0c0h,0ffh,0b9h,0d4h,030h,080h,080h,011h,07fh,0ffh,000h,000h,000h,000h,040h,000h,0ffh,0ffh,0c1h,0a1h,044h,000h,008h,02bh,0ffh	; bfc0  ...........0.........@.....D..+.
	defb 0ffh,031h,018h,000h,008h,01ah,08ah,0ffh,0ffh,038h,0c0h,054h,042h,004h,0a8h,07fh,0ffh,073h,069h,001h,082h,0d0h,033h,0ffh,07dh,081h,040h,0b0h,0e2h,073h,001h,07fh	; bfe0  .1.......8.TB....si...3.}.@..s..
