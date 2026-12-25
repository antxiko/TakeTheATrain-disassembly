; ==========================================================================
; Take the A Train - Artdink / Pony Canyon - MSX2 - MegaROM de 128 KB (ASCII 16 KB) con RAM con pila
; Banco 3
; ==========================================================================
; Los trozos de este banco, en el orden en que estan en la ROM. Cada uno se ensambla aparte, con su org:
;   b03_3E00  ROM 0C000-0EFFF, corre o se lee en 3E00: codigo que b00:4182 copia a la RAM, a 0x3E00
;   b03       ROM 0F000-0FFFF, corre o se lee en B000: el resto del banco

;#### TROZO b03_3E00
; ==========================================================================
; b03_3E00 - codigo que b00:4182 copia a la RAM, a 0x3E00
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x03e00


; ======================================================================
; CODIGO 0x3e00..0x3f26  (294 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA PARTIDA, EN CODIGO MAQUINA (se copia a la RAM, a 0x3E00) =====
; Una tabla de saltos y las rutinas a las que van. El programa en BASIC no llega aqui directamente: pasa por 0xC780.
; ----------------------------------------------------------------------
v_pinta_fina:		; Copia el dibujo A0 al punto (A1 x 4, A2 x 4) de la pagina C8A4
	jp pinta_fina		;3e00   ; Copia el dibujo A0 al punto
v_pinta_fina_calada:		; Como pinta_fina, pero el color 0 no tapa
	jp pinta_fina_calada		;3e03   ; Como pinta_fina, pero el color 0 no tapa
v_pinta_celda:		; Copia el dibujo A0 a la casilla (A1, A2) de la ventana, salvo que sea uno de los diez camuflados
	jp pinta_celda		;3e06   ; Copia el dibujo A0 a la casilla
v_pinta_celda_calada:		; Como pinta_celda, pero el color 0 no tapa
	jp pinta_celda_calada		;3e09   ; Como pinta_celda, pero el color 0 no tapa
v_nada_3E0C:		; Un `ret`: a el van los huecos de la tabla de saltos
	jp nada		;3e0c   ; Un `ret`
v_nada_3E0F:		; Un `ret`: a el van los huecos de la tabla de saltos
	jp nada		;3e0f   ; Un `ret`
v_guarda_variables:		; Copia 40 variables del BASIC, de BM a T1 del informe, a la ficha 0x7A80
	jp guarda_variables		;3e12   ; Copia 40 variables del BASIC, de BM a T1 del informe, a la ficha 0x7A80
v_recupera_variables:		; Al reves: de 0x7A80 a las variables del BASIC
	jp recupera_variables		;3e15   ; Al reves
v_nada_3E18:		; Un `ret`: a el van los huecos de la tabla de saltos
	jp nada		;3e18   ; Un `ret`
v_borra_pantalla:		; Rellena la pagina 1 entera del color 1
	jp borra_pantalla		;3e1b   ; Rellena la pagina 1 entera del color 1
v_borra_nada:		; Un `ret`: aqui borraba la pantalla el PC-8801
	jp borra_nada		;3e1e   ; Un `ret`
v_borra_panel:		; Borra el panel de la derecha si hace falta
	jp borra_panel		;3e21   ; Borra el panel de la derecha si hace falta
v_borra_lista:		; Borra solo la lista de trenes del panel
	jp borra_lista		;3e24   ; Borra solo la lista de trenes del panel
v_sin_color:		; Un `ret`: ponia el color en otra version
	jp sin_color		;3e27   ; Un `ret`
v_nada_3E2A:		; Un `ret`: a el van los huecos de la tabla de saltos
	jp nada		;3e2a   ; Un `ret`
v_nada_3E2D:		; Un `ret`: a el van los huecos de la tabla de saltos
	jp nada		;3e2d   ; Un `ret`
v_resto_color:		; Restos: llama a la entrada 0xC78C, que tampoco hace nada
	jp resto_color		;3e30   ; Restos
L_3E33:
	jp L_436C		;3e33
v_nada_3E36:		; Un `ret`: a el van los huecos de la tabla de saltos
	jp nada		;3e36   ; Un `ret`
v_nada_3E39:		; Un `ret`: a el van los huecos de la tabla de saltos
	jp nada		;3e39   ; Un `ret`
v_guarda_punteros:		; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	jp guarda_punteros		;3e3c   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
v_recupera_punteros:		; Los saca
	jp recupera_punteros		;3e3f   ; Los saca
v_multiplica:		; DE = D x E, sumando
	jp multiplica		;3e42   ; DE = D x E, sumando
v_resto_borra_filas:		; Restos: escribe B filas de espacios
	jp resto_borra_filas		;3e45   ; Restos
v_altavoz_arriba:		; Sube el bit de la tecla (puerto AA)
	jp altavoz_arriba		;3e48   ; Sube el bit de la tecla
v_altavoz_abajo:		; Lo baja
	jp altavoz_abajo		;3e4b   ; Lo baja
v_pitido:		; B0 ondas en el altavoz del teclado: B1 y B2, lo que duran la mitad de arriba y la de abajo
	jp pitido		;3e4e   ; B0 ondas en el altavoz del teclado
v_pinta_mapa:		; Pinta las 25 filas de la ventana y los trenes que se vean
	jp pinta_mapa		;3e51   ; Pinta las 25 filas de la ventana y los trenes que se vean
v_mueve_ventana:		; Sube o baja la ventana ocho filas
	jp mueve_ventana		;3e54   ; Sube o baja la ventana ocho filas
v_pinta_tren:		; Borra la casilla que deja el tren y pinta sus dos coches
	jp pinta_tren		;3e57   ; Borra la casilla que deja el tren y pinta sus dos coches
v_trenes_en:		; MF = cuantos trenes tocan la casilla (A1, A2), y los repinta
	jp trenes_en		;3e5a   ; MF = cuantos trenes tocan la casilla
v_teclas_generales:		; Las teclas que valen siempre, el fin del plazo y el paso al tren siguiente
	jp teclas_generales		;3e5d   ; Las teclas que valen siempre, el fin del plazo y el paso al tren siguiente
v_avanza_reloj:		; Media hora mas; a medianoche cierra las cuentas del dia
	jp avanza_reloj		;3e60   ; Media hora mas
v_nada_3E63:		; Un `ret`: a el van los huecos de la tabla de saltos
	jp nada		;3e63   ; Un `ret`
v_color_de_ahora:		; Pone el color del suelo que toca a la hora que es
	jp color_de_ahora		;3e66   ; Pone el color del suelo que toca a la hora que es
v_mueve_tren:		; Un paso de un tren: la salida, la via, los puntos y la estacion
	jp mueve_tren		;3e69   ; Un paso de un tren
v_nada_3E6C:		; Un `ret`: a el van los huecos de la tabla de saltos
	jp nada		;3e6c   ; Un `ret`
v_nada_3E6F:		; Un `ret`: a el van los huecos de la tabla de saltos
	jp nada		;3e6f   ; Un `ret`
v_pinta_si_se_ve:		; Pinta A0 en la casilla (A1, A2) del mapa si cae en la ventana
	jp pinta_si_se_ve		;3e72   ; Pinta A0 en la casilla
v_carga_material:		; Coge un monton de 25 railes de la estacion
	jp carga_material		;3e75   ; Coge un monton de 25 railes de la estacion
v_descarga_material:		; Deja 25 railes en la estacion
	jp descarga_material		;3e78   ; Deja 25 railes en la estacion
v_nada_3E7B:		; Un `ret`: a el van los huecos de la tabla de saltos
	jp nada		;3e7b   ; Un `ret`
v_pinta_panel:		; El panel que toque: ajustes de noche, o el de siempre
	jp pinta_panel		;3e7e   ; El panel que toque
v_nada_3E81:		; Un `ret`: a el van los huecos de la tabla de saltos
	jp nada		;3e81   ; Un `ret`
v_panel_con_pitido:		; Pita, borra y pinta el panel de siempre
	jp panel_con_pitido		;3e84   ; Pita, borra y pinta el panel de siempre
v_pinta_carga:		; La carga del tren A, en toneladas: 10 por rail
	jp pinta_carga		;3e87   ; La carga del tren A, en toneladas
v_mira_al_lado:		; MF = lo que hay en el mapa en la direccion MF desde el tren; 255 si cae fuera de la ventana
	jp mira_al_lado		;3e8a   ; MF = lo que hay en el mapa en la direccion MF desde el tren
v_avanza_el_A:		; El tren A da un paso en la direccion M1; si llega a una estacion, carga o descarga
	jp avanza_el_A		;3e8d   ; El tren A da un paso en la direccion M1
v_apunta_punto:		; Da de alta el punto donde esta el tren, si no lo estaba
	jp apunta_punto		;3e90   ; Da de alta el punto donde esta el tren, si no lo estaba
v_borra_punto:		; Da de baja el punto donde esta el tren
	jp borra_punto		;3e93   ; Da de baja el punto donde esta el tren
v_panel_normal:		; El panel de siempre: INS y DEL, la carga y las ordenes
	jp panel_normal		;3e96   ; El panel de siempre
v_marcha_de_noche:		; De noche el tren A sigue por la via en la direccion RJ
	jp marcha_de_noche		;3e99   ; De noche el tren A sigue por la via en la direccion RJ
v_turno_de_noche:		; Con el informe abierto o de noche: mueve el tren A una vez de cada cuatro
	jp turno_de_noche		;3e9c   ; Con el informe abierto o de noche
v_panel_ins_del:		; Las palabras INS y DEL, con la que manda en negativo
	jp panel_ins_del		;3e9f   ; Las palabras INS y DEL, con la que manda en negativo
v_panel_ajustes:		; El panel de los puntos y las estaciones
	jp panel_ajustes		;3ea2   ; El panel de los puntos y las estaciones
v_quita_cursor_ajustes:		; Quita el cursor de los ajustes
	jp quita_cursor_ajustes		;3ea5   ; Quita el cursor de los ajustes
v_turno_de_ajustes:		; Una tecla del modo de ajustes
	jp turno_de_ajustes		;3ea8   ; Una tecla del modo de ajustes
v_cierra_informe:		; Quita el informe y repinta el mapa
	jp cierra_informe		;3eab   ; Quita el informe y repinta el mapa
v_abre_informe:		; Pone en el informe los trenes y sus cargas
	jp abre_informe		;3eae   ; Pone en el informe los trenes y sus cargas
v_refresca_informe:		; Repinta el tren que toca
	jp refresca_informe		;3eb1   ; Repinta el tren que toca
v_informe_dinero:		; Los gastos y los ingresos de hoy
	jp informe_dinero		;3eb4   ; Los gastos y los ingresos de hoy
v_nada_3EB7:		; Un `ret`: a el van los huecos de la tabla de saltos
	jp nada		;3eb7   ; Un `ret`
v_camufla:		; Si la casilla es una de las diez camufladas, DE = lo que se ensena y C881 = 1
	jp camufla		;3eba   ; Si la casilla es una de las diez camufladas, DE = lo que se ensena y C881 = 1
v_nada_3EBD:		; Un `ret`: a el van los huecos de la tabla de saltos
	jp nada		;3ebd   ; Un `ret`
v_nada_3EC0:		; Un `ret`: a el van los huecos de la tabla de saltos
	jp nada		;3ec0   ; Un `ret`
v_coge_el_A:		; Guarda el tren de turno y carga el tren A
	jp coge_el_A		;3ec3   ; Guarda el tren de turno y carga el tren A
v_tecla_ins_del:		; INS y DEL eligen; el espacio cambia de uno a otro. MF = 1 si la tecla es de construir
	jp tecla_ins_del		;3ec6   ; INS y DEL eligen
v_direccion_pedida:		; RD = la cifra de la tecla; MF = lo que hay alli
	jp direccion_pedida		;3ec9   ; RD = la cifra de la tecla
v_levanta_via:		; Quita la via donde esta el tren y la carga
	jp levanta_via		;3ecc   ; Quita la via donde esta el tren y la carga
v_alta_o_baja_punto:		; Segun el dibujo que va a quedar, da de alta o de baja el punto
	jp alta_o_baja_punto		;3ecf   ; Segun el dibujo que va a quedar, da de alta o de baja el punto
v_tiende_via:		; Pone la via A0 donde esta el tren y la descuenta de la carga
	jp tiende_via		;3ed2   ; Pone la via A0 donde esta el tren y la descuenta de la carga
v_empalma:		; Une la via a la que ya habia en la casilla de llegada
	jp empalma		;3ed5   ; Une la via a la que ya habia en la casilla de llegada
v_gasto_marcha:		; 1: un tren que anda
	jp gasto_marcha		;3ed8   ; 1
v_gasto_ajuste:		; 1: cambiar un punto o un horario
	jp gasto_ajuste		;3edb   ; 1
v_gasto_tender:		; 1: tender un rail
	jp gasto_tender		;3ede   ; 1
v_gasto_levantar:		; 2: levantar un rail
	jp gasto_levantar		;3ee1   ; 2
v_gasto_mover_carga:		; 4: cargar o descargar 25 railes en una estacion
	jp gasto_mover_carga		;3ee4   ; 4
v_gasto_material:		; 50: comprar 25 railes en el almacen
	jp gasto_material		;3ee7   ; 50
v_gasto_tren:		; 200: comprar un tren
	jp gasto_tren		;3eea   ; 200
v_gasto_grua:		; 100: retirar un tren accidentado
	jp gasto_grua		;3eed   ; 100
v_gasto_estacion:		; 400: construir una estacion
	jp gasto_estacion		;3ef0   ; 400
v_gasto_quitar_estacion:		; 200: quitar una estacion
	jp gasto_quitar_estacion		;3ef3   ; 200
v_gasto_accidente:		; 1800 mas 51 por pasajero
	jp gasto_accidente		;3ef6   ; 1800 mas 51 por pasajero
v_nada:		; Un `ret`: a el van los huecos de la tabla de saltos
	jp nada		;3ef9   ; Un `ret`
v_danos:		; Lo que cuesta lo que habia en la casilla del accidente, y lo que queda
	jp danos		;3efc   ; Lo que cuesta lo que habia en la casilla del accidente, y lo que queda
v_busca_solar:		; En espiral, la primera casilla vacia o con un campo; MF = 1 si no hay
	jp busca_solar		;3eff   ; En espiral, la primera casilla vacia o con un campo
v_copia_vecinas:		; Las 25 casillas de alrededor, a la matriz S del BASIC
	jp copia_vecinas		;3f02   ; Las 25 casillas de alrededor, a la matriz S del BASIC
v_escribe_mapa:		; Mapa(A1, A2) = A0
	jp escribe_mapa		;3f05   ; Mapa
v_lee_mapa:		; A0 = mapa(A1, A2)
	jp lee_mapa		;3f08   ; A0 = mapa
v_escribe_punto:		; Alta, cambio o baja de una ficha de punto
	jp escribe_punto		;3f0b   ; Alta, cambio o baja de una ficha de punto
v_lee_punto:		; PD = la posicion del punto para el tren PT; 0xFFFF si no hay punto
	jp lee_punto		;3f0e   ; PD = la posicion del punto para el tren PT
v_escribe_estacion:		; Alta (SF 0), cambio (SF 1) o baja (SF 255) de una ficha de estacion
	jp escribe_estacion		;3f11   ; Alta
v_lee_estacion:		; SI, SH y SS de la estacion que hay ahi; SF = 1 si no hay
	jp lee_estacion		;3f14   ; SI, SH y SS de la estacion que hay ahi
v_guarda_tren:		; Las 16 variables del tren, a su ficha
	jp guarda_tren		;3f17   ; Las 16 variables del tren, a su ficha
v_carga_tren:		; Las 16 variables del tren, desde su ficha
	jp carga_tren		;3f1a   ; Las 16 variables del tren, desde su ficha
v_busca_choque:		; TZ = 1 + el tren con el que choca, o 0
	jp busca_choque		;3f1d   ; TZ = 1 + el tren con el que choca, o 0
v_busca_cursor:		; El punto o estacion donde esta el cursor, el siguiente o el anterior
	jp busca_cursor		;3f20   ; El punto o estacion donde esta el cursor, el siguiente o el anterior
v_cuenta_fichas:		; NP y NS: puntos y estaciones que hay
	jp cuenta_fichas		;3f23   ; NP y NS

; ----------------------------------------------------------------------
; DATOS trabajo_pc88: Dos bytes de trabajo del codigo del PC-8801
;   0x3f26..0x3f28  (2 bytes)
DATA_trabajo_pc88:
	defb 000h,000h	; 3f26

; ======================================================================
; CODIGO 0x3f28..0x4374  (1100 bytes)
; ======================================================================


pinta_fina:		; Copia el dibujo A0 al punto (A1 x 4, A2 x 4) de la pagina C8A4
	push de			;3f28
	call copia_fina		;3f29   ; HMMM de 8 x 8 desde la pagina 0
	pop de			;3f2c
	ret			;3f2d
pinta_celda:		; Copia el dibujo A0 a la casilla (A1, A2) de la ventana, salvo que sea uno de los diez camuflados
	push de			;3f2e
	call camufla		;3f2f   ; Si la casilla es una de las diez camufladas, DE = lo que se ensena y C881 = 1
	ld a,(0c881h)		;3f32   ; lo que hay que ensenar no es lo del mapa?
	cp 000h		;3f35
	jr nz,L_3F3E		;3f37
	call copia_celda		;3f39   ; HMMM de 8 x 8 a la casilla de la ventana, en la pagina 1
	pop de			;3f3c
	ret			;3f3d
L_3F3E:
	ld bc,(0c003h)		;3f3e   ; A0: dibujo, o dato de paso
	push bc			;3f42
	ld (0c003h),de		;3f43   ; pinta con el dibujo de camuflaje
	call copia_celda		;3f47   ; HMMM de 8 x 8 a la casilla de la ventana, en la pagina 1
	pop de			;3f4a
	ld (0c003h),de		;3f4b   ; A0: dibujo, o dato de paso
	pop de			;3f4f
	ret			;3f50
copia_fina:		; HMMM de 8 x 8 desde la pagina 0
	ld a,003h		;3f51   ; R#14 = 3: la pagina 0 de los dibujos
	out (099h),a		;3f53
	ld a,08eh		;3f55
	out (099h),a		;3f57   ; R#14 = 3
	call espera_vdp		;3f59   ; Espera a que acabe la orden del VDP y deja R#17 en 32, para escribir la siguiente
	ld b,000h		;3f5c   ; A0 x 8: columna del dibujo
	ld a,(0c003h)		;3f5e   ; A0: dibujo, o dato de paso
	sla a		;3f61
	rl b		;3f63
	sla a		;3f65
	rl b		;3f67
	sla a		;3f69
	rl b		;3f6b
	out (09bh),a		;3f6d   ; R#32, SX, baja
	xor a			;3f6f
	out (09bh),a		;3f70   ; R#33, SX, alta
	ld a,b			;3f72
	sla a		;3f73
	sla a		;3f75   ; fila del dibujo: 128 + 8 x (A0 / 32)
	sla a		;3f77
	add a,080h		;3f79
	out (09bh),a		;3f7b   ; R#34, SY, baja
	ld a,000h		;3f7d
	out (09bh),a		;3f7f   ; R#35, SY: la pagina
	ld a,(0c008h)		;3f81   ; A1: columna
	sla a		;3f84
	sla a		;3f86
	out (09bh),a		;3f88   ; R#36, DX, baja
	xor a			;3f8a
	out (09bh),a		;3f8b   ; R#37, DX, alta
	ld a,(0c00dh)		;3f8d   ; A2: fila
	sla a		;3f90
	sla a		;3f92
	out (09bh),a		;3f94   ; R#38, DY, baja
	ld a,(0c8a4h)		;3f96   ; pagina de la VRAM
	out (09bh),a		;3f99   ; R#39, DY: la pagina
	ld a,008h		;3f9b
	out (09bh),a		;3f9d   ; R#40, NX, baja
	xor a			;3f9f
	out (09bh),a		;3fa0   ; R#41, NX, alta
	ld a,008h		;3fa2
	out (09bh),a		;3fa4   ; R#42, NY, baja
	xor a			;3fa6
	out (09bh),a		;3fa7   ; R#43, NY, alta
	out (09bh),a		;3fa9   ; R#44, el color
	out (09bh),a		;3fab   ; R#45, hacia donde
	ld a,0d0h		;3fad   ; 0xD0: HMMM
	out (09bh),a		;3faf   ; R#46, la orden
	ret			;3fb1
copia_celda:		; HMMM de 8 x 8 a la casilla de la ventana, en la pagina 1
	ld a,003h		;3fb2
	out (099h),a		;3fb4
	ld a,08eh		;3fb6
	out (099h),a		;3fb8   ; R#14 = 3
	call espera_vdp		;3fba   ; Espera a que acabe la orden del VDP y deja R#17 en 32, para escribir la siguiente
	ld b,000h		;3fbd
	ld a,(0c003h)		;3fbf   ; A0: dibujo, o dato de paso
	sla a		;3fc2
	rl b		;3fc4
	sla a		;3fc6
	rl b		;3fc8
	sla a		;3fca
	rl b		;3fcc
	out (09bh),a		;3fce   ; R#32, SX, baja
	xor a			;3fd0
	out (09bh),a		;3fd1   ; R#33, SX, alta
	ld a,b			;3fd3
	sla a		;3fd4
	sla a		;3fd6
	sla a		;3fd8
	add a,080h		;3fda
	out (09bh),a		;3fdc   ; R#34, SY, baja
	ld a,000h		;3fde
	out (09bh),a		;3fe0   ; R#35, SY: la pagina
	ld a,(0c008h)		;3fe2   ; la columna 1 del mapa es la primera de la ventana
	dec a			;3fe5
	sla a		;3fe6
	sla a		;3fe8
	sla a		;3fea
	out (09bh),a		;3fec   ; R#36, DX, baja
	xor a			;3fee
	out (09bh),a		;3fef   ; R#37, DX, alta
	ld a,(0c00dh)		;3ff1   ; A2: fila
	inc a			;3ff4
	sla a		;3ff5
	sla a		;3ff7
	sla a		;3ff9
	out (09bh),a		;3ffb   ; R#38, DY, baja
	ld a,001h		;3ffd
	out (09bh),a		;3fff   ; R#39, DY: la pagina
	ld a,008h		;4001
	out (09bh),a		;4003   ; R#40, NX, baja
	xor a			;4005
	out (09bh),a		;4006   ; R#41, NX, alta
	ld a,008h		;4008
	out (09bh),a		;400a   ; R#42, NY, baja
	xor a			;400c
	out (09bh),a		;400d   ; R#43, NY, alta
	out (09bh),a		;400f   ; 0xD0: HMMM
	out (09bh),a		;4011   ; R#45, hacia donde
	ld a,0d0h		;4013
	out (09bh),a		;4015   ; R#46, la orden
	ret			;4017
espera_vdp:		; Espera a que acabe la orden del VDP y deja R#17 en 32, para escribir la siguiente
	ld a,002h		;4018   ; el registro de estado 2
	out (099h),a		;401a
	ld a,08fh		;401c
	out (099h),a		;401e   ; R#15 = 2
	in a,(099h)		;4020   ; el registro de estado
	and 001h		;4022   ; CE: orden en marcha
	jp nz,espera_vdp		;4024   ; Espera a que acabe la orden del VDP y deja R#17 en 32, para escribir la siguiente
	xor a			;4027
	out (099h),a		;4028
	ld a,08fh		;402a
	out (099h),a		;402c   ; R#15 = 0
	in a,(099h)		;402e   ; el registro de estado
	ld a,020h		;4030
	out (099h),a		;4032
	ld a,091h		;4034
	out (099h),a		;4036   ; R#17 = 32
	ret			;4038
resto_pc88_trozo:		; Restos: copia 2 x 8 bytes a los tres planos de color del PC-8801 (puertos 5C a 5F)
	ld a,(0c116h)		;4039   ; RP: 1, informe abierto
	cp 000h		;403c   ; RP: 0?
	jr nz,L_405E		;403e
	ld c,05ch		;4040
	ld b,003h		;4042
L_4044:
	out (c),a		;4044
	push de			;4046
	push bc			;4047
	ld a,008h		;4048
L_404A:
	ldi		;404a   ; dos bytes por fila
	ldi		;404c
	ex de,hl			;404e
	ld bc,0004eh		;404f
	add hl,bc			;4052
	ex de,hl			;4053
	dec a			;4054
	jr nz,L_404A		;4055
	pop bc			;4057
	pop de			;4058
	inc c			;4059
	djnz L_4044		;405a
	out (05fh),a		;405c
L_405E:
	ret			;405e
pinta_fina_calada:		; Como pinta_fina, pero el color 0 no tapa
	push de			;405f
	call copia_fina_calada		;4060   ; LMMM de 8 x 8 con TIMP
	pop de			;4063
	ret			;4064
pinta_celda_calada:		; Como pinta_celda, pero el color 0 no tapa
	push de			;4065
	call camufla		;4066   ; Si la casilla es una de las diez camufladas, DE = lo que se ensena y C881 = 1
	ld a,(0c881h)		;4069   ; la respuesta
	cp 000h		;406c
	jr nz,L_4075		;406e
	call copia_celda_calada		;4070   ; LMMM de 8 x 8 con TIMP a la casilla de la ventana
	pop de			;4073
	ret			;4074
L_4075:
	ld bc,(0c003h)		;4075   ; A0: dibujo, o dato de paso
	push bc			;4079
	ld (0c003h),de		;407a   ; A0: dibujo, o dato de paso
	call copia_celda_calada		;407e   ; LMMM de 8 x 8 con TIMP a la casilla de la ventana
	pop de			;4081
	ld (0c003h),de		;4082   ; A0: dibujo, o dato de paso
	pop de			;4086
	ret			;4087
copia_fina_calada:		; LMMM de 8 x 8 con TIMP
	ld a,003h		;4088
	out (099h),a		;408a
	ld a,08eh		;408c
	out (099h),a		;408e   ; R#14 = 3
	call espera_vdp		;4090   ; Espera a que acabe la orden del VDP y deja R#17 en 32, para escribir la siguiente
	ld b,000h		;4093
	ld a,(0c003h)		;4095   ; A0: dibujo, o dato de paso
	sla a		;4098
	rl b		;409a
	sla a		;409c
	rl b		;409e
	sla a		;40a0
	rl b		;40a2
	out (09bh),a		;40a4   ; R#32, SX, baja
	xor a			;40a6
	out (09bh),a		;40a7   ; R#33, SX, alta
	ld a,b			;40a9
	sla a		;40aa
	sla a		;40ac
	sla a		;40ae
	add a,080h		;40b0
	out (09bh),a		;40b2   ; R#34, SY, baja
	ld a,000h		;40b4
	out (09bh),a		;40b6   ; R#35, SY: la pagina
	ld a,(0c008h)		;40b8   ; A1: columna
	sla a		;40bb
	sla a		;40bd
	out (09bh),a		;40bf   ; R#36, DX, baja
	xor a			;40c1
	out (09bh),a		;40c2   ; R#37, DX, alta
	ld a,(0c00dh)		;40c4   ; A2: fila
	sla a		;40c7
	sla a		;40c9
	out (09bh),a		;40cb   ; R#38, DY, baja
	ld a,(0c8a4h)		;40cd   ; pagina de la VRAM
	out (09bh),a		;40d0   ; R#39, DY: la pagina
	ld a,008h		;40d2
	out (09bh),a		;40d4   ; R#40, NX, baja
	xor a			;40d6
	out (09bh),a		;40d7   ; R#41, NX, alta
	ld a,008h		;40d9
	out (09bh),a		;40db   ; R#42, NY, baja
	xor a			;40dd
	out (09bh),a		;40de   ; R#43, NY, alta
	out (09bh),a		;40e0   ; R#44, el color
	out (09bh),a		;40e2   ; R#45, hacia donde
	ld a,098h		;40e4   ; 0x98: LMMM con TIMP
	out (09bh),a		;40e6   ; R#46, la orden
	ret			;40e8
copia_celda_calada:		; LMMM de 8 x 8 con TIMP a la casilla de la ventana
	ld a,003h		;40e9
	out (099h),a		;40eb
	ld a,08eh		;40ed
	out (099h),a		;40ef   ; R#14 = 3
	call espera_vdp		;40f1   ; Espera a que acabe la orden del VDP y deja R#17 en 32, para escribir la siguiente
	ld b,000h		;40f4
	ld a,(0c003h)		;40f6   ; A0: dibujo, o dato de paso
	sla a		;40f9
	rl b		;40fb
	sla a		;40fd
	rl b		;40ff
	sla a		;4101
	rl b		;4103
	out (09bh),a		;4105   ; R#32, SX, baja
	xor a			;4107
	out (09bh),a		;4108   ; R#33, SX, alta
	ld a,b			;410a
	sla a		;410b
	sla a		;410d
	sla a		;410f
	add a,080h		;4111
	out (09bh),a		;4113   ; R#34, SY, baja
	ld a,000h		;4115
	out (09bh),a		;4117   ; R#35, SY: la pagina
	ld a,(0c008h)		;4119   ; A1: columna
	dec a			;411c
	sla a		;411d
	sla a		;411f
	sla a		;4121
	out (09bh),a		;4123   ; R#36, DX, baja
	xor a			;4125
	out (09bh),a		;4126   ; R#37, DX, alta
	ld a,(0c00dh)		;4128   ; A2: fila
	inc a			;412b
	sla a		;412c
	sla a		;412e
	sla a		;4130
	out (09bh),a		;4132   ; R#38, DY, baja
	ld a,001h		;4134
	out (09bh),a		;4136   ; R#39, DY: la pagina
	ld a,008h		;4138
	out (09bh),a		;413a   ; R#40, NX, baja
	xor a			;413c
	out (09bh),a		;413d   ; R#41, NX, alta
	ld a,008h		;413f
	out (09bh),a		;4141   ; R#42, NY, baja
	xor a			;4143
	out (09bh),a		;4144   ; R#43, NY, alta
	out (09bh),a		;4146   ; R#44, el color
	out (09bh),a		;4148   ; R#45, hacia donde
	ld a,098h		;414a   ; 0x98: LMMM con TIMP
	out (09bh),a		;414c   ; R#46, la orden
	ret			;414e
resto_pc88_mascara:		; Restos: dibujo de 16 x 8 con mascara en los tres planos del PC-8801
	ld a,(0c116h)		;414f   ; con el informe abierto no pinta
	cp 000h		;4152   ; RP: 0?
	jr nz,L_4195		;4154
	ld c,05ch		;4156
	ld b,003h		;4158
	push hl			;415a
	pop ix		;415b
	ld (03f26h),ix		;415d   ; trabajo del PC-8801
L_4161:
	out (c),a		;4161
	ld ix,(03f26h)		;4163   ; trabajo del PC-8801
	push de			;4167
	push bc			;4168
	ld b,008h		;4169
L_416B:
	push bc			;416b
	ld b,002h		;416c
L_416E:
	push bc			;416e
	ld a,(ix+000h)		;416f
	or (ix+010h)		;4172
	or (ix+020h)		;4175
	cpl			;4178
	ld b,a			;4179
	ld a,(de)			;417a
	and b			;417b
	or (hl)			;417c
	ld (de),a			;417d
	inc hl			;417e
	inc ix		;417f
	inc de			;4181
	pop bc			;4182
	djnz L_416E		;4183
	ex de,hl			;4185
	ld bc,0004eh		;4186
	add hl,bc			;4189
	ex de,hl			;418a
	pop bc			;418b
	djnz L_416B		;418c
	pop bc			;418e
	pop de			;418f
	inc c			;4190
	djnz L_4161		;4191
	out (05fh),a		;4193
L_4195:
	ret			;4195
resto_pc88_direccion:		; Restos: direccion en la pantalla del PC-8801 (0xC000, 80 bytes por linea)
	ld bc,(0c003h)		;4196   ; A0: dibujo, o dato de paso
	ld a,(0c008h)		;419a   ; A1: columna
	ld e,a			;419d
	ld a,(0c00dh)		;419e   ; A2: fila
	ld d,a			;41a1
	push bc			;41a2
	ld hl,0c000h		;41a3
	or a			;41a6
	jr z,L_41B0		;41a7
	ld bc,00280h		;41a9
L_41AC:
	add hl,bc			;41ac
	dec a			;41ad
	jr nz,L_41AC		;41ae
L_41B0:
	ld d,000h		;41b0
	add hl,de			;41b2
	jp L_41D4		;41b3
resto_pc88_direccion_2:		; Restos: lo mismo, con otro alto de fila
	ld bc,(0c003h)		;41b6   ; A0: dibujo, o dato de paso
	ld a,(0c008h)		;41ba   ; A1: columna
	ld e,a			;41bd
	ld a,(0c00dh)		;41be   ; A2: fila
	ld d,a			;41c1
	push bc			;41c2
	ld hl,0c000h		;41c3
	or a			;41c6
	jr z,L_41D0		;41c7
	ld bc,00140h		;41c9
L_41CC:
	add hl,bc			;41cc
	dec a			;41cd
	jr nz,L_41CC		;41ce
L_41D0:
	ld d,000h		;41d0
	inc hl			;41d2
	inc hl			;41d3
L_41D4:
	add hl,de			;41d4
	ex de,hl			;41d5
	pop bc			;41d6
	ld hl,03e00h		;41d7
	inc b			;41da
	inc c			;41db
	push de			;41dc
	ld de,00030h		;41dd
	or a			;41e0
	sbc hl,de		;41e1   ; HL = HL - DE
L_41E3:
	add hl,de			;41e3
	dec c			;41e4
	jr nz,L_41E3		;41e5
	djnz L_41E3		;41e7
	pop de			;41e9
	dec de			;41ea
	dec de			;41eb
	ret			;41ec
guarda_variables:		; Copia 40 variables del BASIC, de BM a T1 del informe, a la ficha 0x7A80
	push de			;41ed
	ld de,07a80h		;41ee
	ld hl,0c0b7h		;41f1   ; BM: alto del mapa
	ld b,028h		;41f4   ; 40 variables
L_41F6:
	push bc			;41f6
	ld bc,00002h		;41f7
	ldir		;41fa
	ld bc,00003h		;41fc
	add hl,bc			;41ff
	pop bc			;4200
	djnz L_41F6		;4201
	pop de			;4203
nada:		; Un `ret`: a el van los huecos de la tabla de saltos
	ret			;4204
recupera_variables:		; Al reves: de 0x7A80 a las variables del BASIC
	push de			;4205
	ld hl,07a80h		;4206
	ld de,0c0b7h		;4209
	ld b,028h		;420c   ; 40 variables
L_420E:
	push bc			;420e
	ld bc,00002h		;420f
	ldir		;4212
	ex de,hl			;4214
	ld bc,00003h		;4215
	add hl,bc			;4218
	ex de,hl			;4219
	pop bc			;421a
	djnz L_420E		;421b
	pop de			;421d
	ret			;421e
borra_pantalla:		; Rellena la pagina 1 entera del color 1
	ld a,002h		;421f
	out (099h),a		;4221
	ld a,08fh		;4223
	out (099h),a		;4225   ; R#15 = 2
	in a,(099h)		;4227   ; el registro de estado
	and 001h		;4229
	jp nz,borra_pantalla		;422b   ; Rellena la pagina 1 entera del color 1
	xor a			;422e
	out (099h),a		;422f
	ld a,08fh		;4231
	out (099h),a		;4233   ; R#15 = 0
	in a,(099h)		;4235   ; el registro de estado
	ld a,024h		;4237
	out (099h),a		;4239
	ld a,091h		;423b
	out (099h),a		;423d   ; R#17 = 36
	xor a			;423f
	out (09bh),a		;4240   ; R#36, DX, baja
	out (09bh),a		;4242   ; R#37, DX, alta
	out (09bh),a		;4244   ; R#38, DY, baja
	ld a,001h		;4246
	out (09bh),a		;4248   ; R#39, DY: la pagina
	ld a,000h		;424a
	out (09bh),a		;424c   ; R#40, NX, baja
	ld a,001h		;424e
	out (09bh),a		;4250   ; R#41, NX, alta
	ld a,0d4h		;4252
	out (09bh),a		;4254   ; R#42, NY, baja
	xor a			;4256
	out (09bh),a		;4257   ; R#43, NY, alta
	ld a,011h		;4259
	out (09bh),a		;425b   ; R#44, el color
	ld a,000h		;425d
	out (09bh),a		;425f   ; R#45, hacia donde
	ld a,0c0h		;4261   ; 0xC0: HMMV
	out (09bh),a		;4263   ; R#46, la orden
	ret			;4265
pide_ventana:		; C881 = 0 si hay que borrar la parte derecha antes de escribir; la da por borrada
	ld a,(0c0f8h)		;4266   ; WF: 1, hay que borrar el panel
	cp 000h		;4269   ; WF: 0?
	jr z,L_4275		;426b
	xor a			;426d   ; ya estaba borrado?
	ld (0c0f8h),a		;426e   ; WF: 1, hay que borrar el panel
	ld (0c881h),a		;4271   ; la respuesta
	ret			;4274
L_4275:
	call altavoz_abajo		;4275   ; Lo baja
	ld a,001h		;4278
	ld (0c881h),a		;427a   ; la respuesta
	ret			;427d
borra_nada:		; Un `ret`: aqui borraba la pantalla el PC-8801
	ret			;427e
resto_pc88_borra:		; Restos: borra los tres planos del PC-8801 a golpe de `push`
	ld (04374h),sp		;427f   ; SP del PC-8801
	ld c,05ch		;4283
	out (c),a		;4285
L_4287:
	ld b,0b8h		;4287
	ld sp,0fc00h		;4289
L_428C:
	ld hl,00000h		;428c
	push hl			;428f
	push hl			;4290
	push hl			;4291
	push hl			;4292
	push hl			;4293
	push hl			;4294
	push hl			;4295
	push hl			;4296
	push hl			;4297
	push hl			;4298
	push hl			;4299
	push hl			;429a
	add hl,sp			;429b
	ld de,0ffc8h		;429c
	add hl,de			;429f
	ld sp,hl			;42a0
	djnz L_428C		;42a1
	ld sp,(04374h)		;42a3   ; SP del PC-8801
	ld b,c			;42a7
	ld c,05fh		;42a8
	out (c),a		;42aa
	call altavoz_abajo		;42ac   ; Lo baja
	ld c,b			;42af
	inc c			;42b0
	out (c),a		;42b1
	ld a,c			;42b3
	cp 05fh		;42b4
	jr nz,L_4287		;42b6
	ld c,00ch		;42b8
	ld b,017h		;42ba
	ld d,01ch		;42bc
	ld e,001h		;42be
	call resto_borra_filas		;42c0   ; Restos
	ret			;42c3
borra_panel:		; Borra el panel de la derecha si hace falta
	call pide_ventana		;42c4   ; C881 = 0 si hay que borrar la parte derecha antes de escribir
	ld a,(0c881h)		;42c7   ; la respuesta
	cp 000h		;42ca
	jr nz,L_4316		;42cc
L_42CE:
	ld a,002h		;42ce
	out (099h),a		;42d0
	ld a,08fh		;42d2
	out (099h),a		;42d4   ; R#15 = 2
	in a,(099h)		;42d6   ; el registro de estado
	and 001h		;42d8
	jp nz,L_42CE		;42da
	xor a			;42dd
	out (099h),a		;42de
	ld a,08fh		;42e0
	out (099h),a		;42e2   ; R#15 = 0
	in a,(099h)		;42e4   ; el registro de estado
	ld a,024h		;42e6
	out (099h),a		;42e8
	ld a,091h		;42ea
	out (099h),a		;42ec   ; R#17 = 36
	ld a,0d0h		;42ee
	out (09bh),a		;42f0   ; R#36, DX, baja
	xor a			;42f2
	out (09bh),a		;42f3   ; R#37, DX, alta
	out (09bh),a		;42f5   ; R#38, DY, baja
	ld a,001h		;42f7
	out (09bh),a		;42f9   ; R#39, DY: la pagina
	ld a,030h		;42fb
	out (09bh),a		;42fd   ; R#40, NX, baja
	ld a,000h		;42ff
	out (09bh),a		;4301   ; R#41, NX, alta
	ld a,098h		;4303
	out (09bh),a		;4305   ; R#42, NY, baja
	xor a			;4307
	out (09bh),a		;4308   ; R#43, NY, alta
	ld a,011h		;430a
	out (09bh),a		;430c   ; R#44, el color
	ld a,000h		;430e
	out (09bh),a		;4310   ; R#45, hacia donde
	ld a,0c0h		;4312
	out (09bh),a		;4314   ; R#46, la orden
L_4316:
	ret			;4316
borra_lista:		; Borra solo la lista de trenes del panel
	call pide_ventana		;4317   ; C881 = 0 si hay que borrar la parte derecha antes de escribir
	ld a,(0c881h)		;431a   ; la respuesta
	cp 000h		;431d
	jr nz,L_436B		;431f
L_4321:
	ld a,002h		;4321
	out (099h),a		;4323
	ld a,08fh		;4325
	out (099h),a		;4327   ; R#15 = 2
	in a,(099h)		;4329   ; el registro de estado
	and 001h		;432b
	jp nz,L_4321		;432d
	xor a			;4330
	out (099h),a		;4331
	ld a,08fh		;4333
	out (099h),a		;4335   ; R#15 = 0
	in a,(099h)		;4337   ; el registro de estado
	ld a,024h		;4339
	out (099h),a		;433b
	ld a,091h		;433d
	out (099h),a		;433f   ; R#17 = 36
	ld a,0e0h		;4341
	out (09bh),a		;4343   ; R#36, DX, baja
	xor a			;4345
	out (09bh),a		;4346   ; R#37, DX, alta
	ld a,01ch		;4348
	out (09bh),a		;434a   ; R#38, DY, baja
	ld a,001h		;434c
	out (09bh),a		;434e   ; R#39, DY: la pagina
	ld a,018h		;4350
	out (09bh),a		;4352   ; R#40, NX, baja
	ld a,000h		;4354
	out (09bh),a		;4356   ; R#41, NX, alta
	ld a,07ch		;4358
	out (09bh),a		;435a   ; R#42, NY, baja
	xor a			;435c
	out (09bh),a		;435d   ; R#43, NY, alta
	ld a,011h		;435f
	out (09bh),a		;4361   ; R#44, el color
	ld a,000h		;4363
	out (09bh),a		;4365   ; R#45, hacia donde
	ld a,0c0h		;4367
	out (09bh),a		;4369   ; R#46, la orden
L_436B:
	ret			;436b
L_436C:
	ret			;436c
sin_color:		; Un `ret`: ponia el color en otra version
	ret			;436d
resto_color:		; Restos: llama a la entrada 0xC78C, que tampoco hace nada
	push de			;436e
	call 0c78ch		;436f   ; Un `ret`
	pop de			;4372
	ret			;4373

; ----------------------------------------------------------------------
; DATOS pila_pc88: Donde el codigo del PC-8801 guardaba SP
;   0x4374..0x437a  (6 bytes)
DATA_pila_pc88:
	defb 000h,000h,000h,000h,000h,000h	; 4374

; ======================================================================
; CODIGO 0x437a..0x43de  (100 bytes)
; ======================================================================


guarda_punteros:		; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	pop hl			;437a
	push de			;437b
	ld bc,(0c87bh)		;437c   ; primer puntero
	push bc			;4380
	ld bc,(0c87dh)		;4381   ; segundo puntero
	push bc			;4385
	ld bc,(0c87fh)		;4386   ; tercer puntero
	push bc			;438a
	push hl			;438b
	ret			;438c
recupera_punteros:		; Los saca
	pop hl			;438d
	pop bc			;438e
	ld (0c87fh),bc		;438f   ; tercer puntero
	pop bc			;4393
	ld (0c87dh),bc		;4394   ; segundo puntero
	pop bc			;4398
	ld (0c87bh),bc		;4399   ; primer puntero
	pop de			;439d
	push hl			;439e
	ret			;439f
multiplica:		; DE = D x E, sumando
	ld a,d			;43a0
	cp 000h		;43a1
	jr z,L_43B1		;43a3
	ld b,a			;43a5
	ld d,000h		;43a6
	ld hl,00000h		;43a8
L_43AB:
	add hl,de			;43ab   ; suma E tantas veces como diga D
	djnz L_43AB		;43ac
	ld e,l			;43ae
	ld d,h			;43af
	ret			;43b0
L_43B1:
	ld de,00000h		;43b1
	ret			;43b4
resto_borra_filas:		; Restos: escribe B filas de espacios
	ld hl,043deh		;43b5
	ld a,c			;43b8
	cp 00ch		;43b9
	jr z,L_43C0		;43bb
	ld hl,043e2h		;43bd
L_43C0:
	ld (0c87bh),hl		;43c0   ; primer puntero
L_43C3:
	push bc			;43c3
	call 0c786h		;43c4   ; Columna D y fila E, en letras de 8 x 8
	pop bc			;43c7
	push bc			;43c8
	call 0c783h		;43c9   ; El texto de C87B, acabado en 0
	pop bc			;43cc
	inc e			;43cd
	djnz L_43C3		;43ce
	ret			;43d0
altavoz_arriba:		; Sube el bit de la tecla (puerto AA)
	in a,(0aah)		;43d1
	or 080h		;43d3
	jr L_43DB		;43d5
altavoz_abajo:		; Lo baja
	in a,(0aah)		;43d7
	and 07fh		;43d9
L_43DB:
	out (0aah),a		;43db
	ret			;43dd

; ----------------------------------------------------------------------
; DATOS espacios: Ocho espacios
;   0x43de..0x43e7  (9 bytes)
DATA_espacios:
	defb 020h,020h,020h,020h,020h,020h,020h,020h,000h	; 43de          .

; ======================================================================
; CODIGO 0x43e7..0x4421  (58 bytes)
; ======================================================================


pitido:		; B0 ondas en el altavoz del teclado: B1 y B2, lo que duran la mitad de arriba y la de abajo
	push bc			;43e7
	ld a,(0c184h)		;43e8   ; B1: media onda alta
	ld (04421h),a		;43eb   ; media onda alta
	ld a,(0c189h)		;43ee   ; B2: media onda baja
	ld (04422h),a		;43f1   ; media onda baja
	ld a,(0c17fh)		;43f4   ; B0: ondas del pitido
	ld b,a			;43f7
L_43F8:
	call altavoz_abajo		;43f8   ; abajo
	call pausa_baja		;43fb   ; Lo que dura la mitad de abajo
	call altavoz_arriba		;43fe   ; Sube el bit de la tecla
	call pausa_alta		;4401   ; Lo que dura la mitad de arriba
	djnz L_43F8		;4404
	call altavoz_abajo		;4406   ; Lo baja
	pop bc			;4409
	ret			;440a
pausa_alta:		; Lo que dura la mitad de arriba
	push bc			;440b
	ld a,(04421h)		;440c   ; media onda alta
	jr L_4415		;440f
pausa_baja:		; Lo que dura la mitad de abajo
	push bc			;4411
	ld a,(04422h)		;4412   ; media onda baja
L_4415:
	ld b,a			;4415
	ld c,001h		;4416
L_4418:
	ld a,010h		;4418   ; diez vueltas por unidad
L_441A:
	sub c			;441a
	jr nz,L_441A		;441b
	djnz L_4418		;441d
	pop bc			;441f
	ret			;4420

; ----------------------------------------------------------------------
; DATOS trabajo_pitido: Duracion de cada mitad de la onda y dos bytes de
;   trabajo
;   0x4421..0x4425  (4 bytes)
DATA_trabajo_pitido:
	defb 000h,000h,000h,000h	; 4421

; ======================================================================
; CODIGO 0x4425..0x4771  (844 bytes)
; ======================================================================


pinta_mapa:		; Pinta las 25 filas de la ventana y los trenes que se vean
	ld bc,(0c00dh)		;4425   ; la primera fila de la ventana
	ld (0c87fh),bc		;4429   ; tercer puntero
	ld d,000h		;442d
	ld e,019h		;442f   ; 25 filas
	call pinta_filas		;4431   ; E filas de mapa a partir de la D de la ventana
	jp pinta_trenes		;4434   ; Los ocho trenes, cada uno donde este
pinta_filas:		; E filas de mapa a partir de la D de la ventana
	ld a,e			;4437
	ld (04424h),a		;4438   ; dato guardado
	ld a,d			;443b
	ld (04423h),a		;443c   ; dato guardado
L_443F:
	ld bc,00001h		;443f
	ld (0c87bh),bc		;4442   ; primer puntero
L_4446:
	ld bc,(0c87fh)		;4446   ; tercer puntero
	ld (0c00dh),bc		;444a   ; A2: fila
	ld bc,(0c87bh)		;444e   ; primer puntero
	ld (0c008h),bc		;4452   ; A1: columna
	call guarda_punteros		;4456   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call lee_mapa		;4459   ; A0 = mapa
	call recupera_punteros		;445c   ; Los saca
	ld a,(04423h)		;445f   ; dato guardado
	ld d,a			;4462
	xor a			;4463
	ld (0c00eh),a		;4464   ; A2, byte alto
	ld a,d			;4467
	ld (0c00dh),a		;4468   ; A2: fila
	call guarda_punteros		;446b   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call pinta_celda		;446e   ; Copia el dibujo A0 a la casilla
	call recupera_punteros		;4471   ; Los saca
	ld hl,(0c87bh)		;4474   ; primer puntero
	inc hl			;4477
	ld (0c87bh),hl		;4478   ; primer puntero
	ld bc,0001bh		;447b   ; 26 columnas
	xor a			;447e
	sbc hl,bc		;447f   ; compara HL con BC
	jr c,L_4446		;4481
	ld hl,(0c87fh)		;4483   ; tercer puntero
	inc hl			;4486
	ld (0c87fh),hl		;4487   ; tercer puntero
	ld hl,04423h		;448a
	inc (hl)			;448d
	ld hl,04424h		;448e
	dec (hl)			;4491
	jr nz,L_443F		;4492
	ld a,(04423h)		;4494   ; dato guardado
	ld d,a			;4497
	ld a,(04424h)		;4498   ; dato guardado
	ld e,a			;449b
	ret			;449c
pinta_trenes:		; Los ocho trenes, cada uno donde este
	ld bc,(0c035h)		;449d   ; TN: el tren de turno
	ld (0c87fh),bc		;44a1   ; tercer puntero
	ld e,000h		;44a5
L_44A7:
	ld a,e			;44a7
	ld (0c035h),a		;44a8   ; TN: el tren de turno
	call carga_tren_p		;44ab   ; Carga el tren TN guardando los punteros
	call guarda_punteros		;44ae   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call repinta_tren		;44b1   ; Pinta el tren TN sin que cuente como gasto
	call recupera_punteros		;44b4   ; Los saca
	inc e			;44b7
	ld a,(0c0cbh)		;44b8   ; TE: el ultimo tren, 7
	cp e			;44bb
	jr c,L_44C0		;44bc
	jr L_44A7		;44be
L_44C0:
	jp L_453D		;44c0
trenes_en:		; MF = cuantos trenes tocan la casilla (A1, A2), y los repinta
	call guarda_punteros		;44c3   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call guarda_tren		;44c6   ; Las 16 variables del tren, a su ficha
	call recupera_punteros		;44c9   ; Los saca
	ld a,(0c008h)		;44cc   ; A1: columna
	ld d,a			;44cf
	ld a,(0c00dh)		;44d0   ; A2: fila
	ld e,a			;44d3
	xor a			;44d4
	ld (0c08bh),a		;44d5   ; MF, byte alto
	xor a			;44d8
	ld (0c08ah),a		;44d9   ; MF: respuesta de la rutina
	ld bc,(0c035h)		;44dc   ; TN: el tren de turno
	ld (0c87fh),bc		;44e0   ; tercer puntero
	ld bc,00000h		;44e4
	ld (0c87bh),bc		;44e7   ; primer puntero
L_44EB:
	ld bc,(0c87bh)		;44eb   ; primer puntero
	ld (0c035h),bc		;44ef   ; TN: el tren de turno
	call guarda_punteros		;44f3   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call carga_tren		;44f6   ; Las 16 variables del tren, desde su ficha
	call recupera_punteros		;44f9   ; Los saca
	ld a,(0c03fh)		;44fc   ; TX: columna de la cabeza
	cp d			;44ff   ; la cabeza
	jr nz,L_4508		;4500
	ld a,(0c044h)		;4502   ; TY: fila de la cabeza
	cp e			;4505
	jr z,L_451B		;4506
L_4508:
	ld a,(0c035h)		;4508   ; TN: el tren de turno
	cp 000h		;450b   ; TN: 0?
	jr z,L_4528		;450d
	ld a,(0c049h)		;450f   ; la cola; la del tren A no cuenta
	cp d			;4512
	jr nz,L_4528		;4513
	ld a,(0c04eh)		;4515   ; T2: fila de la cola
	cp e			;4518
	jr nz,L_4528		;4519
L_451B:
	call guarda_punteros		;451b   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call repinta_tren		;451e   ; Pinta el tren TN sin que cuente como gasto
	call recupera_punteros		;4521   ; Los saca
	ld hl,0c08ah		;4524   ; MF: respuesta de la rutina
	inc (hl)			;4527
L_4528:
	ld hl,(0c87bh)		;4528   ; primer puntero
	inc hl			;452b
	ld (0c87bh),hl		;452c   ; primer puntero
	ld bc,(0c0cbh)		;452f   ; TE: el ultimo tren, 7
	ld hl,(0c87bh)		;4533   ; primer puntero
	xor a			;4536
	sbc hl,bc		;4537   ; compara HL con BC
	jr c,L_44EB		;4539
	jr z,L_44EB		;453b
L_453D:
	ld bc,(0c87fh)		;453d   ; tercer puntero
	ld (0c035h),bc		;4541   ; TN: el tren de turno
carga_tren_p:		; Carga el tren TN guardando los punteros
	call guarda_punteros		;4545   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call carga_tren		;4548   ; Las 16 variables del tren, desde su ficha
	call recupera_punteros		;454b   ; Los saca
	ret			;454e
repinta_tren:		; Pinta el tren TN sin que cuente como gasto
	ld de,(0c0e9h)		;454f   ; QM: gastos de hoy
	ld bc,(0c13eh)		;4553   ; OT: hay que hacer el ruido del tren
	ld (0c87bh),bc		;4557   ; primer puntero
	call guarda_punteros		;455b   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call pinta_coches		;455e   ; Los dos coches, si se ven
	call recupera_punteros		;4561   ; Los saca
	ld bc,(0c87bh)		;4564   ; primer puntero
	ld (0c13eh),bc		;4568   ; OT: hay que hacer el ruido del tren
	ld (0c0e9h),de		;456c   ; QM: gastos de hoy
	ret			;4570
mueve_ventana:		; Sube o baja la ventana ocho filas
	ld a,(0c111h)		;4571   ; KB: la tecla
	cp 01fh		;4574   ; KB: 31?
	jr z,L_4599		;4576
	cp 01eh		;4578   ; KB: 30?
	jr nz,L_45BD		;457a
	ld hl,(0c0bch)		;457c   ; BP: primera fila que se ve
	ld bc,00008h		;457f   ; ocho filas hacia el norte
	xor a			;4582
	sbc hl,bc		;4583   ; compara HL con BC
	ld e,l			;4585
	ld d,h			;4586
	jp m,L_45BD		;4587   ; por encima del principio del mapa no
	ld bc,00014h		;458a
	add hl,bc			;458d   ; no deja mirar mas de 12 filas mas alla de lo mas al norte que ha llegado el tren A
	ld bc,(0c12ah)		;458e   ; YR: la fila mas al norte a la que ha llegado el tren A
	xor a			;4592
	sbc hl,bc		;4593   ; compara HL con BC
	jr c,L_45BD		;4595
	jr L_45AC		;4597
L_4599:
	ld hl,(0c0bch)		;4599   ; BP: primera fila que se ve
	ld bc,00008h		;459c   ; ocho filas hacia el sur
	add hl,bc			;459f
	ld e,l			;45a0
	ld d,h			;45a1
	ld bc,(0c0c6h)		;45a2   ; YM: alto de la ventana, menos 1
	add hl,bc			;45a6
	ld a,h			;45a7
	cp 000h		;45a8
	jr nz,L_45BD		;45aa   ; el mapa acaba en la fila 255
L_45AC:
	ld (0c0bch),de		;45ac   ; BP: primera fila que se ve
	ld (0c00dh),de		;45b0   ; A2: fila
	call guarda_punteros		;45b4   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call pinta_mapa		;45b7   ; Pinta las 25 filas de la ventana y los trenes que se vean
	call recupera_punteros		;45ba   ; Los saca
L_45BD:
	ret			;45bd
pinta_tren:		; Borra la casilla que deja el tren y pinta sus dos coches
	ld a,(0c03fh)		;45be   ; TX: columna de la cabeza
	ld d,a			;45c1
	ld a,(0c053h)		;45c2   ; T3: columna que hay que borrar
	cp d			;45c5
	jr nz,L_45E0		;45c6
	ld a,(0c044h)		;45c8   ; TY: fila de la cabeza
	ld d,a			;45cb
	ld a,(0c058h)		;45cc   ; T4: fila que hay que borrar
	cp d			;45cf
	jr z,pinta_coches		;45d0   ; Los dos coches, si se ven
	ld a,(0c03ah)		;45d2   ; TD: direccion del tren; 0 accidentado, 5 parado
	ld d,a			;45d5
	cp 000h		;45d6   ; TD: 0?
	jp z,L_474B		;45d8   ; la casilla de la que sale: si es donde sigue, no la borra
	cp 005h		;45db   ; TD: 5?
	jp z,L_474B		;45dd
L_45E0:
	ld a,(0c058h)		;45e0   ; T4: fila que hay que borrar
	ld d,a			;45e3
	ld a,(0c0bch)		;45e4   ; BP: primera fila que se ve
	cp d			;45e7
	jr c,L_45EC		;45e8
	jr nz,pinta_coches		;45ea   ; Los dos coches, si se ven
L_45EC:
	ld a,(0c0bch)		;45ec   ; BP: primera fila que se ve
	ld d,a			;45ef
	ld a,(0c0c6h)		;45f0   ; YM: alto de la ventana, menos 1
	add a,d			;45f3
	ld d,a			;45f4
	ld a,(0c058h)		;45f5   ; T4: fila que hay que borrar
	cp d			;45f8
	jr c,L_45FD		;45f9
	jr nz,pinta_coches		;45fb   ; Los dos coches, si se ven
L_45FD:
	ld a,(0c053h)		;45fd   ; T3: columna que hay que borrar
	ld d,a			;4600
	ld (0c008h),a		;4601   ; A1: columna
	ld a,(0c058h)		;4604   ; T4: fila que hay que borrar
	ld d,a			;4607
	ld (0c00dh),a		;4608   ; A2: fila
	call guarda_punteros		;460b   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call lee_mapa		;460e   ; A0 = mapa
	call recupera_punteros		;4611   ; Los saca
	ld a,(0c058h)		;4614   ; T4: fila que hay que borrar
	ld d,a			;4617
	ld a,(0c0bch)		;4618   ; BP: primera fila que se ve
	sub d			;461b
	neg		;461c   ; al reves: A cambiado de signo
	ld d,a			;461e
	ld (0c00dh),a		;461f   ; A2: fila
	call guarda_punteros		;4622   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call pinta_celda		;4625   ; Copia el dibujo A0 a la casilla
	call recupera_punteros		;4628   ; Los saca
pinta_coches:		; Los dos coches, si se ven; y si el tren anda, un punto de gasto
	ld a,(0c0bch)		;462b   ; BP: primera fila que se ve
	ld d,a			;462e
	ld a,(0c044h)		;462f   ; TY: fila de la cabeza
	cp d			;4632
	jr c,L_4696		;4633
	ld a,(0c0c6h)		;4635   ; YM: alto de la ventana, menos 1
	add a,d			;4638
	ld d,a			;4639
	ld a,(0c044h)		;463a   ; TY: fila de la cabeza
	cp d			;463d
	jr c,L_4642		;463e
	jr nz,L_4696		;4640
L_4642:
	ld a,(0c062h)		;4642   ; TM: marcha atras; 2, sin comprar
	ld d,a			;4645
	cp 000h		;4646   ; TM: 0?
	jr z,L_4657		;4648
	ld a,(0c03ah)		;464a   ; TD: direccion del tren; 0 accidentado, 5 parado
	ld d,a			;464d
	cp 000h		;464e   ; TD: 0?
	jr z,L_466D		;4650
	call dibujo_de_carga		;4652   ; El dibujo del coche de atras segun el tipo de tren
	jr L_4670		;4655
L_4657:
	ld a,(0c03ah)		;4657   ; TD: direccion del tren; 0 accidentado, 5 parado
	ld d,a			;465a
	cp 000h		;465b   ; TD: 0?
	jr z,L_466D		;465d
	ld de,000e0h		;465f
	ld bc,(0c035h)		;4662   ; TN: el tren de turno
	ld l,e			;4666
	ld h,d			;4667
	add hl,bc			;4668   ; DE = DE + BC
	ld e,l			;4669
	ld d,h			;466a
	jr L_4670		;466b
L_466D:
	ld de,000cfh		;466d
L_4670:
	ld (0c003h),de		;4670   ; A0: dibujo, o dato de paso
	ld a,(0c03fh)		;4674   ; TX: columna de la cabeza
	ld d,a			;4677
	ld (0c008h),a		;4678   ; A1: columna
	ld a,(0c044h)		;467b   ; TY: fila de la cabeza
	ld d,a			;467e
	ld a,(0c0bch)		;467f   ; BP: primera fila que se ve
	sub d			;4682
	neg		;4683   ; al reves: A cambiado de signo
	ld d,a			;4685
	ld (0c00dh),a		;4686   ; A2: fila
	call guarda_punteros		;4689   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call pinta_celda_calada		;468c   ; Como pinta_celda, pero el color 0 no tapa
	call recupera_punteros		;468f   ; Los saca
	ld hl,0c13eh		;4692   ; OT: hay que hacer el ruido del tren
	inc (hl)			;4695
L_4696:
	ld a,(0c03ah)		;4696   ; TD 0 (accidentado) o 5 (parado): no gasta
	ld d,a			;4699
	cp 000h		;469a   ; TD: 0?
	jr z,L_46B6		;469c
	cp 005h		;469e   ; TD: 5?
	jr z,L_46AB		;46a0
	call guarda_punteros		;46a2   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call gasto_marcha		;46a5   ; un punto de gasto por paso
	call recupera_punteros		;46a8   ; Los saca
L_46AB:
	ld a,(0c05dh)		;46ab   ; TF: 0 el tren A, 1 pasajeros, 2 mercancias
	cp 000h		;46ae   ; se ha movido un tren que no es el A
	jr nz,L_46B6		;46b0
	ld hl,0c161h		;46b2   ; MV: se ha movido algun tren
	inc (hl)			;46b5
L_46B6:
	ld a,(0c05dh)		;46b6   ; TF: 0 el tren A, 1 pasajeros, 2 mercancias
	ld d,a			;46b9
	cp 000h		;46ba   ; TF: 0?
	jp z,L_4731		;46bc
	ld a,(0c0bch)		;46bf   ; BP: primera fila que se ve
	ld d,a			;46c2
	ld a,(0c04eh)		;46c3   ; T2: fila de la cola
	cp d			;46c6
	jp c,L_472D		;46c7
	ld a,(0c0c6h)		;46ca   ; YM: alto de la ventana, menos 1
	add a,d			;46cd
	ld d,a			;46ce
	ld a,(0c04eh)		;46cf   ; T2: fila de la cola
	cp d			;46d2
	jr c,L_46D8		;46d3
	jp nz,L_472D		;46d5
L_46D8:
	ld a,(0c062h)		;46d8   ; TM: marcha atras; 2, sin comprar
	ld d,a			;46db
	cp 000h		;46dc   ; TM: 0?
	jp nz,L_46EE		;46de
	ld a,(0c03ah)		;46e1   ; TD: direccion del tren; 0 accidentado, 5 parado
	ld d,a			;46e4
	cp 000h		;46e5   ; TD: 0?
	jr z,L_4704		;46e7
	call dibujo_de_carga		;46e9   ; El dibujo del coche de atras segun el tipo de tren
	jr L_4707		;46ec
L_46EE:
	ld a,(0c03ah)		;46ee   ; TD: direccion del tren; 0 accidentado, 5 parado
	ld d,a			;46f1
	cp 000h		;46f2   ; TD: 0?
	jr z,L_4704		;46f4
	ld de,000e0h		;46f6
	ld bc,(0c035h)		;46f9   ; TN: el tren de turno
	ld l,e			;46fd
	ld h,d			;46fe
	add hl,bc			;46ff   ; DE = DE + BC
	ld e,l			;4700
	ld d,h			;4701
	jr L_4707		;4702
L_4704:
	ld de,000cfh		;4704
L_4707:
	ld (0c003h),de		;4707   ; A0: dibujo, o dato de paso
	ld a,(0c049h)		;470b   ; T1: columna de la cola
	ld d,a			;470e
	ld (0c008h),a		;470f   ; A1: columna
	ld a,(0c04eh)		;4712   ; T2: fila de la cola
	ld d,a			;4715
	ld a,(0c0bch)		;4716   ; BP: primera fila que se ve
	sub d			;4719
	neg		;471a   ; al reves: A cambiado de signo
	ld d,a			;471c
	ld (0c00dh),a		;471d   ; A2: fila
	call guarda_punteros		;4720   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call pinta_celda_calada		;4723   ; Como pinta_celda, pero el color 0 no tapa
	call recupera_punteros		;4726   ; Los saca
	ld hl,0c13eh		;4729   ; OT: hay que hacer el ruido del tren
	inc (hl)			;472c
L_472D:
	ld a,(0c03ah)		;472d   ; TD: direccion del tren; 0 accidentado, 5 parado
	ld d,a			;4730
L_4731:
	ld a,(0c05dh)		;4731   ; TF: 0 el tren A, 1 pasajeros, 2 mercancias
	cp 000h		;4734   ; TF: 0?
	jr nz,L_474B		;4736
	ld de,(0c044h)		;4738   ; la fila mas al norte a la que ha llegado el tren A: la del progreso
	ld bc,(0c12ah)		;473c   ; YR: la fila mas al norte a la que ha llegado el tren A
	ld l,e			;4740
	ld h,d			;4741
	xor a			;4742
	sbc hl,bc		;4743   ; compara DE con BC
	jr nc,L_474B		;4745   ; la nueva es menor: la apunta
	ld (0c12ah),de		;4747   ; YR: la fila mas al norte a la que ha llegado el tren A
L_474B:
	ret			;474b
dibujo_de_carga:		; El dibujo del coche de atras segun el tipo de tren
	ld a,(0c035h)		;474c   ; TN: el tren de turno
	ld d,a			;474f
	cp 007h		;4750   ; TN: 7?
	jr z,L_476D		;4752
	ld de,000dbh		;4754
	ld bc,(0c05dh)		;4757   ; TF: 0 el tren A, 1 pasajeros, 2 mercancias
	ld l,e			;475b
	ld h,d			;475c
	add hl,bc			;475d   ; DE = DE + BC
	ld e,l			;475e
	ld d,h			;475f
	ld a,(0c076h)		;4760   ; TC: railes a bordo
	cp 000h		;4763   ; TC: 0?
	jr z,L_476C		;4765
	ld l,e			;4767
	ld h,d			;4768
	inc hl			;4769   ; DE = DE + 1
	ld e,l			;476a
	ld d,h			;476b
L_476C:
	ret			;476c
L_476D:
	ld de,000dfh		;476d   ; el tren del presidente
	ret			;4770

; ----------------------------------------------------------------------
; DATOS sin_pitar: 1 mientras se mueve la ventana: el panel se repinta sin
;   pitar
;   0x4771..0x4772  (1 bytes)
DATA_sin_pitar:
	defb 000h	; 4771

; ======================================================================
; CODIGO 0x4772..0x49ea  (632 bytes)
; ======================================================================


teclas_generales:		; Las teclas que valen siempre, el fin del plazo y el paso al tren siguiente
	ld a,(0c111h)		;4772   ; KB: la tecla
	ld d,a			;4775
	cp 000h		;4776   ; KB: 0?
	jr z,L_47DD		;4778
	ld a,(0c116h)		;477a   ; con el informe abierto no se mueve la ventana
	cp 000h		;477d   ; RP: 0?
	jr nz,L_47DD		;477f
	ld a,d			;4781
	cp 01eh		;4782
	jr nz,L_478F		;4784   ; arriba
	call guarda_punteros		;4786   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call desplaza		;4789   ; Guarda el tren y mueve la ventana
	call recupera_punteros		;478c   ; Los saca
L_478F:
	cp 01fh		;478f
	jr nz,L_479C		;4791   ; abajo
	call guarda_punteros		;4793   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call desplaza		;4796   ; Guarda el tren y mueve la ventana
	call recupera_punteros		;4799   ; Los saca
L_479C:
	cp 02eh		;479c
	jr nz,L_47A9		;479e   ; la tecla D
	call guarda_punteros		;47a0   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call tecla_ajustes		;47a3   ; La tecla D
	call recupera_punteros		;47a6   ; Los saca
L_47A9:
	cp 01bh		;47a9
	jr nz,L_47B6		;47ab   ; ESC
	call guarda_punteros		;47ad   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call suceso_pausa		;47b0   ; Suceso 2
	call recupera_punteros		;47b3   ; Los saca
L_47B6:
	cp 010h		;47b6
	jr nz,L_47C3		;47b8   ; CTRL+P
	call guarda_punteros		;47ba   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call suceso_parar		;47bd   ; Suceso 99
	call recupera_punteros		;47c0   ; Los saca
L_47C3:
	cp 051h		;47c3
	jr nz,L_47D0		;47c5   ; Q
	call guarda_punteros		;47c7   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call suceso_grabar		;47ca   ; Suceso 3
	call recupera_punteros		;47cd   ; Los saca
L_47D0:
	cp 071h		;47d0
	jr nz,L_47DD		;47d2   ; q
	call guarda_punteros		;47d4   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call suceso_grabar		;47d7   ; Suceso 3
	call recupera_punteros		;47da   ; Los saca
L_47DD:
	ld de,(0c0dah)		;47dd   ; DY: dia
	ld l,e			;47e1
	ld h,d			;47e2
	ld bc,0016dh		;47e3   ; 365: el dia 366 se acaba el plazo
	xor a			;47e6
	sbc hl,bc		;47e7   ; compara HL con BC
	jr c,L_47F6		;47e9
	jr z,L_47F6		;47eb
	call guarda_punteros		;47ed   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call fin_de_plazo		;47f0   ; Suceso 4
	call recupera_punteros		;47f3   ; Los saca
L_47F6:
	xor a			;47f6   ; la tecla, gastada
	ld (0c111h),a		;47f7   ; KB: la tecla
	call guarda_punteros		;47fa   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call guarda_tren		;47fd   ; Las 16 variables del tren, a su ficha
	call recupera_punteros		;4800   ; Los saca
	call guarda_punteros		;4803   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call pinta_mensaje		;4806   ; Escribe el mensaje MS y lo quita al cabo de cinco vueltas
	call recupera_punteros		;4809   ; Los saca
	ld de,(0c035h)		;480c   ; el siguiente tren
	inc de			;4810
	ld (0c035h),de		;4811   ; TN: el tren de turno
	ret			;4815
desplaza:		; Guarda el tren y mueve la ventana
	call guarda_punteros		;4816   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call guarda_tren		;4819   ; Las 16 variables del tren, a su ficha
	call recupera_punteros		;481c   ; Los saca
	call guarda_punteros		;481f   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call mueve_ventana		;4822   ; Sube o baja la ventana ocho filas
	call recupera_punteros		;4825   ; Los saca
	ld hl,04771h		;4828
	inc (hl)			;482b
	call pinta_panel		;482c   ; El panel que toque
	xor a			;482f
	ld (04771h),a		;4830   ; 1: no pites
	ret			;4833
fin_de_plazo:		; Suceso 4: ha pasado el ano
	ld d,004h		;4834
	jr pon_suceso		;4836
suceso_pausa:		; Suceso 2: ESC
	ld d,002h		;4838
	jr pon_suceso		;483a
suceso_parar:		; Suceso 99: CTRL+P
	ld d,063h		;483c
	jr pon_suceso		;483e
suceso_grabar:		; Suceso 3: Q
	ld d,003h		;4840
pon_suceso:		; WN = D, si no habia otro
	ld a,(0c11bh)		;4842   ; solo si no hay otro suceso
	cp 000h		;4845   ; WN: 0?
	jr nz,L_484D		;4847
	ld a,d			;4849
	ld (0c11bh),a		;484a   ; WN: suceso: 1 meta, 2 pausa, 3 grabar, 4 plazo, 99 parar
L_484D:
	ret			;484d
tecla_ajustes:		; La tecla D: de los trenes a los ajustes y al reves
	ld a,(0c0e4h)		;484e   ; CM: 1, en los ajustes
	cp 000h		;4851   ; CM: 0?
	jp z,L_486D		;4853
	xor a			;4856
	ld (0c0e4h),a		;4857   ; CM: 1, en los ajustes
	ld a,(0c102h)		;485a   ; DN: 1, de noche
	ld d,a			;485d
	cp 001h		;485e   ; DN: 1?
	jr nz,L_486B		;4860
	call guarda_punteros		;4862   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call quita_cursor_ajustes		;4865   ; Quita el cursor de los ajustes
	call recupera_punteros		;4868   ; Los saca
L_486B:
	jr pinta_panel		;486b
L_486D:
	ld hl,0c0e4h		;486d   ; CM: 1, en los ajustes
	inc (hl)			;4870
pinta_panel:		; El panel que toque: ajustes de noche, o el de siempre
	ld a,(0c0e4h)		;4871   ; CM: 1, en los ajustes
	ld d,a			;4874
	ld a,(0c102h)		;4875   ; DN: 1, de noche
	ld e,a			;4878
	ld l,e			;4879   ; 1 y 1: ajustes y noche
	ld h,d			;487a
	ld bc,00101h		;487b   ; 257
	xor a			;487e
	sbc hl,bc		;487f   ; compara HL con BC
	jr nz,L_488D		;4881
	call guarda_punteros		;4883   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call panel_ajustes		;4886   ; El panel de los puntos y las estaciones
	call recupera_punteros		;4889   ; Los saca
	ret			;488c
L_488D:
	ld a,(04771h)		;488d   ; 1: no pites
	ld d,a			;4890
	cp 000h		;4891
	jr nz,L_489F		;4893
	call guarda_punteros		;4895   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call panel_con_pitido		;4898   ; Pita, borra y pinta el panel de siempre
	call recupera_punteros		;489b   ; Los saca
	ret			;489e
L_489F:
	call guarda_punteros		;489f   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call panel_normal		;48a2   ; El panel de siempre
	call recupera_punteros		;48a5   ; Los saca
	ret			;48a8
avanza_reloj:		; Media hora mas; a medianoche cierra las cuentas del dia
	ld a,(0c0dfh)		;48a9   ; TI: hora
	ld d,a			;48ac
	ld a,(0c120h)		;48ad   ; TT: 1, y media
	or d			;48b0   ; solo a medianoche
	ld d,a			;48b1
	cp 000h		;48b2
	jr nz,L_48F9		;48b4
	ld de,(0c175h)		;48b6   ; los ingresos de ayer pasan a ser los de hace dos dias
	ld (0c17ah),de		;48ba   ; Q4: ingresos de antes de ayer
	ld de,(0c0eeh)		;48be   ; los de hoy, a ayer
	ld (0c175h),de		;48c2   ; Q3: ingresos de ayer
	ld de,(0c16bh)		;48c6   ; los gastos, igual
	ld (0c170h),de		;48ca   ; Q2: gastos de antes de ayer
	ld de,(0c166h)		;48ce   ; Q0: gastos del dia
	ld (0c16bh),de		;48d2   ; Q1: gastos de ayer
	ld de,00000h		;48d6
	ld (0c166h),de		;48d9   ; hoy empieza a cero
	ld (0c0eeh),de		;48dd   ; QP: ingresos de hoy
	ld (0c0e9h),de		;48e1   ; QM: gastos de hoy
	ld de,(0c0dah)		;48e5   ; DY: dia
	ld l,e			;48e9   ; el dia 334, aviso de que queda un mes
	ld h,d			;48ea
	ld bc,0014eh		;48eb   ; 334
	xor a			;48ee
	sbc hl,bc		;48ef   ; compara HL con BC
	jr nz,L_48F9		;48f1
	ld d,003h		;48f3
	ld a,d			;48f5
	ld (0c107h),a		;48f6   ; mensaje 3
L_48F9:
	xor a			;48f9
	ld (0c035h),a		;48fa   ; TN: el tren de turno
	call guarda_punteros		;48fd   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call carga_tren		;4900   ; Las 16 variables del tren, desde su ficha
	call recupera_punteros		;4903   ; Los saca
	xor a			;4906
	ld (0c08ah),a		;4907   ; MF: respuesta de la rutina
	ld a,(0c120h)		;490a   ; TT: 1, y media
	ld d,a			;490d
	inc d			;490e
	ld a,d			;490f   ; dos medias, una hora
	cp 002h		;4910
	jr c,L_4916		;4912
	ld d,000h		;4914
L_4916:
	ld a,d			;4916
	ld (0c120h),a		;4917   ; TT: 1, y media
	ld a,d			;491a
	cp 000h		;491b
	jp nz,L_496E		;491d
	ld a,(0c0dfh)		;4920   ; TI: hora
	ld d,a			;4923
	inc d			;4924
	ld a,d			;4925
	cp 018h		;4926
	jr c,L_4935		;4928
	ld de,(0c0dah)		;492a   ; 24 horas, un dia
	inc de			;492e
	ld (0c0dah),de		;492f   ; DY: dia
	ld d,000h		;4933
L_4935:
	ld a,d			;4935
	ld (0c0dfh),a		;4936   ; TI: hora
	ld a,d			;4939   ; a las 5
	cp 005h		;493a
	jr nz,L_4947		;493c
	call guarda_punteros		;493e   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call color_amanecer		;4941   ; A las 5
	call recupera_punteros		;4944   ; Los saca
L_4947:
	cp 007h		;4947
	jr nz,L_4954		;4949   ; a las 7
	call guarda_punteros		;494b   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call color_dia		;494e   ; A las 7
	call recupera_punteros		;4951   ; Los saca
L_4954:
	cp 011h		;4954
	jr nz,L_4961		;4956   ; a las 17
	call guarda_punteros		;4958   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call color_tarde		;495b   ; A las 17
	call recupera_punteros		;495e   ; Los saca
L_4961:
	cp 013h		;4961
	jr nz,L_496E		;4963   ; a las 19
	call guarda_punteros		;4965   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call color_noche		;4968   ; A las 19
	call recupera_punteros		;496b   ; Los saca
L_496E:
	ld a,(0c08ah)		;496e   ; MF: respuesta de la rutina
	cp 000h		;4971   ; MF: 0?
	jr z,pinta_fecha		;4973   ; El dia y la hora, abajo a la derecha, a las horas en punto
	ld a,(0c116h)		;4975   ; con el informe abierto, lo cierra al cambiar entre dia y noche
	ld d,a			;4978
	cp 001h		;4979   ; RP: 1?
	jr nz,L_498B		;497b
	call 0c889h		;497d   ; Pone a la vista la pagina 1 y la borra
	call guarda_punteros		;4980   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call cierra_informe		;4983   ; Quita el informe y repinta el mapa
	call recupera_punteros		;4986   ; Los saca
	jr L_49A5		;4989
L_498B:
	ld a,(0c0e4h)		;498b   ; CM: 1, en los ajustes
	ld d,a			;498e
	cp 001h		;498f   ; CM: 1?
	jr nz,L_49A5		;4991
	ld a,(0c102h)		;4993   ; y si estaba en los ajustes, vuelve al panel
	ld d,a			;4996
	cp 000h		;4997   ; DN: 0?
	jp nz,L_49A5		;4999
	call guarda_punteros		;499c   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call quita_cursor_ajustes		;499f   ; Quita el cursor de los ajustes
	call recupera_punteros		;49a2   ; Los saca
L_49A5:
	xor a			;49a5
	ld (0c0e4h),a		;49a6   ; CM: 1, en los ajustes
	call guarda_punteros		;49a9   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call panel_con_pitido		;49ac   ; Pita, borra y pinta el panel de siempre
	call recupera_punteros		;49af   ; Los saca
pinta_fecha:		; El dia y la hora, abajo a la derecha, a las horas en punto
	ld a,(0c120h)		;49b2   ; TT: 1, y media
	cp 000h		;49b5   ; TT: 0?
	jr nz,L_49E9		;49b7
	ld d,01ah		;49b9
	ld e,016h		;49bb
	call 0c786h		;49bd   ; Columna D y fila E, en letras de 8 x 8
	ld de,(0c0dah)		;49c0   ; DY: dia
	call 0c789h		;49c4   ; DE en tres cifras, con espacios delante
	ld bc,049eah		;49c7
	ld (0c87bh),bc		;49ca   ; primer puntero
	call 0c783h		;49ce   ; El texto de C87B, acabado en 0
	ld d,01ah		;49d1
	ld e,017h		;49d3
	call 0c786h		;49d5   ; Columna D y fila E, en letras de 8 x 8
	ld de,(0c0dfh)		;49d8   ; TI: hora
	call 0c789h		;49dc   ; DE en tres cifras, con espacios delante
	ld bc,049ech		;49df
	ld (0c87bh),bc		;49e2   ; primer puntero
	call 0c783h		;49e6   ; El texto de C87B, acabado en 0
L_49E9:
	ret			;49e9

; ----------------------------------------------------------------------
; DATOS texto_dia_hora: Los signos de dia (07) y hora (0A)
;   0x49ea..0x49ee  (4 bytes)
DATA_texto_dia_hora:
	defb 007h,000h,00ah,000h	; 49ea

; ======================================================================
; CODIGO 0x49ee..0x4ff1  (1539 bytes)
; ======================================================================


color_de_ahora:		; Pone el color del suelo que toca a la hora que es
	ld a,(0c0dfh)		;49ee   ; TI: hora
	ld d,a			;49f1
	cp 005h		;49f2   ; TI: 5?
	jr c,color_noche		;49f4   ; A las 19
	cp 007h		;49f6   ; TI: 7?
	jr c,color_amanecer		;49f8   ; A las 5
	cp 011h		;49fa   ; TI: 17?
	jr c,color_dia		;49fc   ; A las 7
	cp 013h		;49fe   ; TI: 19?
	jr c,color_tarde		;4a00   ; A las 17
	jr color_noche		;4a02
color_amanecer:		; A las 5: el suelo, azul; se acaba la noche
	ld a,00ah		;4a04
	out (099h),a		;4a06   ; el color 10 de la paleta
	ld a,090h		;4a08
	out (099h),a		;4a0a   ; rojo 1, azul 7
	ld a,017h		;4a0c
	out (09ah),a		;4a0e   ; verde 0
	ld a,000h		;4a10
	out (09ah),a		;4a12   ; un byte de la paleta
	xor a			;4a14
	ld (0c102h),a		;4a15   ; DN: 1, de noche
	ld e,001h		;4a18
	ld a,e			;4a1a
	ld (0c08ah),a		;4a1b   ; MF: respuesta de la rutina
	ret			;4a1e
color_dia:		; A las 7: el suelo, arena
	ld a,00ah		;4a1f
	out (099h),a		;4a21
	ld a,090h		;4a23
	out (099h),a		;4a25   ; rojo 5, azul 1
	ld a,051h		;4a27
	out (09ah),a		;4a29   ; verde 5
	ld a,005h		;4a2b
	out (09ah),a		;4a2d   ; un byte de la paleta
	ret			;4a2f
color_tarde:		; A las 17: el suelo, naranja
	ld a,00ah		;4a30
	out (099h),a		;4a32
	ld a,090h		;4a34
	out (099h),a		;4a36   ; rojo 7, azul 1
	ld a,071h		;4a38
	out (09ah),a		;4a3a   ; verde 2
	ld a,002h		;4a3c
	out (09ah),a		;4a3e   ; un byte de la paleta
	ret			;4a40
color_noche:		; A las 19: el suelo, negro; empieza la noche
	ld a,00ah		;4a41
	out (099h),a		;4a43
	ld a,090h		;4a45
	out (099h),a		;4a47   ; R#16 = 10
	ld a,000h		;4a49
	out (09ah),a		;4a4b   ; DN = 1
	ld a,000h		;4a4d
	out (09ah),a		;4a4f   ; un byte de la paleta
	ld e,001h		;4a51
	ld a,e			;4a53
	ld (0c102h),a		;4a54   ; DN: 1, de noche
	ld a,e			;4a57
	ld (0c08ah),a		;4a58   ; MF: respuesta de la rutina
	ld e,005h		;4a5b   ; de noche el tren A empieza parado
	ld a,e			;4a5d
	ld (0c125h),a		;4a5e   ; RJ: rumbo del tren A de noche
	ret			;4a61
mueve_tren:		; Un paso de un tren: la salida, la via, los puntos y la estacion
	ld a,(0c035h)		;4a62   ; el tren A no se mueve solo
	cp 000h		;4a65   ; TN: 0?
	jp z,L_4BA9		;4a67
	ld a,(0c03ah)		;4a6a   ; accidentado
	cp 000h		;4a6d   ; TD: 0?
	jp z,L_4BA9		;4a6f
	cp 005h		;4a72   ; parado en la salida
	jp z,L_4BA9		;4a74
	ld a,(0c07bh)		;4a77   ; TS: medias horas de espera
	ld d,a			;4a7a
	ld a,(0c062h)		;4a7b   ; TM: marcha atras; 2, sin comprar
	cp 000h		;4a7e   ; marcha atras hacen falta dos turnos por paso: va a mitad de velocidad
	jr z,L_4A89		;4a80
	ld a,d			;4a82
	cp 000h		;4a83
	jr nz,L_4A8E		;4a85
	ld d,002h		;4a87
L_4A89:
	ld a,d			;4a89
	cp 000h		;4a8a
	jr z,L_4A99		;4a8c
L_4A8E:
	dec d			;4a8e   ; una media hora menos
	ld a,d			;4a8f
	ld (0c07bh),a		;4a90   ; TS: medias horas de espera
	ld a,d			;4a93
	cp 000h		;4a94
	jp nz,L_4BA9		;4a96
L_4A99:
	ld a,(0c049h)		;4a99   ; la cola pasa a ser lo que se borra
	ld (0c053h),a		;4a9c   ; T3: columna que hay que borrar
	ld a,(0c04eh)		;4a9f   ; T2: fila de la cola
	ld (0c058h),a		;4aa2   ; T4: fila que hay que borrar
	ld a,(0c03fh)		;4aa5   ; y la cabeza, la cola
	ld (0c049h),a		;4aa8   ; T1: columna de la cola
	ld a,(0c044h)		;4aab   ; TY: fila de la cabeza
	ld (0c04eh),a		;4aae   ; T2: fila de la cola
	ld a,(0c03fh)		;4ab1   ; TX: columna de la cabeza
	ld (0c008h),a		;4ab4   ; A1: columna
	ld a,(0c044h)		;4ab7   ; TY: fila de la cabeza
	ld (0c00dh),a		;4aba   ; A2: fila
	ld a,(0c03ah)		;4abd   ; TD: direccion del tren; 0 accidentado, 5 parado
	ld (0c02bh),a		;4ac0   ; A8: direccion
	call guarda_punteros		;4ac3   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call 07ae6h		;4ac6   ; la casilla de delante
	call recupera_punteros		;4ac9   ; Los saca
	ld a,(0c008h)		;4acc   ; A1: columna
	ld (0c03fh),a		;4acf   ; TX: columna de la cabeza
	ld a,(0c00dh)		;4ad2   ; A2: fila
	ld (0c044h),a		;4ad5   ; TY: fila de la cabeza
L_4AD8:
	ld a,(0c03fh)		;4ad8   ; TX: columna de la cabeza
	ld (0c008h),a		;4adb   ; A1: columna
	ld a,(0c044h)		;4ade   ; la estacion, si la hay
	ld (0c00dh),a		;4ae1   ; A2: fila
	ld a,(0c035h)		;4ae4   ; TN: el tren de turno
	ld (0c09eh),a		;4ae7   ; ST: el tren que mira la estacion
	call guarda_punteros		;4aea   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call lee_estacion		;4aed   ; SI, SH y SS de la estacion que hay ahi
	call recupera_punteros		;4af0   ; Los saca
	ld a,(0c099h)		;4af3   ; SF: 0 si hay estacion
	cp 000h		;4af6   ; SF: 0?
	jr nz,L_4B1B		;4af8   ; hay estacion: se queda
	call guarda_punteros		;4afa   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call pinta_tren		;4afd   ; Borra la casilla que deja el tren y pinta sus dos coches
	call recupera_punteros		;4b00   ; Los saca
	call guarda_punteros		;4b03   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call hora_de_salida		;4b06   ; la hora a la que sale
	call recupera_punteros		;4b09   ; Los saca
	ld a,(0c035h)		;4b0c   ; TN: el tren de turno
	ld d,a			;4b0f
	cp 007h		;4b10   ; TN: 7?
	jp nc,L_4BA9		;4b12
	ld de,00001h		;4b15
	jp L_4BAC		;4b18
L_4B1B:
	ld a,(0c03fh)		;4b1b   ; TX: columna de la cabeza
	ld (0c008h),a		;4b1e   ; A1: columna
	ld a,(0c044h)		;4b21   ; TY: fila de la cabeza
	ld (0c00dh),a		;4b24   ; A2: fila
	call guarda_punteros		;4b27   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call lee_mapa		;4b2a   ; la via que hay alli
	call recupera_punteros		;4b2d   ; Los saca
	ld a,(0c03ah)		;4b30   ; TD: direccion del tren; 0 accidentado, 5 parado
	ld (0c02bh),a		;4b33   ; a donde lleva esa via viniendo en esa direccion
	call guarda_punteros		;4b36   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call 07ae0h		;4b39   ; Por la via A0 viniendo en la direccion A8
	call recupera_punteros		;4b3c   ; Los saca
	ld a,(0c02bh)		;4b3f   ; A8: direccion
	ld d,a			;4b42
	cp 000h		;4b43   ; A8: 0?
	jr z,L_4B61		;4b45   ; no hay via: descarrila
	ld a,(0c03ah)		;4b47   ; TD: direccion del tren; 0 accidentado, 5 parado
	add a,d			;4b4a
	ld d,a			;4b4b   ; si la suma es 10, es la direccion contraria: fin de via
	cp 00ah		;4b4c
	jr z,L_4B6F		;4b4e
	ld a,(0c02bh)		;4b50   ; A8: direccion
	ld d,a			;4b53
	ld (0c03ah),a		;4b54   ; TD: direccion del tren; 0 accidentado, 5 parado
	ld a,(0c030h)		;4b57   ; un punto: hay otra salida
	ld d,a			;4b5a
	cp 000h		;4b5b   ; A9: 0?
	jr nz,L_4B82		;4b5d
	jr L_4BA0		;4b5f
L_4B61:
	call guarda_punteros		;4b61   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call pinta_tren		;4b64   ; Borra la casilla que deja el tren y pinta sus dos coches
	call recupera_punteros		;4b67   ; Los saca
	ld de,00002h		;4b6a   ; MF = 2: descarrilado
	jr L_4BAC		;4b6d
L_4B6F:
	ld a,(0c02bh)		;4b6f   ; A8: direccion
	ld d,a			;4b72
	ld (0c03ah),a		;4b73   ; TD: direccion del tren; 0 accidentado, 5 parado
	call guarda_punteros		;4b76   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call da_la_vuelta		;4b79   ; Cambia la cabeza por la cola
	call recupera_punteros		;4b7c   ; Los saca
	jp L_4AD8		;4b7f
L_4B82:
	ld a,(0c035h)		;4b82   ; TN: el tren de turno
	ld d,a			;4b85
	ld (0c021h),a		;4b86   ; PT: tren (posicion en la ficha del punto)
	call guarda_punteros		;4b89   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call lee_punto		;4b8c   ; la posicion del punto para este tren
	call recupera_punteros		;4b8f   ; Los saca
	ld a,(0c026h)		;4b92   ; PD: como esta el punto
	cp 000h		;4b95   ; 0, por la principal
	jr z,L_4BA0		;4b97
	ld a,(0c030h)		;4b99   ; por la otra
	ld d,a			;4b9c
	ld (0c03ah),a		;4b9d   ; TD: direccion del tren; 0 accidentado, 5 parado
L_4BA0:
	call guarda_punteros		;4ba0   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call pinta_tren		;4ba3   ; Borra la casilla que deja el tren y pinta sus dos coches
	call recupera_punteros		;4ba6   ; Los saca
L_4BA9:
	ld de,00000h		;4ba9
L_4BAC:
	ld (0c08ah),de		;4bac   ; MF: respuesta de la rutina
	ld a,(0c05dh)		;4bb0   ; TF: 0 el tren A, 1 pasajeros, 2 mercancias
	ld d,a			;4bb3   ; un tren de mercancias mira si esta en el almacen
	cp 002h		;4bb4   ; TF: 2?
	jr nz,L_4BC1		;4bb6
	call guarda_punteros		;4bb8   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call carga_en_el_almacen		;4bbb   ; Un tren de mercancias vacio carga 25 railes en las vias 22 y 23 de la salida
	call recupera_punteros		;4bbe   ; Los saca
L_4BC1:
	ld a,(0c035h)		;4bc1   ; TN: el tren de turno
	ld d,a			;4bc4
	cp 007h		;4bc5   ; el del presidente mira si ha llegado
	jr nz,L_4BD2		;4bc7
	call guarda_punteros		;4bc9   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call mira_la_meta		;4bcc   ; Si el tren del presidente toca
	call recupera_punteros		;4bcf   ; Los saca
L_4BD2:
	ld a,(0c13eh)		;4bd2   ; OT: hay que hacer el ruido del tren
	cp 000h		;4bd5   ; OT: 0?
	jr z,L_4BED		;4bd7
	xor a			;4bd9
	ld (0c13eh),a		;4bda   ; OT: hay que hacer el ruido del tren
	ld a,007h		;4bdd   ; un tren que anda se oye: 7 ondas
	ld (0c17fh),a		;4bdf   ; B0: ondas del pitido
	ld a,003h		;4be2
	ld (0c184h),a		;4be4   ; B1: media onda alta
	ld (0c189h),a		;4be7   ; B2: media onda baja
	call pitido		;4bea   ; B0 ondas en el altavoz del teclado
L_4BED:
	ret			;4bed
hora_de_salida:		; TS = medias horas que espera en la estacion
	ld e,000h		;4bee
	ld a,(0c0a3h)		;4bf0   ; SS: salida, 0 HH, 1 las 6, 2 las 12, 3 las 18, 4 las 21
	ld d,a			;4bf3
	cp 000h		;4bf4   ; 0, HH: espera tres medias horas
	jr z,L_4C23		;4bf6
	ld a,006h		;4bf8   ; cada valor, seis horas mas: 6, 12, 18
	add a,e			;4bfa
	ld e,a			;4bfb
	dec d			;4bfc
	jr z,L_4C10		;4bfd
	ld a,006h		;4bff
	add a,e			;4c01
	ld e,a			;4c02
	dec d			;4c03
	jr z,L_4C10		;4c04
	ld a,006h		;4c06
	add a,e			;4c08
	ld e,a			;4c09
	dec d			;4c0a
	jr z,L_4C10		;4c0b
	inc e			;4c0d   ; el cuarto, 21
	inc e			;4c0e
	inc e			;4c0f
L_4C10:
	ld a,(0c0dfh)		;4c10   ; TI: hora
	sub e			;4c13   ; las horas que faltan
	neg		;4c14   ; al reves: A cambiado de signo
	ld e,a			;4c16
	jr z,L_4C1D		;4c17
	cp 080h		;4c19
	jr c,L_4C27		;4c1b
L_4C1D:
	ld a,018h		;4c1d   ; si ya ha pasado, manana
	add a,e			;4c1f
	ld e,a			;4c20
	jr L_4C27		;4c21
L_4C23:
	ld e,003h		;4c23
	jr L_4C31		;4c25
L_4C27:
	sla e		;4c27   ; en medias horas
	ld a,(0c120h)		;4c29   ; TT: 1, y media
	cp 000h		;4c2c   ; TT: 0?
	jr z,L_4C31		;4c2e
	dec e			;4c30   ; y si es y media, una menos
L_4C31:
	ld d,000h		;4c31
	ld (0c07bh),de		;4c33   ; TS: medias horas de espera
	ret			;4c37
da_la_vuelta:		; Cambia la cabeza por la cola
	ld a,(0c03fh)		;4c38   ; TX: columna de la cabeza
	ld d,a			;4c3b
	ld a,(0c049h)		;4c3c   ; T1: columna de la cola
	ld e,a			;4c3f
	ld (0c03fh),a		;4c40   ; TX: columna de la cabeza
	ld a,d			;4c43
	ld (0c049h),a		;4c44   ; T1: columna de la cola
	ld a,(0c044h)		;4c47   ; TY: fila de la cabeza
	ld d,a			;4c4a
	ld a,(0c04eh)		;4c4b   ; T2: fila de la cola
	ld e,a			;4c4e
	ld (0c044h),a		;4c4f   ; TY: fila de la cabeza
	ld a,d			;4c52
	ld (0c04eh),a		;4c53   ; T2: fila de la cola
	ld a,(0c062h)		;4c56   ; TM: marcha atras; 2, sin comprar
	ld d,a			;4c59
	cp 000h		;4c5a   ; TM: 0?
	jr z,L_4C60		;4c5c
	ld d,0ffh		;4c5e
L_4C60:
	inc d			;4c60
	ld a,d			;4c61
	ld (0c062h),a		;4c62   ; TM: marcha atras; 2, sin comprar
	ret			;4c65
carga_en_el_almacen:		; Un tren de mercancias vacio carga 25 railes en las vias 22 y 23 de la salida
	ld a,(0c044h)		;4c66   ; TY: fila de la cabeza
	ld d,a			;4c69
	cp 0f9h		;4c6a   ; fila 249
	jp nz,L_4D33		;4c6c
	ld a,(0c03fh)		;4c6f   ; TX: columna de la cabeza
	ld d,a			;4c72
	cp 015h		;4c73   ; columna 21 o mas
	jp c,L_4D33		;4c75
	ld a,(0c076h)		;4c78   ; TC: railes a bordo
	ld d,a			;4c7b
	cp 000h		;4c7c   ; ha de ir vacio
	jp nz,L_4D33		;4c7e
	ld a,(0c03ah)		;4c81   ; TD: direccion del tren; 0 accidentado, 5 parado
	ld d,a			;4c84
	cp 008h		;4c85   ; y subiendo
	jp nz,L_4D33		;4c87
	ld de,00000h		;4c8a
	ld (0c003h),de		;4c8d   ; A0: dibujo, o dato de paso
	ld de,00018h		;4c91
	ld (0c008h),de		;4c94   ; A1: columna
	call pone_material		;4c98   ; Un dibujo de la carga del almacen, con el altavoz abajo
	call guarda_punteros		;4c9b   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call gasto_material		;4c9e   ; 50
	call recupera_punteros		;4ca1   ; Los saca
	ld de,(0c076h)		;4ca4   ; TC: railes a bordo
	ld bc,00019h		;4ca8   ; 25 railes
	ld l,e			;4cab
	ld h,d			;4cac
	add hl,bc			;4cad   ; DE = DE + BC
	ld e,l			;4cae
	ld d,h			;4caf
	ld (0c076h),de		;4cb0   ; TC: railes a bordo
	call guarda_punteros		;4cb4   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call pinta_tren		;4cb7   ; Borra la casilla que deja el tren y pinta sus dos coches
	call recupera_punteros		;4cba   ; Los saca
	ld de,00000h		;4cbd
	ld (0c003h),de		;4cc0   ; A0: dibujo, o dato de paso
	ld de,00019h		;4cc4
	ld (0c008h),de		;4cc7   ; A1: columna
	call pone_material		;4ccb   ; Un dibujo de la carga del almacen, con el altavoz abajo
	ld de,00036h		;4cce
	ld (0c003h),de		;4cd1   ; A0: dibujo, o dato de paso
	ld de,00018h		;4cd5
	ld (0c008h),de		;4cd8   ; A1: columna
	call quita_material		;4cdc   ; Un dibujo de la carga del almacen, con el altavoz arriba
	ld de,00000h		;4cdf
	ld (0c003h),de		;4ce2   ; A0: dibujo, o dato de paso
	ld de,0001ah		;4ce6
	ld (0c008h),de		;4ce9   ; A1: columna
	call pone_material		;4ced   ; Un dibujo de la carga del almacen, con el altavoz abajo
	ld de,00036h		;4cf0
	ld (0c003h),de		;4cf3   ; A0: dibujo, o dato de paso
	ld de,00019h		;4cf7
	ld (0c008h),de		;4cfa   ; A1: columna
	call quita_material		;4cfe   ; Un dibujo de la carga del almacen, con el altavoz arriba
	ld de,00036h		;4d01
	ld (0c003h),de		;4d04   ; A0: dibujo, o dato de paso
	ld de,0001ah		;4d08
	ld (0c008h),de		;4d0b   ; A1: columna
pone_material:		; Un dibujo de la carga del almacen, con el altavoz abajo
	call altavoz_abajo		;4d0f   ; Lo baja
	jr L_4D17		;4d12
quita_material:		; Un dibujo de la carga del almacen, con el altavoz arriba
	call altavoz_arriba		;4d14   ; Sube el bit de la tecla
L_4D17:
	ld de,000fah		;4d17
	ld (0c00dh),de		;4d1a   ; A2: fila
	call pinta_si_se_ve		;4d1e   ; Pinta A0 en la casilla
	ld bc,00800h		;4d21
	ld (0c87bh),bc		;4d24   ; primer puntero
L_4D28:
	ld hl,(0c87bh)		;4d28   ; pausa
	dec hl			;4d2b
	ld (0c87bh),hl		;4d2c   ; primer puntero
	ld a,h			;4d2f
	or l			;4d30   ; HL = 0?
	jr nz,L_4D28		;4d31
L_4D33:
	call altavoz_abajo		;4d33   ; Lo baja
	ret			;4d36
mira_la_meta:		; Si el tren del presidente toca (18, 9), suceso 1
	ld a,(0c03fh)		;4d37   ; TX: columna de la cabeza
	ld d,a			;4d3a
	cp 012h		;4d3b   ; columna 18
	jr nz,L_4D47		;4d3d
	ld a,(0c044h)		;4d3f   ; TY: fila de la cabeza
	ld d,a			;4d42
	cp 009h		;4d43   ; fila 9
	jr z,L_4D58		;4d45
L_4D47:
	ld a,(0c049h)		;4d47   ; T1: columna de la cola
	ld d,a			;4d4a
	cp 012h		;4d4b   ; T1: 18?
	jr nz,L_4D57		;4d4d
	ld a,(0c04eh)		;4d4f   ; T2: fila de la cola
	ld d,a			;4d52
	cp 009h		;4d53   ; T2: 9?
	jr z,L_4D58		;4d55
L_4D57:
	ret			;4d57
L_4D58:
	ld a,(0c11bh)		;4d58   ; si no hay otro suceso
	cp 000h		;4d5b   ; WN: 0?
	jr nz,L_4D6D		;4d5d
	ld a,(0c157h)		;4d5f   ; ni ha llegado ya antes
	cp 000h		;4d62   ; VF: 0?
	jr nz,L_4D6D		;4d64
	ld de,00001h		;4d66
	ld (0c11bh),de		;4d69   ; WN: suceso: 1 meta, 2 pausa, 3 grabar, 4 plazo, 99 parar
L_4D6D:
	ret			;4d6d
pinta_si_se_ve:		; Pinta A0 en la casilla (A1, A2) del mapa si cae en la ventana
	ld de,(0c00dh)		;4d6e   ; A2: fila
	ld bc,(0c0bch)		;4d72   ; BP: primera fila que se ve
	ld l,e			;4d76
	ld h,d			;4d77
	xor a			;4d78
	sbc hl,bc		;4d79   ; DE = DE - BC
	ld e,l			;4d7b
	ld d,h			;4d7c
	jp m,L_4D9A		;4d7d
	ld bc,(0c0c6h)		;4d80   ; YM: alto de la ventana, menos 1
	ld l,e			;4d84
	ld h,d			;4d85
	xor a			;4d86
	sbc hl,bc		;4d87   ; compara DE con BC
	jr c,L_4D8D		;4d89
	jr nz,L_4D9A		;4d8b
L_4D8D:
	ld (0c00dh),de		;4d8d   ; A2: fila
	call guarda_punteros		;4d91   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call pinta_celda		;4d94   ; Copia el dibujo A0 a la casilla
	call recupera_punteros		;4d97   ; Los saca
L_4D9A:
	ret			;4d9a
carga_material:		; Coge un monton de 25 railes de la estacion
	xor a			;4d9b
	ld (0c148h),a		;4d9c   ; CS: 1 campanilla de cargar, 2 de descargar
	ld a,(0c03fh)		;4d9f   ; TX: columna de la cabeza
	ld d,a			;4da2
	ld (0c008h),a		;4da3   ; A1: columna
	ld a,(0c044h)		;4da6   ; TY: fila de la cabeza
	ld d,a			;4da9
	ld (0c00dh),a		;4daa   ; A2: fila
	call guarda_punteros		;4dad   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call copia_vecinas		;4db0   ; Las 25 casillas de alrededor, a la matriz S del BASIC
	ld ix,(0c87bh)		;4db3   ; primer puntero
	call recupera_punteros		;4db7   ; Los saca
	ld (0c87bh),ix		;4dba   ; primer puntero
	ld hl,(0c87bh)		;4dbe   ; primer puntero
	ld bc,0ffe0h		;4dc1   ; 32 casillas atras
	add hl,bc			;4dc4
	ld d,(hl)			;4dc5
	ld a,d			;4dc6   ; encima de la via hay una estacion horizontal (0x31)?
	cp 031h		;4dc7
	jr z,L_4DE9		;4dc9
	call busca_monton_v		;4dcb   ; El primer monton de una estacion vertical, a su izquierda
	ld a,(0c881h)		;4dce   ; la respuesta
	cp 000h		;4dd1
	jr nz,L_4E44		;4dd3
	ld a,(0c03fh)		;4dd5   ; el monton esta dos columnas a la izquierda
	ld d,a			;4dd8
	dec d			;4dd9
	dec d			;4dda
	ld a,d			;4ddb
	ld (0c008h),a		;4ddc   ; A1: columna
	ld a,(0c044h)		;4ddf   ; TY: fila de la cabeza
	add a,e			;4de2
	ld e,a			;4de3
	ld (0c00dh),a		;4de4   ; A2: fila
	jr L_4E05		;4de7
L_4DE9:
	call busca_monton_h		;4de9   ; El primer monton de una estacion horizontal, encima
	ld a,(0c881h)		;4dec   ; la respuesta
	cp 000h		;4def
	jr nz,L_4E44		;4df1
	ld a,(0c044h)		;4df3   ; el monton esta dos filas mas arriba
	ld d,a			;4df6
	dec d			;4df7
	dec d			;4df8
	ld a,d			;4df9
	ld (0c00dh),a		;4dfa   ; A2: fila
	ld a,(0c03fh)		;4dfd   ; TX: columna de la cabeza
	add a,e			;4e00
	ld e,a			;4e01
	ld (0c008h),a		;4e02   ; A1: columna
L_4E05:
	ld de,00001h		;4e05   ; queda hierba
	ld (0c003h),de		;4e08   ; A0: dibujo, o dato de paso
	call guarda_punteros		;4e0c   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call escribe_mapa		;4e0f   ; Mapa
	call recupera_punteros		;4e12   ; Los saca
	call guarda_punteros		;4e15   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call pinta_si_se_ve		;4e18   ; Pinta A0 en la casilla
	call recupera_punteros		;4e1b   ; Los saca
	ld de,(0c076h)		;4e1e   ; 25 mas
	ld bc,00019h		;4e22
	ld l,e			;4e25
	ld h,d			;4e26
	add hl,bc			;4e27   ; DE = DE + BC
	ld e,l			;4e28
	ld d,h			;4e29
	ld (0c076h),de		;4e2a   ; TC: railes a bordo
	call guarda_punteros		;4e2e   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call pinta_tren		;4e31   ; Borra la casilla que deja el tren y pinta sus dos coches
	call recupera_punteros		;4e34   ; Los saca
	call guarda_punteros		;4e37   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call gasto_mover_carga		;4e3a   ; 4
	call recupera_punteros		;4e3d   ; Los saca
	ld hl,0c148h		;4e40   ; CS: 1 campanilla de cargar, 2 de descargar
	inc (hl)			;4e43   ; CS = 1: suena la campanilla de cargar
L_4E44:
	ret			;4e44
busca_monton_v:		; El primer monton de una estacion vertical, a su izquierda
	ld hl,(0c87bh)		;4e45   ; primer puntero
	ld bc,0001eh		;4e48
	add hl,bc			;4e4b
	ld d,(hl)			;4e4c
	ld a,d			;4e4d   ; 0x36: un monton
	cp 036h		;4e4e
	jp z,L_4FEA		;4e50
	ld hl,(0c87bh)		;4e53   ; primer puntero
	ld bc,0fffeh		;4e56   ; 2 casillas atras
	add hl,bc			;4e59
	ld d,(hl)			;4e5a
	ld a,d			;4e5b
	cp 036h		;4e5c
	jp z,L_4FE6		;4e5e
	ld hl,(0c87bh)		;4e61   ; primer puntero
	ld bc,0ffdeh		;4e64   ; 34 casillas atras
	add hl,bc			;4e67
	ld d,(hl)			;4e68
	jr L_4E8F		;4e69
busca_monton_h:		; El primer monton de una estacion horizontal, encima
	ld hl,(0c87bh)		;4e6b   ; primer puntero
	ld bc,0ffc1h		;4e6e   ; 63 casillas atras
	add hl,bc			;4e71
	ld d,(hl)			;4e72
	ld a,d			;4e73
	cp 036h		;4e74
	jp z,L_4FEA		;4e76
	ld hl,(0c87bh)		;4e79   ; primer puntero
	ld bc,0ffc0h		;4e7c   ; 64 casillas atras
	add hl,bc			;4e7f
	ld d,(hl)			;4e80
	ld a,d			;4e81
	cp 036h		;4e82
	jp z,L_4FE6		;4e84
	ld hl,(0c87bh)		;4e87   ; primer puntero
	ld bc,0ffbfh		;4e8a   ; 65 casillas atras
	add hl,bc			;4e8d
	ld d,(hl)			;4e8e
L_4E8F:
	ld a,d			;4e8f
	cp 036h		;4e90
	jp z,L_4FE2		;4e92
	ld a,001h		;4e95   ; no hay ninguno
	ld (0c881h),a		;4e97   ; la respuesta
	ret			;4e9a
descarga_material:		; Deja 25 railes en la estacion
	xor a			;4e9b
	ld (0c148h),a		;4e9c   ; CS: 1 campanilla de cargar, 2 de descargar
	ld a,(0c03fh)		;4e9f   ; TX: columna de la cabeza
	ld d,a			;4ea2
	ld (0c008h),a		;4ea3   ; A1: columna
	ld a,(0c044h)		;4ea6   ; TY: fila de la cabeza
	ld d,a			;4ea9
	ld (0c00dh),a		;4eaa   ; A2: fila
	call copia_vecinas		;4ead   ; Las 25 casillas de alrededor, a la matriz S del BASIC
	ld hl,(0c87bh)		;4eb0   ; primer puntero
	ld bc,0ffe0h		;4eb3   ; 32 casillas atras
	add hl,bc			;4eb6
	ld d,(hl)			;4eb7
	ld a,d			;4eb8
	cp 031h		;4eb9
	jp z,L_4ECB		;4ebb
	call busca_hueco_v		;4ebe   ; El primer hueco libre a la izquierda de una estacion vertical
	ld a,(0c881h)		;4ec1   ; la respuesta
	cp 000h		;4ec4
	jr nz,L_4F18		;4ec6
	jp L_4ED5		;4ec8
L_4ECB:
	call busca_hueco_h		;4ecb   ; El primer hueco libre encima de una estacion horizontal
	ld a,(0c881h)		;4ece   ; la respuesta
	cp 000h		;4ed1
	jr nz,L_4F18		;4ed3
L_4ED5:
	ld de,00036h		;4ed5   ; un monton: 0x36
	ld (0c003h),de		;4ed8   ; A0: dibujo, o dato de paso
	call guarda_punteros		;4edc   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call escribe_mapa		;4edf   ; Mapa
	call recupera_punteros		;4ee2   ; Los saca
	call guarda_punteros		;4ee5   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call pinta_si_se_ve		;4ee8   ; Pinta A0 en la casilla
	call recupera_punteros		;4eeb   ; Los saca
	ld de,(0c076h)		;4eee   ; TC: railes a bordo
	ld bc,00019h		;4ef2   ; 25 menos
	ld l,e			;4ef5
	ld h,d			;4ef6
	xor a			;4ef7
	sbc hl,bc		;4ef8   ; DE = DE - BC
	ld e,l			;4efa
	ld d,h			;4efb
	ld (0c076h),de		;4efc   ; TC: railes a bordo
	call guarda_punteros		;4f00   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call pinta_tren		;4f03   ; Borra la casilla que deja el tren y pinta sus dos coches
	call recupera_punteros		;4f06   ; Los saca
	call guarda_punteros		;4f09   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call gasto_mover_carga		;4f0c   ; 4
	call recupera_punteros		;4f0f   ; Los saca
	ld d,002h		;4f12
	ld a,d			;4f14
	ld (0c148h),a		;4f15   ; CS = 2: suena la de descargar
L_4F18:
	ret			;4f18
busca_hueco_v:		; El primer hueco libre a la izquierda de una estacion vertical
	ld hl,(0c87bh)		;4f19   ; primer puntero
	ld bc,0ffdeh		;4f1c   ; 34 casillas atras
	add hl,bc			;4f1f
	ld d,(hl)			;4f20
	ld a,d			;4f21
	cp 001h		;4f22   ; vacia o con hierba
	jr c,L_4F28		;4f24
	jr nz,L_4F35		;4f26
L_4F28:
	ld d,0feh		;4f28
	ld e,0ffh		;4f2a
	call hueco_sin_tren		;4f2c   ; D = trenes que hay en el hueco
	ld a,d			;4f2f
	cp 000h		;4f30
	jp z,L_4FEC		;4f32
L_4F35:
	ld hl,(0c87bh)		;4f35   ; primer puntero
	ld bc,0fffeh		;4f38   ; 2 casillas atras
	add hl,bc			;4f3b
	ld d,(hl)			;4f3c
	ld a,d			;4f3d
	cp 002h		;4f3e
	jr nc,L_4F4F		;4f40
	ld d,0feh		;4f42
	ld e,000h		;4f44
	call hueco_sin_tren		;4f46   ; D = trenes que hay en el hueco
	ld a,d			;4f49
	cp 000h		;4f4a
	jp z,L_4FEC		;4f4c
L_4F4F:
	ld hl,(0c87bh)		;4f4f   ; primer puntero
	ld bc,0001eh		;4f52
	add hl,bc			;4f55
	ld d,(hl)			;4f56
	ld a,d			;4f57
	cp 002h		;4f58
	jr nc,L_4F69		;4f5a
	ld d,0feh		;4f5c
	ld e,001h		;4f5e
	call hueco_sin_tren		;4f60   ; D = trenes que hay en el hueco
	ld a,d			;4f63
	cp 000h		;4f64
	jp z,L_4FEC		;4f66
L_4F69:
	ld a,001h		;4f69   ; no hay sitio
	ld (0c881h),a		;4f6b   ; la respuesta
	ret			;4f6e
busca_hueco_h:		; El primer hueco libre encima de una estacion horizontal
	ld hl,(0c87bh)		;4f6f   ; primer puntero
	ld bc,0ffbfh		;4f72   ; 65 casillas atras
	add hl,bc			;4f75
	ld d,(hl)			;4f76
	ld a,d			;4f77
	cp 002h		;4f78
	jr nc,L_4F88		;4f7a
	ld d,0ffh		;4f7c
	ld e,0feh		;4f7e
	call hueco_sin_tren		;4f80   ; D = trenes que hay en el hueco
	ld a,d			;4f83
	cp 000h		;4f84
	jr z,L_4FEC		;4f86
L_4F88:
	ld hl,(0c87bh)		;4f88   ; primer puntero
	ld bc,0ffc0h		;4f8b   ; 64 casillas atras
	add hl,bc			;4f8e
	ld d,(hl)			;4f8f
	ld a,d			;4f90
	cp 002h		;4f91
	jp nc,L_4FA2		;4f93
	ld d,000h		;4f96
	ld e,0feh		;4f98
	call hueco_sin_tren		;4f9a   ; D = trenes que hay en el hueco
	ld a,d			;4f9d
	cp 000h		;4f9e
	jr z,L_4FEC		;4fa0
L_4FA2:
	ld hl,(0c87bh)		;4fa2   ; primer puntero
	ld bc,0ffc1h		;4fa5   ; 63 casillas atras
	add hl,bc			;4fa8
	ld d,(hl)			;4fa9
	ld a,d			;4faa
	cp 005h		;4fab
	jp nc,L_4FBC		;4fad
	ld d,001h		;4fb0
	ld e,0feh		;4fb2
	call hueco_sin_tren		;4fb4   ; D = trenes que hay en el hueco
	ld a,d			;4fb7
	cp 000h		;4fb8
	jr z,L_4FEC		;4fba
L_4FBC:
	ld a,001h		;4fbc
	ld (0c881h),a		;4fbe   ; la respuesta
	ret			;4fc1
hueco_sin_tren:		; D = trenes que hay en el hueco (D, E) contado desde el tren
	ld a,(0c03fh)		;4fc2   ; TX: columna de la cabeza
	add a,d			;4fc5
	ld d,a			;4fc6
	ld a,(0c044h)		;4fc7   ; TY: fila de la cabeza
	add a,e			;4fca
	ld e,a			;4fcb
	ld a,d			;4fcc
	ld (0c008h),a		;4fcd   ; A1: columna
	ld a,e			;4fd0
	ld (0c00dh),a		;4fd1   ; A2: fila
	call guarda_punteros		;4fd4   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call trenes_en		;4fd7   ; MF = cuantos trenes tocan la casilla
	call recupera_punteros		;4fda   ; Los saca
	ld a,(0c08ah)		;4fdd   ; MF: respuesta de la rutina
	ld d,a			;4fe0
	ret			;4fe1
L_4FE2:
	ld e,0ffh		;4fe2
	jr L_4FEC		;4fe4
L_4FE6:
	ld e,000h		;4fe6
	jr L_4FEC		;4fe8
L_4FEA:
	ld e,001h		;4fea
L_4FEC:
	xor a			;4fec
	ld (0c881h),a		;4fed   ; la respuesta
	ret			;4ff0

; ----------------------------------------------------------------------
; DATOS via_de_antes: La via donde estaba el tren A
;   0x4ff1..0x4ff2  (1 bytes)
DATA_via_de_antes:
	defb 000h	; 4ff1

; ======================================================================
; CODIGO 0x4ff2..0x50ed  (251 bytes)
; ======================================================================


panel_con_pitido:		; Pita, borra y pinta el panel de siempre
	push af			;4ff2
	ld a,032h		;4ff3
	ld (0c17fh),a		;4ff5   ; B0: ondas del pitido
	ld a,004h		;4ff8
	ld (0c184h),a		;4ffa   ; B1: media onda alta
	ld (0c189h),a		;4ffd   ; B2: media onda baja
	call pitido		;5000   ; B0 ondas en el altavoz del teclado
	pop af			;5003
	call guarda_punteros		;5004   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call borra_panel		;5007   ; Borra el panel de la derecha si hace falta
	call recupera_punteros		;500a   ; Los saca
panel_normal:		; El panel de siempre: INS y DEL, la carga y las ordenes
	call guarda_punteros		;500d   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call panel_ins_del		;5010   ; Las palabras INS y DEL, con la que manda en negativo
	call pinta_carga		;5013   ; La carga del tren A, en toneladas
	call recupera_punteros		;5016   ; Los saca
	call marco		;5019   ; El marco verde del panel
	ld d,01ah		;501c
	ld e,00bh		;501e
	call 0c786h		;5020   ; Columna D y fila E, en letras de 8 x 8
	ld bc,052c7h		;5023
	ld (0c87bh),bc		;5026   ; primer puntero
	call 0c783h		;502a   ; El texto de C87B, acabado en 0
	ld d,01bh		;502d
	ld e,00ch		;502f
	call 0c786h		;5031   ; Columna D y fila E, en letras de 8 x 8
	ld bc,052b6h		;5034
	ld (0c87bh),bc		;5037   ; primer puntero
	call 0c783h		;503b   ; El texto de C87B, acabado en 0
	ld bc,000c1h		;503e
	ld (0c87fh),bc		;5041   ; tercer puntero
	ld d,034h		;5045
	ld e,018h		;5047
	call pinta_signo		;5049   ; El dibujo C87F en el panel
	ld d,01bh		;504c
	ld e,00dh		;504e
	call 0c786h		;5050   ; Columna D y fila E, en letras de 8 x 8
	ld bc,052bah		;5053
	ld (0c87bh),bc		;5056   ; primer puntero
	call 0c783h		;505a   ; El texto de C87B, acabado en 0
	ld bc,000c6h		;505d
	ld (0c87fh),bc		;5060   ; tercer puntero
	ld d,034h		;5064
	ld e,01ah		;5066
	call pinta_signo		;5068   ; El dibujo C87F en el panel
	ld d,01bh		;506b
	ld e,00eh		;506d
	call 0c786h		;506f   ; Columna D y fila E, en letras de 8 x 8
	ld bc,052beh		;5072
	ld (0c87bh),bc		;5075   ; primer puntero
	call 0c783h		;5079   ; El texto de C87B, acabado en 0
	ld bc,000c8h		;507c
	ld (0c87fh),bc		;507f   ; tercer puntero
	ld d,034h		;5083
	ld e,01ch		;5085
	call pinta_signo		;5087   ; El dibujo C87F en el panel
	ld a,(0c102h)		;508a   ; DN: 1, de noche
	cp 000h		;508d   ; DN: 0?
	jr z,L_50B0		;508f
	ld d,01bh		;5091
	ld e,00fh		;5093
	call 0c786h		;5095   ; Columna D y fila E, en letras de 8 x 8
	ld bc,052c3h		;5098
	ld (0c87bh),bc		;509b   ; primer puntero
	call 0c783h		;509f   ; El texto de C87B, acabado en 0
	ld bc,000cah		;50a2
	ld (0c87fh),bc		;50a5   ; tercer puntero
	ld d,034h		;50a9
	ld e,01eh		;50ab
	call pinta_signo		;50ad   ; El dibujo C87F en el panel
L_50B0:
	ld d,001h		;50b0
	ld a,d			;50b2
	ld (0c0f8h),a		;50b3   ; WF: 1, hay que borrar el panel
	ret			;50b6
marco:		; El marco verde del panel
	ld d,01ah		;50b7
	ld e,001h		;50b9
	call 0c786h		;50bb   ; Columna D y fila E, en letras de 8 x 8
	ld bc,050edh		;50be
	ld (0c87bh),bc		;50c1   ; primer puntero
	call 0c783h		;50c5   ; El texto de C87B, acabado en 0
	ld d,01ah		;50c8
	ld e,019h		;50ca
	call 0c786h		;50cc   ; Columna D y fila E, en letras de 8 x 8
	ld bc,050f4h		;50cf
	ld (0c87bh),bc		;50d2   ; primer puntero
	call 0c783h		;50d6   ; El texto de C87B, acabado en 0
	ld d,01fh		;50d9
	ld c,017h		;50db
	ld e,002h		;50dd
L_50DF:
	call 0c786h		;50df   ; Columna D y fila E, en letras de 8 x 8
	ld a,012h		;50e2
	call 0c88fh		;50e4   ; La letra A en
	inc e			;50e7
	dec c			;50e8
	jp nz,L_50DF		;50e9
	ret			;50ec

; ----------------------------------------------------------------------
; DATOS texto_marco: Las filas de arriba y de abajo del marco verde
;   0x50ed..0x50fb  (14 bytes)
DATA_texto_marco:
	defb 010h,010h,010h,010h,010h,011h,000h,010h,010h,010h,010h,010h,013h,000h	; 50ed  ..............

; ======================================================================
; CODIGO 0x50fb..0x5189  (142 bytes)
; ======================================================================


panel_ins_del:		; Las palabras INS y DEL, con la que manda en negativo
	ld d,01ah		;50fb
	ld e,002h		;50fd
	call 0c786h		;50ff   ; Columna D y fila E, en letras de 8 x 8
	ld bc,052ach		;5102
	ld (0c87bh),bc		;5105   ; primer puntero
	call guarda_punteros		;5109   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call 0c783h		;510c   ; El texto de C87B, acabado en 0
	call recupera_punteros		;510f   ; Los saca
	ld bc,000e0h		;5112
	ld (0c87fh),bc		;5115   ; tercer puntero
	ld d,034h		;5119
	ld e,00ch		;511b
	call pinta_signo		;511d   ; El dibujo C87F en el panel
	ld d,01bh		;5120
	ld e,006h		;5122
	call 0c786h		;5124   ; Columna D y fila E, en letras de 8 x 8
	ld bc,052b0h		;5127
	ld (0c87bh),bc		;512a   ; primer puntero
	call guarda_punteros		;512e   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call 0c783h		;5131   ; El texto de C87B, acabado en 0
	call recupera_punteros		;5134   ; Los saca
	ld d,01bh		;5137
	ld e,003h		;5139
	call 0c786h		;513b   ; Columna D y fila E, en letras de 8 x 8
	ld bc,05191h		;513e
	ld (0c87bh),bc		;5141   ; primer puntero
	call 0c783h		;5145   ; El texto de C87B, acabado en 0
	ld d,01bh		;5148
	ld e,004h		;514a
	call 0c786h		;514c   ; Columna D y fila E, en letras de 8 x 8
	ld bc,05191h		;514f
	ld (0c87bh),bc		;5152   ; primer puntero
	call 0c783h		;5156   ; El texto de C87B, acabado en 0
	ld d,01bh		;5159
	ld e,003h		;515b
	call 0c786h		;515d   ; Columna D y fila E, en letras de 8 x 8
	ld bc,05189h		;5160
	ld (0c87bh),bc		;5163   ; primer puntero
	call 0c783h		;5167   ; El texto de C87B, acabado en 0
	ld d,01bh		;516a
	ld e,004h		;516c
	call 0c786h		;516e   ; Columna D y fila E, en letras de 8 x 8
	ld bc,0518dh		;5171
	ld (0c87bh),bc		;5174   ; primer puntero
	call 0c783h		;5178   ; El texto de C87B, acabado en 0
	ld a,(0c10ch)		;517b   ; RM: 0 INS, 1 DEL
	or a			;517e
	jr z,L_5185		;517f
	call resalta_del		;5181   ; Invierte la fila de DEL
	ret			;5184
L_5185:
	call resalta_ins		;5185   ; Invierte la fila de INS
	ret			;5188

; ----------------------------------------------------------------------
; DATOS texto_ins_del: INS, DEL y tres espacios
;   0x5189..0x5195  (12 bytes)
DATA_texto_ins_del:
	defb 049h,04eh,053h,000h,044h,045h,04ch,000h,020h,020h,020h,000h	; 5189  INS.DEL.   .

; ======================================================================
; CODIGO 0x5195..0x52ac  (279 bytes)
; ======================================================================


resalta_ins:		; Invierte la fila de INS
	ld a,002h		;5195
	out (099h),a		;5197
	ld a,08fh		;5199
	out (099h),a		;519b   ; R#15 = 2
	in a,(099h)		;519d   ; el registro de estado
	and 001h		;519f
	jp nz,resalta_ins		;51a1   ; Invierte la fila de INS
	xor a			;51a4
	out (099h),a		;51a5
	ld a,08fh		;51a7
	out (099h),a		;51a9   ; R#15 = 0
	in a,(099h)		;51ab   ; el registro de estado
	ld a,024h		;51ad
	out (099h),a		;51af
	ld a,091h		;51b1
	out (099h),a		;51b3   ; R#17 = 36
	ld a,0d8h		;51b5
	out (09bh),a		;51b7   ; R#36, DX, baja
	xor a			;51b9
	out (09bh),a		;51ba   ; R#37, DX, alta
	ld a,018h		;51bc
	out (09bh),a		;51be   ; R#38, DY, baja
	ld a,001h		;51c0
	out (09bh),a		;51c2   ; R#39, DY: la pagina
	ld a,018h		;51c4
	out (09bh),a		;51c6   ; R#40, NX, baja
	ld a,000h		;51c8
	out (09bh),a		;51ca   ; R#41, NX, alta
	ld a,008h		;51cc
	out (09bh),a		;51ce   ; R#42, NY, baja
	xor a			;51d0
	out (09bh),a		;51d1   ; R#43, NY, alta
	ld a,0ffh		;51d3
	out (09bh),a		;51d5   ; R#44, el color
	ld a,000h		;51d7
	out (09bh),a		;51d9   ; R#45, hacia donde
	ld a,08bh		;51db
	out (09bh),a		;51dd   ; R#46, la orden
	ret			;51df
resalta_del:		; Invierte la fila de DEL
	ld a,002h		;51e0
	out (099h),a		;51e2
	ld a,08fh		;51e4
	out (099h),a		;51e6   ; R#15 = 2
	in a,(099h)		;51e8   ; el registro de estado
	and 001h		;51ea
	jp nz,resalta_del		;51ec   ; Invierte la fila de DEL
	xor a			;51ef
	out (099h),a		;51f0
	ld a,08fh		;51f2
	out (099h),a		;51f4   ; R#15 = 0
	in a,(099h)		;51f6   ; el registro de estado
	ld a,024h		;51f8
	out (099h),a		;51fa
	ld a,091h		;51fc
	out (099h),a		;51fe   ; R#17 = 36
	ld a,0d8h		;5200
	out (09bh),a		;5202   ; R#36, DX, baja
	xor a			;5204
	out (09bh),a		;5205   ; R#37, DX, alta
	ld a,020h		;5207
	out (09bh),a		;5209   ; R#38, DY, baja
	ld a,001h		;520b
	out (09bh),a		;520d   ; R#39, DY: la pagina
	ld a,018h		;520f
	out (09bh),a		;5211   ; R#40, NX, baja
	ld a,000h		;5213
	out (09bh),a		;5215   ; R#41, NX, alta
	ld a,008h		;5217
	out (09bh),a		;5219   ; R#42, NY, baja
	xor a			;521b
	out (09bh),a		;521c   ; R#43, NY, alta
	ld a,0ffh		;521e
	out (09bh),a		;5220   ; R#44, el color
	ld a,000h		;5222
	out (09bh),a		;5224   ; R#45, hacia donde
	ld a,08bh		;5226
	out (09bh),a		;5228   ; R#46, la orden
	ret			;522a
pinta_carga:		; La carga del tren A, en toneladas: 10 por rail
	ld a,(0c102h)		;522b   ; DN: 1, de noche
	ld d,a			;522e
	cp 000h		;522f   ; DN: 0?
	jr z,L_5240		;5231
	ld a,(0c0e4h)		;5233   ; CM: 1, en los ajustes
	ld d,a			;5236
	ld a,(0c116h)		;5237   ; RP: 1, informe abierto
	ld e,a			;523a
	ld a,d			;523b
	or e			;523c   ; DE = 0?
	jp nz,L_5277		;523d
L_5240:
	ld d,01bh		;5240
	ld e,007h		;5242
	call 0c786h		;5244   ; Columna D y fila E, en letras de 8 x 8
	ld de,(0c0fdh)		;5247   ; AC: carga del tren A, la que se ensena
	sla e		;524b
	rl d		;524d
	sla e		;524f
	rl d		;5251
	sla e		;5253
	rl d		;5255
	ld bc,(0c0fdh)		;5257   ; AC: carga del tren A, la que se ensena
	ld l,e			;525b
	ld h,d			;525c
	add hl,bc			;525d
	add hl,bc			;525e
	ld e,l			;525f
	ld d,h			;5260
	call 0c789h		;5261   ; DE en tres cifras, con espacios delante
	ld bc,052b4h		;5264
	ld (0c87bh),bc		;5267   ; primer puntero
	call 0c783h		;526b   ; El texto de C87B, acabado en 0
	ld a,d			;526e
	or e			;526f   ; DE = 0?
	jr nz,L_5277		;5270
	ld d,020h		;5272
	call 0c78fh		;5274   ; La letra D
L_5277:
	ret			;5277
pinta_signo:		; El dibujo C87F en el panel
	ld bc,(0c87fh)		;5278   ; tercer puntero
	ld (0c003h),bc		;527c   ; A0: dibujo, o dato de paso
	ld a,d			;5280
	ld (0c008h),a		;5281   ; A1: columna
	ld a,e			;5284
	ld (0c00dh),a		;5285   ; A2: fila
	call guarda_punteros		;5288   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call pinta_fina_calada		;528b   ; Como pinta_fina, pero el color 0 no tapa
	call recupera_punteros		;528e   ; Los saca
	ret			;5291
resto_pinta_signo:		; Restos: lo mismo tapando lo de debajo; no lo llama nadie
	ld bc,(0c87fh)		;5292   ; tercer puntero
	ld (0c003h),bc		;5296   ; A0: dibujo, o dato de paso
	ld a,d			;529a
	ld (0c008h),a		;529b   ; A1: columna
	ld a,e			;529e
	ld (0c00dh),a		;529f   ; A2: fila
	call guarda_punteros		;52a2   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call pinta_fina		;52a5   ; Copia el dibujo A0 al punto
	call recupera_punteros		;52a8   ; Los saca
	ret			;52ab

; ----------------------------------------------------------------------
; DATOS texto_panel: Las palabras del panel de siempre
;   0x52ac..0x52cd  (33 bytes)
DATA_texto_panel:
	defb 0dah,0b0h,0d9h,000h,0b6h,0d3h,0c2h,000h,074h,000h,0c0h,0c3h,0d9h,000h,0bah,0dch	; 52ac  ........t.......
	defb 0bdh,000h,0dah,080h,0b0h,0c4h,000h,050h,02fh,053h,000h,01ah,0beh,0b0h,0cch,0deh	; 52bc  .......P/S......
	defb 000h	; 52cc

; ======================================================================
; CODIGO 0x52cd..0x55a6  (729 bytes)
; ======================================================================


mira_al_lado:		; MF = lo que hay en el mapa en la direccion MF desde el tren; 255 si cae fuera de la ventana
	ld a,(0c03fh)		;52cd   ; TX: columna de la cabeza
	ld e,a			;52d0
	ld (0c008h),a		;52d1   ; A1: columna
	ld a,(0c044h)		;52d4   ; TY: fila de la cabeza
	ld e,a			;52d7
	ld (0c00dh),a		;52d8   ; A2: fila
	ld a,(0c08ah)		;52db   ; la casilla de al lado
	ld e,a			;52de
	ld (0c02bh),a		;52df   ; A8: direccion
	call guarda_punteros		;52e2   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call 07ae6h		;52e5   ; Un paso en la direccion A8
	call recupera_punteros		;52e8   ; Los saca
	call guarda_punteros		;52eb   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call lee_mapa		;52ee   ; A0 = mapa
	call recupera_punteros		;52f1   ; Los saca
	ld de,(0c0bch)		;52f4   ; fila de la ventana
	ld bc,(0c00dh)		;52f8   ; A2: fila
	ld l,e			;52fc
	ld h,d			;52fd
	xor a			;52fe
	sbc hl,bc		;52ff   ; compara DE con BC
	jr c,L_5305		;5301
	jr nz,L_531C		;5303
L_5305:
	ld hl,(0c0c6h)		;5305   ; YM: alto de la ventana, menos 1
	add hl,de			;5308
	ld e,l			;5309
	ld d,h			;530a
	ld bc,(0c00dh)		;530b   ; A2: fila
	ld l,e			;530f
	ld h,d			;5310
	xor a			;5311
	sbc hl,bc		;5312   ; compara DE con BC
	jr c,L_531C		;5314
	ld de,(0c003h)		;5316   ; A0: dibujo, o dato de paso
	jr L_531F		;531a
L_531C:
	ld de,000ffh		;531c   ; 255: fuera de la ventana
L_531F:
	ld (0c08ah),de		;531f   ; MF: respuesta de la rutina
	ret			;5323
avanza_el_A:		; El tren A da un paso en la direccion M1; si llega a una estacion, carga o descarga
	ld a,(0c08fh)		;5324   ; M1: direccion en la que mover
	ld (0c03ah),a		;5327   ; TD: direccion del tren; 0 accidentado, 5 parado
	ld (0c02bh),a		;532a   ; A8: direccion
	ld a,(0c03fh)		;532d   ; TX: columna de la cabeza
	ld d,a			;5330
	ld (0c008h),a		;5331   ; A1: columna
	ld a,(0c044h)		;5334   ; TY: fila de la cabeza
	ld e,a			;5337
	ld (0c00dh),a		;5338   ; A2: fila
	push de			;533b
	call guarda_punteros		;533c   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call 07ae6h		;533f   ; Un paso en la direccion A8
	call recupera_punteros		;5342   ; Los saca
	ld a,(0c008h)		;5345   ; A1: columna
	ld (0c03fh),a		;5348   ; TX: columna de la cabeza
	ld a,(0c00dh)		;534b   ; A2: fila
	ld (0c044h),a		;534e   ; TY: fila de la cabeza
	pop de			;5351
	ld a,d			;5352
	ld (0c049h),a		;5353   ; T1: columna de la cola
	ld (0c053h),a		;5356   ; T3: columna que hay que borrar
	ld a,e			;5359
	ld (0c04eh),a		;535a   ; T2: fila de la cola
	ld (0c058h),a		;535d   ; T4: fila que hay que borrar
	call guarda_punteros		;5360   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call pinta_tren		;5363   ; Borra la casilla que deja el tren y pinta sus dos coches
	call recupera_punteros		;5366   ; Los saca
	ld a,(0c03fh)		;5369   ; TX: columna de la cabeza
	ld (0c008h),a		;536c   ; A1: columna
	ld a,(0c044h)		;536f   ; TY: fila de la cabeza
	ld (0c00dh),a		;5372   ; A2: fila
	ld d,001h		;5375
	ld a,d			;5377
	ld (0c09eh),a		;5378   ; ST: el tren que mira la estacion
	call guarda_punteros		;537b   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call lee_estacion		;537e   ; SI, SH y SS de la estacion que hay ahi
	call recupera_punteros		;5381   ; Los saca
	ld a,(0c099h)		;5384   ; SF: 0 si hay estacion
	ld d,a			;5387
	cp 000h		;5388   ; SF: 0?
	jr nz,L_53C9		;538a
	ld a,(0c076h)		;538c   ; hay estacion?
	ld d,a			;538f
	ld a,(0c10ch)		;5390   ; RM: 0 INS, 1 DEL
	ld e,a			;5393
	ld a,d			;5394
	cp 019h		;5395
	jr nc,L_53AA		;5397
	ld a,e			;5399
	cp 000h		;539a   ; con menos de 25 y en INS, coge un monton
	jr nz,L_53C9		;539c
	call guarda_punteros		;539e   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call carga_material		;53a1   ; Coge un monton de 25 railes de la estacion
	call recupera_punteros		;53a4   ; Los saca
	jp L_53B8		;53a7
L_53AA:
	ld a,e			;53aa   ; con 25 o mas y en DEL, lo deja
	cp 000h		;53ab
	jr z,L_53C9		;53ad
	call guarda_punteros		;53af   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call descarga_material		;53b2   ; Deja 25 railes en la estacion
	call recupera_punteros		;53b5   ; Los saca
L_53B8:
	ld de,(0c076h)		;53b8   ; TC: railes a bordo
	ld (0c0fdh),de		;53bc   ; AC: carga del tren A, la que se ensena
	call guarda_punteros		;53c0   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call pinta_carga		;53c3   ; La carga del tren A, en toneladas
	call recupera_punteros		;53c6   ; Los saca
L_53C9:
	ret			;53c9
apunta_punto:		; Da de alta el punto donde esta el tren, si no lo estaba
	ld de,00001h		;53ca
	ld (0c021h),de		;53cd   ; PT: tren (posicion en la ficha del punto)
	call guarda_punteros		;53d1   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call lee_punto		;53d4   ; PD = la posicion del punto para el tren PT
	call recupera_punteros		;53d7   ; Los saca
	ld de,(0c026h)		;53da   ; si no existe, todas las posiciones a 0
	ld l,e			;53de
	ld h,d			;53df
	ld bc,0ffffh		;53e0
	xor a			;53e3
	sbc hl,bc		;53e4   ; compara HL con BC
	jp nz,L_5407		;53e6
	ld a,(0c03fh)		;53e9   ; TX: columna de la cabeza
	ld (0c008h),a		;53ec   ; A1: columna
	ld a,(0c044h)		;53ef   ; TY: fila de la cabeza
	ld d,a			;53f2
	ld (0c00dh),a		;53f3   ; A2: fila
	xor a			;53f6
	ld (0c022h),a		;53f7   ; PT, byte alto
	xor a			;53fa
	ld (0c021h),a		;53fb   ; PT: tren (posicion en la ficha del punto)
	call guarda_punteros		;53fe   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call escribe_punto		;5401   ; Alta, cambio o baja de una ficha de punto
	call recupera_punteros		;5404   ; Los saca
L_5407:
	ret			;5407
borra_punto:		; Da de baja el punto donde esta el tren
	ld a,(0c03fh)		;5408   ; TX: columna de la cabeza
	ld (0c008h),a		;540b   ; A1: columna
	ld a,(0c044h)		;540e   ; TY: fila de la cabeza
	ld (0c00dh),a		;5411   ; PT = 255: baja
	ld de,000ffh		;5414
	ld (0c021h),de		;5417   ; PT: tren (posicion en la ficha del punto)
	call guarda_punteros		;541b   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call escribe_punto		;541e   ; Alta, cambio o baja de una ficha de punto
	call recupera_punteros		;5421   ; Los saca
	ret			;5424
marcha_de_noche:		; De noche el tren A sigue por la via en la direccion RJ
	ld a,(0c111h)		;5425   ; KB: la tecla
	ld d,a			;5428
	cp 031h		;5429   ; las teclas 1 a 9 cambian el rumbo
	jr c,L_543C		;542b
	cp 039h		;542d   ; KB: 57?
	jr c,L_5433		;542f
	jr nz,L_543C		;5431
L_5433:
	ld a,030h		;5433
	sub d			;5435
	neg		;5436   ; al reves: A cambiado de signo
	ld d,a			;5438
	ld (0c125h),a		;5439   ; RJ: rumbo del tren A de noche
L_543C:
	ld a,(0c125h)		;543c   ; RJ: rumbo del tren A de noche
	ld d,a			;543f
	cp 000h		;5440   ; RJ: 0?
	jp z,L_5520		;5442
	cp 009h		;5445   ; RJ: 9?
	jr c,L_544C		;5447
	jp nz,L_5520		;5449
L_544C:
	ld a,d			;544c
	cp 005h		;544d   ; 5, parado
	jp z,L_5526		;544f
	ld a,(0c03fh)		;5452   ; TX: columna de la cabeza
	ld d,a			;5455
	ld a,(0c044h)		;5456   ; TY: fila de la cabeza
	ld e,a			;5459
	ld a,d			;545a
	ld (0c008h),a		;545b   ; A1: columna
	ld a,e			;545e
	ld (0c00dh),a		;545f   ; A2: fila
	call guarda_punteros		;5462   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call lee_mapa		;5465   ; A0 = mapa
	call recupera_punteros		;5468   ; Los saca
	ld a,(0c003h)		;546b   ; A0: dibujo, o dato de paso
	ld d,a			;546e
	ld (04ff1h),a		;546f   ; menos de 8: no hay via
	ld a,d			;5472
	cp 008h		;5473
	jr c,L_54B5		;5475
	ld a,(0c125h)		;5477   ; RJ: rumbo del tren A de noche
	ld d,a			;547a
	ld (0c02bh),a		;547b   ; A8: direccion
	call guarda_punteros		;547e   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call 07ae0h		;5481   ; Por la via A0 viniendo en la direccion A8
	call recupera_punteros		;5484   ; Los saca
	ld a,(0c030h)		;5487   ; A9: la otra direccion
	ld d,a			;548a
	cp 000h		;548b   ; A9: 0?
	jr nz,L_549B		;548d
	ld a,(0c02bh)		;548f   ; A8: direccion
	ld d,a			;5492
	cp 000h		;5493   ; A8: 0?
	jr z,L_549B		;5495
	ld a,d			;5497   ; si no es un punto, sigue la curva; en un punto vale la direccion pedida
	ld (0c125h),a		;5498   ; RJ: rumbo del tren A de noche
L_549B:
	ld a,(0c125h)		;549b   ; RJ: rumbo del tren A de noche
	ld d,a			;549e
	ld (0c02bh),a		;549f   ; A8: direccion
	call guarda_punteros		;54a2   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call 07ae3h		;54a5   ; A0 = la via que resulta de salir de la via A0 en la direccion A8
	call recupera_punteros		;54a8   ; Los saca
	ld a,(0c003h)		;54ab   ; A0: dibujo, o dato de paso
	ld d,a			;54ae
	ld a,(04ff1h)		;54af   ; si haria falta una via distinta, por ahi no se sale
	cp d			;54b2
	jr nz,L_5512		;54b3
L_54B5:
	ld a,(0c125h)		;54b5   ; RJ: rumbo del tren A de noche
	ld d,a			;54b8
	ld (0c08ah),a		;54b9   ; MF: respuesta de la rutina
	call guarda_punteros		;54bc   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call mira_al_lado		;54bf   ; MF = lo que hay en el mapa en la direccion MF desde el tren
	call recupera_punteros		;54c2   ; Los saca
	ld a,(0c003h)		;54c5   ; A0: dibujo, o dato de paso
	ld d,a			;54c8
	cp 008h		;54c9   ; lo que hay delante tiene que ser via
	jr c,L_5512		;54cb
	cp 02fh		;54cd   ; A0: 47?
	jr c,L_54D3		;54cf
	jr nz,L_5512		;54d1
L_54D3:
	ld a,(0c125h)		;54d3   ; RJ: rumbo del tren A de noche
	ld d,a			;54d6
	ld (0c02bh),a		;54d7   ; A8: direccion
	call guarda_punteros		;54da   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call 07ae0h		;54dd   ; Por la via A0 viniendo en la direccion A8
	call recupera_punteros		;54e0   ; Los saca
	ld a,(0c02bh)		;54e3   ; A8: direccion
	ld d,a			;54e6
	cp 000h		;54e7   ; A8: 0?
	jr z,L_5512		;54e9
	ld a,(0c125h)		;54eb   ; RJ: rumbo del tren A de noche
	ld d,a			;54ee
	ld (0c08fh),a		;54ef   ; M1: direccion en la que mover
	call guarda_punteros		;54f2   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call avanza_el_A		;54f5   ; El tren A da un paso en la direccion M1
	call recupera_punteros		;54f8   ; Los saca
	call guarda_punteros		;54fb   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call lee_mapa		;54fe   ; A0 = mapa
	call recupera_punteros		;5501   ; Los saca
	ld a,(0c003h)		;5504   ; A0: dibujo, o dato de paso
	ld d,a			;5507
	cp 010h		;5508   ; si ha llegado a un punto (0x10 a 0x1F), se para
	jr c,L_5526		;550a
	cp 020h		;550c   ; A0: 32?
	jr c,L_5520		;550e
	jr L_5526		;5510
L_5512:
	ld a,(0c111h)		;5512   ; KB: la tecla
	ld d,a			;5515
	cp 000h		;5516   ; KB: 0?
	jr z,L_5520		;5518
	ld d,00ch		;551a
	ld a,d			;551c   ; mensaje 12
	ld (0c107h),a		;551d   ; MS: mensaje pedido
L_5520:
	ld d,005h		;5520   ; se queda parado
	ld a,d			;5522
	ld (0c125h),a		;5523   ; RJ: rumbo del tren A de noche
L_5526:
	ret			;5526
turno_de_noche:		; Con el informe abierto o de noche: mueve el tren A una vez de cada cuatro
	xor a			;5527
	ld (0c161h),a		;5528   ; MV: se ha movido algun tren
	ld a,(0c102h)		;552b   ; DN: 1, de noche
	ld d,a			;552e
	cp 000h		;552f   ; de dia no
	jr z,L_559E		;5531
	ld a,(0c035h)		;5533   ; TN: el tren de turno
	ld d,a			;5536
	ld a,003h		;5537
	and d			;5539
	ld d,a			;553a   ; una vez de cada cuatro
	cp 000h		;553b
	jr nz,L_559E		;553d
	ld a,(0c035h)		;553f   ; TN: el tren de turno
	ld d,a			;5542
	ld (0c143h),a		;5543   ; R1: el tren que estaba de turno
	call guarda_punteros		;5546   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call guarda_tren		;5549   ; Las 16 variables del tren, a su ficha
	call recupera_punteros		;554c   ; Los saca
	xor a			;554f
	ld (0c035h),a		;5550   ; TN: el tren de turno
	call guarda_punteros		;5553   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call carga_tren		;5556   ; Las 16 variables del tren, desde su ficha
	call recupera_punteros		;5559   ; Los saca
	ld a,(0c03ah)		;555c   ; TD: direccion del tren; 0 accidentado, 5 parado
	ld d,a			;555f
	cp 000h		;5560   ; TD: 0?
	jr z,L_558E		;5562
	ld a,(0c111h)		;5564   ; KB: la tecla
	ld d,a			;5567
	ld bc,00000h		;5568
	ld c,d			;556b
	push bc			;556c
	xor a			;556d
	ld (0c111h),a		;556e   ; KB: la tecla
	call guarda_punteros		;5571   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call marcha_de_noche		;5574   ; De noche el tren A sigue por la via en la direccion RJ
	call recupera_punteros		;5577   ; Los saca
	pop bc			;557a
	ld a,c			;557b
	ld d,a			;557c
	ld (0c111h),a		;557d   ; KB: la tecla
	call guarda_punteros		;5580   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call guarda_tren		;5583   ; Las 16 variables del tren, a su ficha
	call recupera_punteros		;5586   ; Los saca
	ld de,00001h		;5589
	jr L_55A1		;558c
L_558E:
	ld a,(0c143h)		;558e   ; R1: el tren que estaba de turno
	ld d,a			;5591
	ld (0c035h),a		;5592   ; TN: el tren de turno
	call guarda_punteros		;5595   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call carga_tren		;5598   ; Las 16 variables del tren, desde su ficha
	call recupera_punteros		;559b   ; Los saca
L_559E:
	ld de,00000h		;559e
L_55A1:
	ld (0c08ah),de		;55a1   ; MF: respuesta de la rutina
	ret			;55a5

; ----------------------------------------------------------------------
; DATOS tren_elegido: El tren elegido en la lista y el de antes
;   0x55a6..0x55a8  (2 bytes)
DATA_tren_elegido:
	defb 000h,000h	; 55a6

; ======================================================================
; CODIGO 0x55a8..0x5a05  (1117 bytes)
; ======================================================================


panel_ajustes:		; El panel de los puntos y las estaciones
	push af			;55a8
	ld a,032h		;55a9
	ld (0c17fh),a		;55ab   ; B0: ondas del pitido
	ld a,004h		;55ae
	ld (0c184h),a		;55b0   ; B1: media onda alta
	ld (0c189h),a		;55b3   ; B2: media onda baja
	call pitido		;55b6   ; B0 ondas en el altavoz del teclado
	pop af			;55b9
	call guarda_punteros		;55ba   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call borra_panel		;55bd   ; Borra el panel de la derecha si hace falta
	call recupera_punteros		;55c0   ; Los saca
	call marco		;55c3   ; El marco verde del panel
	ld e,001h		;55c6
	ld bc,000e1h		;55c8
	ld (0c87bh),bc		;55cb   ; primer puntero
L_55CF:
	ld d,e			;55cf
	sla d		;55d0   ; D x 4
	sla d		;55d2
	ld a,004h		;55d4
	add a,d			;55d6
	ld d,a			;55d7
	ld (0c00dh),a		;55d8   ; A2: fila
	ld d,033h		;55db
	ld a,d			;55dd
	ld (0c008h),a		;55de   ; A1: columna
	ld d,002h		;55e1
	ld a,d			;55e3
	ld (0c003h),a		;55e4   ; A0: dibujo, o dato de paso
	call guarda_punteros		;55e7   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call sin_color		;55ea   ; Un `ret`
	call recupera_punteros		;55ed   ; Los saca
	ld hl,0c008h		;55f0   ; A1: columna
	inc (hl)			;55f3
	ld bc,(0c87bh)		;55f4   ; primer puntero
	ld (0c003h),bc		;55f8   ; A0: dibujo, o dato de paso
	call guarda_punteros		;55fc   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call pinta_fina_calada		;55ff   ; Como pinta_fina, pero el color 0 no tapa
	call recupera_punteros		;5602   ; Los saca
	ld hl,(0c87bh)		;5605   ; primer puntero
	ld bc,00001h		;5608
	add hl,bc			;560b
	ld (0c87bh),hl		;560c   ; primer puntero
	inc e			;560f
	ld a,(0c0cbh)		;5610   ; TE: el ultimo tren, 7
	cp e			;5613
	jr c,L_5619		;5614
	jp L_55CF		;5616
L_5619:
	ld a,000h		;5619
	ld (0c0f8h),a		;561b   ; WF: 1, hay que borrar el panel
	call guarda_punteros		;561e   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call pinta_flecha		;5621   ; La flecha de la fila elegida
	call recupera_punteros		;5624   ; Los saca
	call guarda_punteros		;5627   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call turno_de_ajustes		;562a   ; Una tecla del modo de ajustes
	call recupera_punteros		;562d   ; Los saca
	ld a,(0c0f8h)		;5630   ; WF: 1, hay que borrar el panel
	ld d,a			;5633
	cp 000h		;5634   ; WF: 0?
	jp nz,L_5658		;5636
lista_segun_cursor:		; La lista que toque: puntos o estaciones
	ld a,(0c012h)		;5639   ; PF: el cursor de los ajustes, 0 en un punto, 1 en una estacion
	ld d,a			;563c
	cp 000h		;563d   ; PF: 0?
	jr nz,L_564A		;563f
	call guarda_punteros		;5641   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call lista_de_puntos		;5644   ; Como tiene cada tren ese punto
	call recupera_punteros		;5647   ; Los saca
L_564A:
	ld a,d			;564a
	cp 001h		;564b
	jr nz,L_5658		;564d
	call guarda_punteros		;564f   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call lista_de_estaciones		;5652   ; A que hora sale cada tren de esa estacion, y las casas que tiene cerca
	call recupera_punteros		;5655   ; Los saca
L_5658:
	ret			;5658
quita_cursor_ajustes:		; Quita el cursor de los ajustes
	call turno_de_ajustes		;5659   ; Una tecla del modo de ajustes
	ld a,(0c012h)		;565c   ; PF: el cursor de los ajustes, 0 en un punto, 1 en una estacion
	ld d,a			;565f
	cp 002h		;5660   ; PF: 2?
	jr nc,L_566D		;5662
	call guarda_punteros		;5664   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call repinta_debajo		;5667   ; Lo que tapaba el cursor
	call recupera_punteros		;566a   ; Los saca
L_566D:
	ret			;566d
turno_de_ajustes:		; Una tecla del modo de ajustes
	ld de,(0c0bch)		;566e   ; BP: primera fila que se ve
	ld bc,(0c01ch)		;5672   ; PY: fila del cursor de los ajustes
	ld l,e			;5676
	ld h,d			;5677
	xor a			;5678
	sbc hl,bc		;5679   ; compara DE con BC
	jr c,L_567F		;567b
	jr nz,L_5693		;567d
L_567F:
	ld bc,(0c0c6h)		;567f   ; si el cursor no se ve, a la primera fila de la ventana
	ld l,e			;5683
	ld h,d			;5684
	add hl,bc			;5685   ; DE = DE + BC
	ld e,l			;5686
	ld d,h			;5687
	ld bc,(0c01ch)		;5688   ; PY: fila del cursor de los ajustes
	ld l,e			;568c
	ld h,d			;568d
	xor a			;568e
	sbc hl,bc		;568f   ; compara DE con BC
	jr nc,L_5697		;5691
L_5693:
	ld (0c01ch),de		;5693   ; PY: fila del cursor de los ajustes
L_5697:
	xor a			;5697
	ld (0c012h),a		;5698   ; PF: el cursor de los ajustes, 0 en un punto, 1 en una estacion
	call guarda_punteros		;569b   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call busca_cursor		;569e   ; El punto o estacion donde esta el cursor, el siguiente o el anterior
	call recupera_punteros		;56a1   ; Los saca
	ld a,(0c012h)		;56a4   ; PF: el cursor de los ajustes, 0 en un punto, 1 en una estacion
	ld d,a			;56a7   ; busca el anterior
	cp 002h		;56a8   ; PF: 2?
	jr c,L_56DC		;56aa
	ld d,01dh		;56ac
	call guarda_punteros		;56ae   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call salta_a		;56b1   ; Lleva el cursor al punto o estacion siguiente
	call recupera_punteros		;56b4   ; Los saca
	ld a,(0c012h)		;56b7   ; PF: el cursor de los ajustes, 0 en un punto, 1 en una estacion
	ld d,a			;56ba
	cp 002h		;56bb   ; y el siguiente
	jr c,L_56DC		;56bd
	ld d,01ch		;56bf
	call guarda_punteros		;56c1   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call salta_a		;56c4   ; Lleva el cursor al punto o estacion siguiente
	call recupera_punteros		;56c7   ; Los saca
	ld a,(0c012h)		;56ca   ; PF: el cursor de los ajustes, 0 en un punto, 1 en una estacion
	ld d,a			;56cd
	cp 002h		;56ce   ; PF: 2?
	jr c,L_56DC		;56d0
	ld de,00001h		;56d2   ; no hay ninguno
	ld (0c0f8h),de		;56d5   ; WF: 1, hay que borrar el panel
	jp L_5749		;56d9
L_56DC:
	call guarda_punteros		;56dc   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call pinta_cursor_ajustes		;56df   ; El cuadro del cursor
	call recupera_punteros		;56e2   ; Los saca
	ld a,(0c111h)		;56e5   ; KB: la tecla
	ld d,a			;56e8   ; RETURN
	cp 000h		;56e9   ; KB: 0?
	jp z,L_5749		;56eb
	ld a,d			;56ee
	cp 00dh		;56ef
	jr z,L_570A		;56f1
	cp 01ch		;56f3   ; 0x1C y 0x1D: el siguiente y el anterior
	jr c,L_5749		;56f5
	cp 01eh		;56f7
	jr c,L_572B		;56f9   ; 0x2A, la N, y las cifras 0 a 5
	cp 02ah		;56fb
	jr c,L_5749		;56fd
	call guarda_punteros		;56ff   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call elige_tren		;5702   ; Las teclas 0 a 6
	call recupera_punteros		;5705   ; Los saca
	jr L_5749		;5708
L_570A:
	ld a,(0c012h)		;570a   ; PF: el cursor de los ajustes, 0 en un punto, 1 en una estacion
	ld d,a			;570d
	cp 001h		;570e   ; PF: 1?
	jr nz,L_571B		;5710
	call guarda_punteros		;5712   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call cambia_un_horario		;5715   ; RETURN sobre una estacion
	call recupera_punteros		;5718   ; Los saca
L_571B:
	ld a,d			;571b
	cp 000h		;571c
	jr nz,L_5729		;571e
	call guarda_punteros		;5720   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call cambia_un_punto		;5723   ; RETURN sobre un punto
	call recupera_punteros		;5726   ; Los saca
L_5729:
	jr L_5749		;5729
L_572B:
	call guarda_punteros		;572b   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call repinta_debajo		;572e   ; Lo que tapaba el cursor
	call recupera_punteros		;5731   ; Los saca
	call salta_a		;5734   ; Lleva el cursor al punto o estacion siguiente
	call guarda_punteros		;5737   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call lista_segun_cursor		;573a   ; La lista que toque
	call recupera_punteros		;573d   ; Los saca
	call guarda_punteros		;5740   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call pinta_cursor_ajustes		;5743   ; El cuadro del cursor
	call recupera_punteros		;5746   ; Los saca
L_5749:
	ret			;5749
salta_a:		; Lleva el cursor al punto o estacion siguiente (0x1C) o anterior (0x1D), si se ve
	ld a,(0c012h)		;574a   ; PF: el cursor de los ajustes, 0 en un punto, 1 en una estacion
	ld e,a			;574d   ; guarda donde estaba, por si no hay otro a la vista
	ld bc,00000h		;574e
	ld c,e			;5751
	push bc			;5752
	ld a,(0c017h)		;5753   ; PX: columna del cursor de los ajustes
	ld e,a			;5756
	ld bc,00000h		;5757
	ld c,e			;575a
	push bc			;575b
	ld a,(0c01ch)		;575c   ; PY: fila del cursor de los ajustes
	ld e,a			;575f
	ld bc,00000h		;5760
	ld c,e			;5763
	push bc			;5764
	ld a,d			;5765
	ld (0c012h),a		;5766   ; PF: el cursor de los ajustes, 0 en un punto, 1 en una estacion
	call guarda_punteros		;5769   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call busca_cursor		;576c   ; El punto o estacion donde esta el cursor, el siguiente o el anterior
	call recupera_punteros		;576f   ; Los saca
	ld a,(0c012h)		;5772   ; PF: el cursor de los ajustes, 0 en un punto, 1 en una estacion
	ld d,a			;5775
	cp 002h		;5776   ; PF: 2?
	jr nc,L_57C5		;5778
	ld de,(0c0bch)		;577a   ; BP: primera fila que se ve
	ld bc,(0c01ch)		;577e   ; PY: fila del cursor de los ajustes
	ld l,e			;5782
	ld h,d			;5783
	xor a			;5784
	sbc hl,bc		;5785   ; compara DE con BC
	jr c,L_578B		;5787
	jr nz,L_57C5		;5789
L_578B:
	ld bc,(0c0c6h)		;578b   ; YM: alto de la ventana, menos 1
	ld l,e			;578f
	ld h,d			;5790
	add hl,bc			;5791   ; DE = DE + BC
	ld e,l			;5792
	ld d,h			;5793
	ld bc,(0c01ch)		;5794   ; PY: fila del cursor de los ajustes
	ld l,e			;5798
	ld h,d			;5799
	xor a			;579a
	sbc hl,bc		;579b   ; compara DE con BC
	jr c,L_57C5		;579d
	pop bc			;579f
	pop bc			;57a0
	pop bc			;57a1
	ld a,c			;57a2
	ld d,a			;57a3
	ld a,(0c012h)		;57a4   ; PF: el cursor de los ajustes, 0 en un punto, 1 en una estacion
	cp d			;57a7
	jr z,L_57C4		;57a8
	call guarda_punteros		;57aa   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call borra_lista		;57ad   ; Borra solo la lista de trenes del panel
	call recupera_punteros		;57b0   ; Los saca
	ld d,01ah		;57b3
	ld e,012h		;57b5
	call 0c786h		;57b7   ; Columna D y fila E, en letras de 8 x 8
	ld bc,05b37h		;57ba
	ld (0c87bh),bc		;57bd   ; primer puntero
	call 0c783h		;57c1   ; El texto de C87B, acabado en 0
L_57C4:
	ret			;57c4
L_57C5:
	pop bc			;57c5
	ld a,c			;57c6
	ld e,a			;57c7
	ld (0c01ch),a		;57c8   ; PY: fila del cursor de los ajustes
	pop bc			;57cb
	ld a,c			;57cc
	ld e,a			;57cd
	ld (0c017h),a		;57ce   ; PX: columna del cursor de los ajustes
	pop bc			;57d1
	ld a,c			;57d2
	ld e,a			;57d3
	ld (0c012h),a		;57d4   ; PF: el cursor de los ajustes, 0 en un punto, 1 en una estacion
	ret			;57d7
cambia_un_punto:		; RETURN sobre un punto: recto o desviado para el tren elegido
	ld a,(0c017h)		;57d8   ; PX: columna del cursor de los ajustes
	ld d,a			;57db
	ld (0c008h),a		;57dc   ; A1: columna
	ld a,(0c01ch)		;57df   ; PY: fila del cursor de los ajustes
	ld d,a			;57e2
	ld (0c00dh),a		;57e3   ; A2: fila
	ld d,001h		;57e6   ; la primera ficha no cuenta: es la del tren
	ld a,d			;57e8
	ld (0c021h),a		;57e9   ; PT: tren (posicion en la ficha del punto)
	call guarda_punteros		;57ec   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call lee_punto		;57ef   ; PD = la posicion del punto para el tren PT
	call recupera_punteros		;57f2   ; Los saca
	ld a,(055a6h)		;57f5   ; tren elegido, menos 1
	ld d,a			;57f8
	inc d			;57f9
	ld a,d			;57fa
	ld (0c021h),a		;57fb   ; PT: tren (posicion en la ficha del punto)
	call guarda_punteros		;57fe   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call escribe_punto		;5801   ; Alta, cambio o baja de una ficha de punto
	call recupera_punteros		;5804   ; Los saca
	call guarda_punteros		;5807   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call gasto_ajuste		;580a   ; 1
	call recupera_punteros		;580d   ; Los saca
	ld a,(055a6h)		;5810   ; tren elegido, menos 1
	ld d,a			;5813
	inc d			;5814
	ld a,d			;5815
	ld (0c021h),a		;5816   ; PT: tren (posicion en la ficha del punto)
	call guarda_punteros		;5819   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call lee_punto		;581c   ; PD = la posicion del punto para el tren PT
	call recupera_punteros		;581f   ; Los saca
	ld de,(0c026h)		;5822   ; PD: como esta el punto
	ld bc,000d6h		;5826
	ld l,e			;5829
	ld h,d			;582a
	add hl,bc			;582b   ; DE = DE + BC
	ld e,l			;582c   ; 0xD6, la flecha recta; 0xD7, la desviada
	ld d,h			;582d
	ld (0c003h),de		;582e   ; A0: dibujo, o dato de paso
	ld d,038h		;5832
	ld a,d			;5834
	ld (0c008h),a		;5835   ; A1: columna
	ld a,(055a6h)		;5838   ; tren elegido, menos 1
	ld d,a			;583b
	inc d			;583c
	sla d		;583d   ; D x 4
	sla d		;583f
	ld a,004h		;5841
	add a,d			;5843
	ld d,a			;5844
	ld (0c00dh),a		;5845   ; A2: fila
	call guarda_punteros		;5848   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call pinta_fina		;584b   ; Copia el dibujo A0 al punto
	call recupera_punteros		;584e   ; Los saca
	ret			;5851
cambia_un_horario:		; RETURN sobre una estacion: la salida siguiente para el tren elegido
	ld d,001h		;5852
	ld a,d			;5854
	ld (0c099h),a		;5855   ; SF: 0 si hay estacion
	ld a,(0c017h)		;5858   ; PX: columna del cursor de los ajustes
	ld d,a			;585b
	ld (0c008h),a		;585c   ; A1: columna
	ld a,(0c01ch)		;585f   ; PY: fila del cursor de los ajustes
	ld d,a			;5862
	ld (0c00dh),a		;5863   ; A2: fila
	ld a,(055a6h)		;5866   ; tren elegido, menos 1
	ld d,a			;5869
	inc d			;586a
	ld a,d			;586b
	ld (0c09eh),a		;586c   ; ST: el tren que mira la estacion
	call guarda_punteros		;586f   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call escribe_estacion		;5872   ; Alta
	call recupera_punteros		;5875   ; Los saca
	call guarda_punteros		;5878   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call lee_estacion		;587b   ; SI, SH y SS de la estacion que hay ahi
	call recupera_punteros		;587e   ; Los saca
	call guarda_punteros		;5881   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call gasto_ajuste		;5884   ; 1
	call recupera_punteros		;5887   ; Los saca
	ld a,(055a6h)		;588a   ; tren elegido, menos 1
	ld d,a			;588d
	inc d			;588e
	sla d		;588f
	ld a,002h		;5891
	add a,d			;5893
	ld d,a			;5894
	ld (0c00dh),a		;5895   ; A2: fila
	call guarda_punteros		;5898   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call pinta_salida		;589b   ; La salida
	call recupera_punteros		;589e   ; Los saca
	ret			;58a1
pinta_cursor_ajustes:		; El cuadro del cursor
	ld de,000ech		;58a2
	ld (0c003h),de		;58a5   ; A0: dibujo, o dato de paso
	ld a,(0c017h)		;58a9   ; PX: columna del cursor de los ajustes
	ld d,a			;58ac
	ld (0c008h),a		;58ad   ; A1: columna
	ld a,(0c01ch)		;58b0   ; PY: fila del cursor de los ajustes
	ld e,a			;58b3
	ld a,(0c0bch)		;58b4   ; BP: primera fila que se ve
	sub e			;58b7
	neg		;58b8   ; al reves: A cambiado de signo
	ld e,a			;58ba
	ld (0c00dh),a		;58bb   ; A2: fila
	call guarda_punteros		;58be   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call pinta_celda_calada		;58c1   ; Como pinta_celda, pero el color 0 no tapa
	call recupera_punteros		;58c4   ; Los saca
	ret			;58c7
repinta_debajo:		; Lo que tapaba el cursor
	ld a,(0c017h)		;58c8   ; PX: columna del cursor de los ajustes
	ld d,a			;58cb
	ld (0c008h),a		;58cc   ; A1: columna
	ld a,(0c01ch)		;58cf   ; PY: fila del cursor de los ajustes
	ld e,a			;58d2
	ld (0c00dh),a		;58d3   ; A2: fila
	call guarda_punteros		;58d6   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call lee_mapa		;58d9   ; A0 = mapa
	call recupera_punteros		;58dc   ; Los saca
	ld a,(0c0bch)		;58df   ; BP: primera fila que se ve
	sub e			;58e2
	neg		;58e3   ; al reves: A cambiado de signo
	ld e,a			;58e5
	ld (0c00dh),a		;58e6   ; A2: fila
	call guarda_punteros		;58e9   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call pinta_celda		;58ec   ; Copia el dibujo A0 a la casilla
	call recupera_punteros		;58ef   ; Los saca
	ld a,(0c0bch)		;58f2   ; BP: primera fila que se ve
	add a,e			;58f5
	ld e,a			;58f6
	ld (0c00dh),a		;58f7   ; A2: fila
	call guarda_punteros		;58fa   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call trenes_en		;58fd   ; MF = cuantos trenes tocan la casilla
	call recupera_punteros		;5900   ; Los saca
	ret			;5903
elige_tren:		; Las teclas 0 a 6: la fila de la lista
	ld a,(0c111h)		;5904   ; KB: la tecla
	ld e,a			;5907
	cp 02ah		;5908   ; KB: 42?
	jr nz,L_5911		;590a
	ld e,036h		;590c
	jp L_591A		;590e
L_5911:
	ld a,e			;5911   ; la N hace de tren 6
	cp 030h		;5912
	jr c,L_5978		;5914
	cp 036h		;5916
	jr nc,L_5978		;5918
L_591A:
	ld a,(055a6h)		;591a   ; tren elegido, menos 1
	ld d,a			;591d
	ld (055a7h),a		;591e   ; deja la fila de antes sin flecha
	ld a,030h		;5921
	sub e			;5923
	neg		;5924   ; al reves: A cambiado de signo
	ld e,a			;5926
	ld (055a6h),a		;5927   ; tren elegido, menos 1
	ld de,000d5h		;592a
	ld (0c003h),de		;592d   ; A0: dibujo, o dato de paso
	ld de,00036h		;5931
	ld (0c008h),de		;5934   ; A1: columna
	ld a,(055a7h)		;5938   ; el de antes
	ld e,a			;593b
	sla e		;593c   ; E x 4
	sla e		;593e
	ld a,008h		;5940
	add a,e			;5942
	ld e,a			;5943
	ld (0c00dh),de		;5944   ; A2: fila
	call guarda_punteros		;5948   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call pinta_fina		;594b   ; Copia el dibujo A0 al punto
	call recupera_punteros		;594e   ; Los saca
pinta_flecha:		; La flecha de la fila elegida
	ld de,000d1h		;5951
	ld (0c003h),de		;5954   ; A0: dibujo, o dato de paso
	ld de,00036h		;5958
	ld (0c008h),de		;595b   ; A1: columna
	ld a,(055a6h)		;595f   ; tren elegido, menos 1
	ld e,a			;5962
	sla e		;5963   ; E x 4
	sla e		;5965
	ld a,008h		;5967
	add a,e			;5969
	ld e,a			;596a
	ld (0c00dh),de		;596b   ; A2: fila
	call guarda_punteros		;596f   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call pinta_fina		;5972   ; Copia el dibujo A0 al punto
	call recupera_punteros		;5975   ; Los saca
L_5978:
	ret			;5978
lista_de_puntos:		; Como tiene cada tren ese punto
	ld d,01ah		;5979
	ld e,002h		;597b
	call 0c786h		;597d   ; Columna D y fila E, en letras de 8 x 8
	ld bc,05a05h		;5980
	ld (0c87bh),bc		;5983   ; primer puntero
	call 0c783h		;5987   ; El texto de C87B, acabado en 0
	ld e,001h		;598a
	ld bc,000d6h		;598c
	ld (0c87bh),bc		;598f   ; primer puntero
L_5993:
	ld a,(0c017h)		;5993   ; PX: columna del cursor de los ajustes
	ld d,a			;5996
	ld (0c008h),a		;5997   ; A1: columna
	ld a,(0c01ch)		;599a   ; PY: fila del cursor de los ajustes
	ld d,a			;599d
	ld (0c00dh),a		;599e   ; A2: fila
	ld a,e			;59a1
	ld (0c021h),a		;59a2   ; PT: tren (posicion en la ficha del punto)
	call guarda_punteros		;59a5   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call lee_punto		;59a8   ; PD = la posicion del punto para el tren PT
	call recupera_punteros		;59ab   ; Los saca
	ld a,(0c026h)		;59ae   ; PD: como esta el punto
	ld d,a			;59b1
	ld hl,(0c87bh)		;59b2   ; primer puntero
	ld bc,00000h		;59b5
	ld c,d			;59b8
	add hl,bc			;59b9
	ld (0c87fh),hl		;59ba   ; tercer puntero
	ld d,e			;59bd
	sla d		;59be   ; D x 4
	sla d		;59c0
	ld a,004h		;59c2
	add a,d			;59c4
	ld d,a			;59c5
	ld (0c00dh),a		;59c6   ; A2: fila
	ld d,036h		;59c9
	ld a,d			;59cb
	ld (0c008h),a		;59cc   ; A1: columna
	ld d,003h		;59cf
	ld a,d			;59d1
	ld (0c003h),a		;59d2   ; A0: dibujo, o dato de paso
	call guarda_punteros		;59d5   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call sin_color		;59d8   ; Un `ret`
	call recupera_punteros		;59db   ; Los saca
	ld d,038h		;59de
	ld a,d			;59e0
	ld (0c008h),a		;59e1   ; A1: columna
	ld bc,(0c87fh)		;59e4   ; tercer puntero
	ld (0c003h),bc		;59e8   ; A0: dibujo, o dato de paso
	call guarda_punteros		;59ec   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call pinta_fina_calada		;59ef   ; Como pinta_fina, pero el color 0 no tapa
	call recupera_punteros		;59f2   ; Los saca
	inc e			;59f5
	ld a,(0c0cbh)		;59f6   ; TE: el ultimo tren, 7
	cp e			;59f9
	jr c,L_59FE		;59fa
	jr L_5993		;59fc
L_59FE:
	ld d,001h		;59fe
	ld a,d			;5a00
	ld (0c0f8h),a		;5a01   ; WF: 1, hay que borrar el panel
	ret			;5a04

; ----------------------------------------------------------------------
; DATOS texto_puntos: La palabra de la lista de puntos
;   0x5a05..0x5a0b  (6 bytes)
DATA_texto_puntos:
	defb 0ceh,0dfh,0b2h,0ddh,0c4h,000h	; 5a05

; ======================================================================
; CODIGO 0x5a0b..0x5b2e  (291 bytes)
; ======================================================================


lista_de_estaciones:		; A que hora sale cada tren de esa estacion, y las casas que tiene cerca
	ld a,(0c017h)		;5a0b   ; PX: columna del cursor de los ajustes
	ld d,a			;5a0e
	ld (0c008h),a		;5a0f   ; A1: columna
	ld a,(0c01ch)		;5a12   ; PY: fila del cursor de los ajustes
	ld d,a			;5a15
	ld (0c00dh),a		;5a16   ; A2: fila
	ld d,001h		;5a19
	ld a,d			;5a1b
	ld (0c09eh),a		;5a1c   ; ST: el tren que mira la estacion
	call guarda_punteros		;5a1f   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call lee_estacion		;5a22   ; SI, SH y SS de la estacion que hay ahi
	call recupera_punteros		;5a25   ; Los saca
	ld d,01ah		;5a28
	ld e,002h		;5a2a
	call 0c786h		;5a2c   ; Columna D y fila E, en letras de 8 x 8
	ld bc,05b2eh		;5a2f
	ld (0c87bh),bc		;5a32   ; primer puntero
	call 0c783h		;5a36   ; El texto de C87B, acabado en 0
	ld e,001h		;5a39
L_5A3B:
	ld a,(0c017h)		;5a3b   ; PX: columna del cursor de los ajustes
	ld d,a			;5a3e
	ld (0c008h),a		;5a3f   ; A1: columna
	ld a,(0c01ch)		;5a42   ; PY: fila del cursor de los ajustes
	ld d,a			;5a45
	ld (0c00dh),a		;5a46   ; A2: fila
	ld a,e			;5a49
	ld (0c09eh),a		;5a4a   ; ST: el tren que mira la estacion
	call guarda_punteros		;5a4d   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call lee_estacion		;5a50   ; SI, SH y SS de la estacion que hay ahi
	call recupera_punteros		;5a53   ; Los saca
	ld d,e			;5a56
	sla d		;5a57
	ld a,002h		;5a59
	add a,d			;5a5b
	ld d,a			;5a5c
	ld (0c00dh),a		;5a5d   ; A2: fila
	ld d,040h		;5a60
	ld a,d			;5a62
	ld (0c008h),a		;5a63   ; A1: columna
	ld d,007h		;5a66
	ld a,d			;5a68
	ld (0c003h),a		;5a69   ; A0: dibujo, o dato de paso
	call guarda_punteros		;5a6c   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call sin_color		;5a6f   ; Un `ret`
	call recupera_punteros		;5a72   ; Los saca
	call pinta_salida		;5a75   ; La salida
	call nada_3		;5a78   ; Un `ret`
	inc e			;5a7b
	ld a,(0c0cbh)		;5a7c   ; TE: el ultimo tren, 7
	cp e			;5a7f
	jr c,L_5A84		;5a80
	jr L_5A3B		;5a82
L_5A84:
	ld d,01ah		;5a84
	ld e,012h		;5a86
	call 0c786h		;5a88   ; Columna D y fila E, en letras de 8 x 8
	ld bc,05b34h		;5a8b
	ld (0c87bh),bc		;5a8e   ; primer puntero
	call 0c783h		;5a92   ; El texto de C87B, acabado en 0
	ld de,(0c0adh)		;5a95   ; SH: casas alrededor
	call 0c789h		;5a99   ; DE en tres cifras, con espacios delante
	ld d,001h		;5a9c
	ld a,d			;5a9e
	ld (0c0f8h),a		;5a9f   ; WF: 1, hay que borrar el panel
	ret			;5aa2
pinta_salida:		; La salida: HH, 06, 12, 18 o 21
	ld a,(0c0a3h)		;5aa3   ; SS: salida, 0 HH, 1 las 6, 2 las 12, 3 las 18, 4 las 21
	cp 000h		;5aa6   ; 0: HH
	jr z,L_5ABF		;5aa8
	dec a			;5aaa
	cp 000h		;5aab
	jr z,L_5AD5		;5aad
	dec a			;5aaf
	cp 000h		;5ab0
	jr z,L_5AEB		;5ab2
	dec a			;5ab4
	cp 000h		;5ab5
	jr z,L_5B01		;5ab7
	dec a			;5ab9
	cp 000h		;5aba
	jr z,L_5B17		;5abc
	ret			;5abe
L_5ABF:
	push de			;5abf
	ld d,01ch		;5ac0
	ld a,(0c00dh)		;5ac2   ; A2: fila
	ld e,a			;5ac5
	call 0c786h		;5ac6   ; Columna D y fila E, en letras de 8 x 8
	ld bc,05b40h		;5ac9
	ld (0c87bh),bc		;5acc   ; primer puntero
	call 0c783h		;5ad0   ; El texto de C87B, acabado en 0
	pop de			;5ad3
	ret			;5ad4
L_5AD5:
	push de			;5ad5
	ld d,01ch		;5ad6
	ld a,(0c00dh)		;5ad8   ; A2: fila
	ld e,a			;5adb
	call 0c786h		;5adc   ; Columna D y fila E, en letras de 8 x 8
	ld bc,05b44h		;5adf   ; 1: las 6
	ld (0c87bh),bc		;5ae2   ; primer puntero
	call 0c783h		;5ae6   ; El texto de C87B, acabado en 0
	pop de			;5ae9
	ret			;5aea
L_5AEB:
	push de			;5aeb
	ld d,01ch		;5aec
	ld a,(0c00dh)		;5aee   ; A2: fila
	ld e,a			;5af1
	call 0c786h		;5af2   ; Columna D y fila E, en letras de 8 x 8
	ld bc,05b48h		;5af5   ; 2: las 12
	ld (0c87bh),bc		;5af8   ; primer puntero
	call 0c783h		;5afc   ; El texto de C87B, acabado en 0
	pop de			;5aff
	ret			;5b00
L_5B01:
	push de			;5b01
	ld d,01ch		;5b02
	ld a,(0c00dh)		;5b04   ; A2: fila
	ld e,a			;5b07
	call 0c786h		;5b08   ; Columna D y fila E, en letras de 8 x 8
	ld bc,05b4ch		;5b0b   ; 3: las 18
	ld (0c87bh),bc		;5b0e   ; primer puntero
	call 0c783h		;5b12   ; El texto de C87B, acabado en 0
	pop de			;5b15
	ret			;5b16
L_5B17:
	push de			;5b17
	ld d,01ch		;5b18
	ld a,(0c00dh)		;5b1a   ; A2: fila
	ld e,a			;5b1d
	call 0c786h		;5b1e   ; Columna D y fila E, en letras de 8 x 8
	ld bc,05b50h		;5b21   ; 4: las 21
	ld (0c87bh),bc		;5b24   ; primer puntero
	call 0c783h		;5b28   ; El texto de C87B, acabado en 0
	pop de			;5b2b
	ret			;5b2c
nada_3:		; Un `ret`
	ret			;5b2d

; ----------------------------------------------------------------------
; DATOS texto_estaciones: Las palabras de la lista de estaciones y las cinco
;   salidas
;   0x5b2e..0x5b54  (38 bytes)
DATA_texto_estaciones:
	defb 0b4h,0b7h,020h,020h,020h,000h,0cfh,0c1h,000h,020h,020h,020h,020h,020h,000h,020h	; 5b2e  ..   ....     .
	defb 020h,000h,048h,048h,00ah,000h,030h,036h,00ah,000h,031h,032h,00ah,000h,031h,038h	; 5b3e   .HH..06..12..18
	defb 00ah,000h,032h,031h,00ah,000h	; 5b4e

; ======================================================================
; CODIGO 0x5b54..0x5e3d  (745 bytes)
; ======================================================================


cierra_informe:		; Quita el informe y repinta el mapa
	call guarda_punteros		;5b54   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call borra_pantalla		;5b57   ; borra todo
	call recupera_punteros		;5b5a   ; Los saca
	xor a			;5b5d
	ld (0c116h),a		;5b5e   ; RP: 1, informe abierto
	ld a,(0c0bch)		;5b61   ; BP: primera fila que se ve
	ld (0c00dh),a		;5b64   ; A2: fila
	call guarda_punteros		;5b67   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call pinta_mapa		;5b6a   ; Pinta las 25 filas de la ventana y los trenes que se vean
	call recupera_punteros		;5b6d   ; Los saca
	ld d,001h		;5b70
	ld a,d			;5b72
	ld (0c0f8h),a		;5b73   ; WF: 1, hay que borrar el panel
	ret			;5b76
abre_informe:		; Pone en el informe los trenes y sus cargas
	call guarda_punteros		;5b77   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call informe_trenes		;5b7a   ; Los dibujos de los seis trenes del informe
	call recupera_punteros		;5b7d   ; Los saca
	call guarda_punteros		;5b80   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call informe_cargas		;5b83   ; La carga de los seis trenes
	call recupera_punteros		;5b86   ; Los saca
	ld de,00001h		;5b89
	ld (0c0f8h),de		;5b8c   ; WF: 1, hay que borrar el panel
	ld (0c116h),de		;5b90   ; RP: 1, informe abierto
	ret			;5b94
refresca_informe:		; Repinta el tren que toca
	call guarda_punteros		;5b95   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call guarda_tren		;5b98   ; Las 16 variables del tren, a su ficha
	call recupera_punteros		;5b9b   ; Los saca
	call guarda_punteros		;5b9e   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call informe_trenes		;5ba1   ; Los dibujos de los seis trenes del informe
	call recupera_punteros		;5ba4   ; Los saca
	ld de,(0c035h)		;5ba7   ; TN: el tren de turno
	call guarda_punteros		;5bab   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call informe_carga		;5bae   ; La carga del tren E
	call recupera_punteros		;5bb1   ; Los saca
	ld (0c035h),de		;5bb4   ; TN: el tren de turno
	call guarda_punteros		;5bb8   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call carga_tren		;5bbb   ; Las 16 variables del tren, desde su ficha
	call recupera_punteros		;5bbe   ; Los saca
	ret			;5bc1
informe_trenes:		; Los dibujos de los seis trenes del informe
	call guarda_punteros		;5bc2   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call guarda_tren		;5bc5   ; Las 16 variables del tren, a su ficha
	call recupera_punteros		;5bc8   ; Los saca
	ld bc,(0c035h)		;5bcb   ; TN: el tren de turno
	ld (0c87fh),bc		;5bcf   ; tercer puntero
	ld e,001h		;5bd3
L_5BD5:
	ld a,e			;5bd5
	ld (0c035h),a		;5bd6   ; TN: el tren de turno
	call guarda_punteros		;5bd9   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call carga_tren		;5bdc   ; Las 16 variables del tren, desde su ficha
	call recupera_punteros		;5bdf   ; Los saca
	ld a,(0c03ah)		;5be2   ; TD: direccion del tren; 0 accidentado, 5 parado
	cp 000h		;5be5   ; TD: 0?
	jr z,L_5C09		;5be7
	ld bc,(0c035h)		;5be9   ; TN: el tren de turno
	ld (0c87bh),bc		;5bed   ; primer puntero
	ld hl,(0c87bh)		;5bf1   ; primer puntero
	ld bc,000e0h		;5bf4
	add hl,bc			;5bf7
	ld (0c87bh),hl		;5bf8   ; primer puntero
	ld d,004h		;5bfb
	call informe_coche_1		;5bfd   ; El coche de delante
	ld bc,000dch		;5c00
	ld (0c87bh),bc		;5c03   ; primer puntero
	jr L_5C15		;5c07
L_5C09:
	ld bc,000cdh		;5c09
	ld (0c87bh),bc		;5c0c   ; primer puntero
	ld d,004h		;5c10
	call informe_coche_1		;5c12   ; El coche de delante
L_5C15:
	ld d,004h		;5c15
	call informe_coche_2		;5c17   ; El coche de atras
	inc e			;5c1a
	ld a,e			;5c1b
	cp 005h		;5c1c
	jp c,L_5BD5		;5c1e
L_5C21:
	ld a,e			;5c21
	ld (0c035h),a		;5c22   ; TN: el tren de turno
	call guarda_punteros		;5c25   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call carga_tren		;5c28   ; Las 16 variables del tren, desde su ficha
	call recupera_punteros		;5c2b   ; Los saca
	ld a,(0c03ah)		;5c2e   ; TD: direccion del tren; 0 accidentado, 5 parado
	cp 000h		;5c31   ; TD: 0?
	jr z,L_5C63		;5c33
	ld bc,(0c035h)		;5c35   ; TN: el tren de turno
	ld (0c87bh),bc		;5c39   ; primer puntero
	ld hl,(0c87bh)		;5c3d   ; primer puntero
	ld bc,000e0h		;5c40
	add hl,bc			;5c43
	ld (0c87bh),hl		;5c44   ; primer puntero
	ld d,006h		;5c47
	call informe_coche_1		;5c49   ; El coche de delante
	ld bc,000ddh		;5c4c
	ld (0c87bh),bc		;5c4f   ; primer puntero
	ld a,(0c076h)		;5c53   ; TC: railes a bordo
	cp 000h		;5c56   ; TC: 0?
	jr z,L_5C6F		;5c58
	ld hl,(0c87bh)		;5c5a   ; primer puntero
	inc hl			;5c5d
	ld (0c87bh),hl		;5c5e   ; primer puntero
	jr L_5C6F		;5c61
L_5C63:
	ld bc,000cdh		;5c63
	ld (0c87bh),bc		;5c66   ; primer puntero
	ld d,006h		;5c6a
	call informe_coche_1		;5c6c   ; El coche de delante
L_5C6F:
	ld d,006h		;5c6f
	call informe_coche_2		;5c71   ; El coche de atras
	inc e			;5c74
	ld a,e			;5c75
	cp 007h		;5c76
	jp c,L_5C21		;5c78
	ld bc,(0c87fh)		;5c7b   ; tercer puntero
	ld (0c035h),bc		;5c7f   ; TN: el tren de turno
	call guarda_punteros		;5c83   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call carga_tren		;5c86   ; Las 16 variables del tren, desde su ficha
	call recupera_punteros		;5c89   ; Los saca
	ret			;5c8c
informe_coche_1:		; El coche de delante
	ld bc,(0c87fh)		;5c8d   ; tercer puntero
	push bc			;5c91
	ld bc,(0c87dh)		;5c92   ; segundo puntero
	push bc			;5c96
	ld bc,(0c87bh)		;5c97   ; primer puntero
	push bc			;5c9b
	push de			;5c9c
	ld a,d			;5c9d
	ld (04423h),a		;5c9e   ; dato guardado
	ld bc,(0c87bh)		;5ca1   ; primer puntero
	ld (0c003h),bc		;5ca5   ; A0: dibujo, o dato de paso
	ld e,025h		;5ca9
	ld a,e			;5cab
	ld (0c008h),a		;5cac   ; A1: columna
	jr L_5CD3		;5caf
informe_coche_2:		; El coche de atras
	ld bc,(0c87fh)		;5cb1   ; tercer puntero
	push bc			;5cb5
	ld bc,(0c87dh)		;5cb6   ; segundo puntero
	push bc			;5cba
	ld bc,(0c87bh)		;5cbb   ; primer puntero
	push bc			;5cbf
	push de			;5cc0
	ld a,d			;5cc1
	ld (04423h),a		;5cc2   ; dato guardado
	ld bc,(0c87bh)		;5cc5   ; primer puntero
	ld (0c003h),bc		;5cc9   ; A0: dibujo, o dato de paso
	ld e,027h		;5ccd
	ld a,e			;5ccf
	ld (0c008h),a		;5cd0   ; A1: columna
L_5CD3:
	ld a,(0c035h)		;5cd3   ; TN: el tren de turno
	ld e,a			;5cd6
	sla e		;5cd7
	ld a,(04423h)		;5cd9   ; dato guardado
	add a,e			;5cdc
	ld e,a			;5cdd
	ld (0c00dh),a		;5cde   ; A2: fila
	call guarda_punteros		;5ce1   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call pinta_fina		;5ce4   ; Copia el dibujo A0 al punto
	call recupera_punteros		;5ce7   ; Los saca
	pop de			;5cea
	pop bc			;5ceb
	ld (0c87bh),bc		;5cec   ; primer puntero
	pop bc			;5cf0
	ld (0c87dh),bc		;5cf1   ; segundo puntero
	pop bc			;5cf5
	ld (0c87fh),bc		;5cf6   ; tercer puntero
	ret			;5cfa
informe_cargas:		; La carga de los seis trenes
	call guarda_punteros		;5cfb   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call guarda_tren		;5cfe   ; Las 16 variables del tren, a su ficha
	call recupera_punteros		;5d01   ; Los saca
	ld bc,(0c035h)		;5d04   ; TN: el tren de turno
	ld (0c87fh),bc		;5d08   ; tercer puntero
	ld e,001h		;5d0c
L_5D0E:
	call guarda_punteros		;5d0e   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call informe_carga		;5d11   ; La carga del tren E
	call recupera_punteros		;5d14   ; Los saca
	inc e			;5d17
	ld a,e			;5d18
	cp 007h		;5d19
	jr c,L_5D0E		;5d1b
	ld bc,(0c87fh)		;5d1d   ; tercer puntero
	ld (0c035h),bc		;5d21   ; TN: el tren de turno
	call guarda_punteros		;5d25   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call carga_tren		;5d28   ; Las 16 variables del tren, desde su ficha
	call recupera_punteros		;5d2b   ; Los saca
L_5D2E:
	ret			;5d2e
informe_carga:		; La carga del tren E: pasajeros, o toneladas
	ld a,e			;5d2f
	cp 000h		;5d30
	jr z,L_5D2E		;5d32
	ld a,e			;5d34
	cp 007h		;5d35
	jr nc,L_5D2E		;5d37
	ld a,e			;5d39
	cp 005h		;5d3a
	jr nc,L_5D46		;5d3c
	ld a,e			;5d3e
	ld (0c035h),a		;5d3f   ; TN: el tren de turno
	ld d,005h		;5d42
	jr L_5D4C		;5d44
L_5D46:
	ld a,e			;5d46
	ld (0c035h),a		;5d47   ; TN: el tren de turno
	ld d,007h		;5d4a
L_5D4C:
	call guarda_punteros		;5d4c   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call carga_tren		;5d4f   ; Las 16 variables del tren, desde su ficha
	call recupera_punteros		;5d52   ; Los saca
	ld bc,00000h		;5d55
	ld c,d			;5d58
	push bc			;5d59
	ld a,d			;5d5a
	ld (04424h),a		;5d5b   ; dato guardado
	ld d,016h		;5d5e
	ld a,(04424h)		;5d60   ; dato guardado
	ld e,a			;5d63
	srl e		;5d64
	ld a,(0c035h)		;5d66   ; TN: el tren de turno
	add a,e			;5d69
	ld e,a			;5d6a   ; 2: el tren no esta comprado
	call 0c786h		;5d6b   ; Columna D y fila E, en letras de 8 x 8
	ld a,(0c062h)		;5d6e   ; TM: marcha atras; 2, sin comprar
	ld d,a			;5d71
	cp 002h		;5d72   ; TM: 2?
	jr nz,L_5D83		;5d74
	ld bc,05e3dh		;5d76
	ld (0c87bh),bc		;5d79   ; primer puntero
	call 0c783h		;5d7d   ; El texto de C87B, acabado en 0
	jp L_5DFF		;5d80
L_5D83:
	ld a,(04424h)		;5d83   ; dato guardado
	ld e,a			;5d86
	cp 005h		;5d87
	jr z,L_5D98		;5d89
	ld e,000h		;5d8b
	ld a,(0c076h)		;5d8d   ; TC: railes a bordo
	cp 000h		;5d90   ; las mercancias, 25 o nada
	jr z,L_5D9C		;5d92
	ld e,019h		;5d94
	jr L_5D9C		;5d96
L_5D98:
	ld a,(0c071h)		;5d98   ; TP: pasajeros
	ld e,a			;5d9b
L_5D9C:
	ld d,00ah		;5d9c
	call multiplica		;5d9e   ; por diez
	call guarda_punteros		;5da1   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call 0c789h		;5da4   ; DE en tres cifras, con espacios delante
	call recupera_punteros		;5da7   ; Los saca
	ld l,e			;5daa
	ld h,d			;5dab
	ld bc,0000ah		;5dac   ; 10
	xor a			;5daf
	sbc hl,bc		;5db0   ; compara HL con BC
	jr c,L_5DDC		;5db2
	ld l,e			;5db4
	ld h,d			;5db5
	ld bc,00064h		;5db6   ; 100
	xor a			;5db9
	sbc hl,bc		;5dba   ; compara HL con BC
	jr c,L_5DD3		;5dbc
	ld l,e			;5dbe
	ld h,d			;5dbf
	ld bc,003e7h		;5dc0   ; 999
	xor a			;5dc3
	sbc hl,bc		;5dc4   ; compara HL con BC
	jr c,L_5DCA		;5dc6
	jr nz,L_5DE6		;5dc8
L_5DCA:
	ld bc,05e47h		;5dca
	ld (0c87bh),bc		;5dcd   ; primer puntero
	jr L_5DE3		;5dd1
L_5DD3:
	ld bc,05e47h		;5dd3
	ld (0c87bh),bc		;5dd6   ; primer puntero
	jr L_5DE3		;5dda
L_5DDC:
	ld bc,05e47h		;5ddc
	ld (0c87bh),bc		;5ddf   ; primer puntero
L_5DE3:
	call 0c783h		;5de3   ; El texto de C87B, acabado en 0
L_5DE6:
	ld bc,05e43h		;5de6
	ld (0c87bh),bc		;5de9   ; primer puntero
	ld a,(04424h)		;5ded   ; dato guardado
	ld d,a			;5df0
	cp 005h		;5df1
	jr z,L_5DFC		;5df3
	ld bc,05e45h		;5df5
	ld (0c87bh),bc		;5df8   ; primer puntero
L_5DFC:
	call 0c783h		;5dfc   ; El texto de C87B, acabado en 0
L_5DFF:
	pop bc			;5dff
	ld a,c			;5e00
	ld d,a			;5e01
	ret			;5e02
informe_dinero:		; Los gastos y los ingresos de hoy
	ld d,009h		;5e03
	ld e,010h		;5e05
	ld bc,(0c166h)		;5e07   ; Q0: gastos del dia
	ld (0c87fh),bc		;5e0b   ; tercer puntero
	call informe_cantidad		;5e0f   ; Una cantidad con un 0 detras
	ld d,009h		;5e12
	ld e,014h		;5e14
	ld bc,(0c0eeh)		;5e16   ; QP: ingresos de hoy
	ld (0c87fh),bc		;5e1a   ; tercer puntero
	call informe_cantidad		;5e1e   ; Una cantidad con un 0 detras
	ret			;5e21
informe_cantidad:		; Una cantidad con un 0 detras: el juego cuenta de diez en diez
	call 0c786h		;5e22   ; Columna D y fila E, en letras de 8 x 8
	ld de,(0c87fh)		;5e25   ; tercer puntero
	call guarda_punteros		;5e29   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call 0c8b5h		;5e2c   ; DE en cinco cifras, con espacios delante
	call recupera_punteros		;5e2f   ; Los saca
	ld bc,05e50h		;5e32
	ld (0c87bh),bc		;5e35   ; primer puntero
	call 0c783h		;5e39   ; El texto de C87B, acabado en 0
	ret			;5e3c

; ----------------------------------------------------------------------
; DATOS texto_informe: Los signos y los espacios del informe
;   0x5e3d..0x5e52  (21 bytes)
DATA_texto_informe:
	defb 02dh,02dh,02dh,02dh,02dh,000h,001h,000h,074h,000h,020h,000h,020h,020h,000h,020h	; 5e3d  -----...t. .  .
	defb 020h,020h,000h,030h,000h	; 5e4d

; ======================================================================
; CODIGO 0x5e52..0x6112  (704 bytes)
; ======================================================================


camufla:		; Si la casilla es una de las diez camufladas, DE = lo que se ensena y C881 = 1
	ld de,(0c003h)		;5e52   ; A0: dibujo, o dato de paso
	ld l,e			;5e56
	ld h,d			;5e57
	ld bc,000ech		;5e58   ; 236
	xor a			;5e5b   ; el cursor nunca se camufla
	sbc hl,bc		;5e5c   ; compara HL con BC
	jp z,L_5EE2		;5e5e
	ld a,(0c008h)		;5e61   ; A1: columna
	ld d,a			;5e64
	ld a,(0c00dh)		;5e65   ; A2: fila
	ld e,a			;5e68
	ld a,(0c0bch)		;5e69   ; BP: primera fila que se ve
	add a,e			;5e6c
	ld e,a			;5e6d
	cp 082h		;5e6e
	jr z,L_5E7E		;5e70
	cp 07fh		;5e72   ; fila 130, 127, 75 o 76
	jr z,L_5E7E		;5e74
	cp 04bh		;5e76
	jr z,L_5E7E		;5e78
	cp 04ch		;5e7a
	jr nz,L_5EE2		;5e7c
L_5E7E:
	ld l,e			;5e7e
	ld h,d			;5e7f
	ld bc,01782h		;5e80   ; (23, 130)
	xor a			;5e83
	sbc hl,bc		;5e84   ; compara HL con BC
	jr z,L_5EE7		;5e86
	ld l,e			;5e88
	ld h,d			;5e89
	ld bc,00f7fh		;5e8a   ; (15, 127)
	xor a			;5e8d
	sbc hl,bc		;5e8e   ; compara HL con BC
	jr z,L_5EEC		;5e90
	ld l,e			;5e92
	ld h,d			;5e93
	ld bc,0124bh		;5e94   ; (18, 75)
	xor a			;5e97
	sbc hl,bc		;5e98   ; compara HL con BC
	jr z,L_5EF1		;5e9a
	ld l,e			;5e9c
	ld h,d			;5e9d
	ld bc,0134bh		;5e9e   ; (19, 75)
	xor a			;5ea1
	sbc hl,bc		;5ea2   ; compara HL con BC
	jr z,L_5EF3		;5ea4
	ld l,e			;5ea6
	ld h,d			;5ea7
	ld bc,0144bh		;5ea8   ; (20, 75)
	xor a			;5eab
	sbc hl,bc		;5eac   ; compara HL con BC
	jr z,L_5EF5		;5eae
	ld l,e			;5eb0
	ld h,d			;5eb1
	ld bc,0154bh		;5eb2   ; (21, 75)
	xor a			;5eb5
	sbc hl,bc		;5eb6   ; compara HL con BC
	jr z,L_5EFA		;5eb8
	ld l,e			;5eba
	ld h,d			;5ebb
	ld bc,0124ch		;5ebc   ; (18, 76)
	xor a			;5ebf
	sbc hl,bc		;5ec0   ; compara HL con BC
	jr z,L_5EFF		;5ec2
	ld l,e			;5ec4
	ld h,d			;5ec5
	ld bc,0134ch		;5ec6   ; (19, 76)
	xor a			;5ec9
	sbc hl,bc		;5eca   ; compara HL con BC
	jr z,L_5F04		;5ecc
	ld l,e			;5ece
	ld h,d			;5ecf
	ld bc,0144ch		;5ed0   ; (20, 76)
	xor a			;5ed3
	sbc hl,bc		;5ed4   ; compara HL con BC
	jr z,L_5F06		;5ed6
	ld l,e			;5ed8
	ld h,d			;5ed9
	ld bc,0154ch		;5eda   ; (21, 76)
	xor a			;5edd
	sbc hl,bc		;5ede   ; compara HL con BC
	jr z,L_5F0B		;5ee0
L_5EE2:
	xor a			;5ee2
	ld (0c881h),a		;5ee3   ; la respuesta
	ret			;5ee6
L_5EE7:
	ld de,000dbh		;5ee7
	jr L_5F0E		;5eea
L_5EEC:
	ld de,000dah		;5eec
	jr L_5F0E		;5eef
L_5EF1:
	jr L_5F06		;5ef1
L_5EF3:
	jr L_5F0B		;5ef3
L_5EF5:
	ld de,00049h		;5ef5
	jr L_5F0E		;5ef8
L_5EFA:
	ld de,000d8h		;5efa
	jr L_5F0E		;5efd
L_5EFF:
	ld de,000d9h		;5eff
	jr L_5F0E		;5f02
L_5F04:
	jr L_5F0B		;5f04
L_5F06:
	ld de,00043h		;5f06
	jr L_5F0E		;5f09
L_5F0B:
	ld de,00044h		;5f0b
L_5F0E:
	ld a,001h		;5f0e
	ld (0c881h),a		;5f10   ; la respuesta
	ret			;5f13
coge_el_A:		; Guarda el tren de turno y carga el tren A
	xor a			;5f14
	ld (0c161h),a		;5f15   ; MV: se ha movido algun tren
	ld de,(0c035h)		;5f18   ; TN: el tren de turno
	ld (0c143h),de		;5f1c   ; R1: el tren que estaba de turno
	call guarda_punteros		;5f20   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call guarda_tren		;5f23   ; Las 16 variables del tren, a su ficha
	call recupera_punteros		;5f26   ; Los saca
	xor a			;5f29
	ld (0c035h),a		;5f2a   ; TN: el tren de turno
	call guarda_punteros		;5f2d   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call carga_tren		;5f30   ; Las 16 variables del tren, desde su ficha
	call recupera_punteros		;5f33   ; Los saca
	ret			;5f36
tecla_ins_del:		; INS y DEL eligen; el espacio cambia de uno a otro. MF = 1 si la tecla es de construir
	xor a			;5f37
	ld (0c08ah),a		;5f38   ; MF: respuesta de la rutina
	ld a,(0c111h)		;5f3b   ; KB: la tecla
	ld d,a			;5f3e
	cp 07fh		;5f3f   ; DEL
	jr z,L_5F52		;5f41
	cp 012h		;5f43   ; INS
	jr z,L_5F56		;5f45
	cp 020h		;5f47   ; espacio
	jr nz,L_5F65		;5f49
	ld a,(0c10ch)		;5f4b   ; RM: 0 INS, 1 DEL
	cp 000h		;5f4e   ; RM: 0?
	jr nz,L_5F56		;5f50
L_5F52:
	ld e,001h		;5f52
	jr L_5F58		;5f54
L_5F56:
	ld e,000h		;5f56
L_5F58:
	ld a,e			;5f58
	ld (0c10ch),a		;5f59   ; RM: 0 INS, 1 DEL
	call guarda_punteros		;5f5c   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call panel_ins_del		;5f5f   ; Las palabras INS y DEL, con la que manda en negativo
	call recupera_punteros		;5f62   ; Los saca
L_5F65:
	ld a,d			;5f65
	cp 02bh		;5f66
	jr z,L_5F6E		;5f68   ; construir una estacion
	cp 02dh		;5f6a
	jr nz,L_5F72		;5f6c   ; quitarla
L_5F6E:
	ld hl,0c08ah		;5f6e   ; MF: respuesta de la rutina
	inc (hl)			;5f71
L_5F72:
	ret			;5f72
direccion_pedida:		; RD = la cifra de la tecla; MF = lo que hay alli
	ld a,(0c111h)		;5f73   ; KB: la tecla
	ld d,a			;5f76
	ld a,030h		;5f77   ; de cifra a direccion
	sub d			;5f79
	neg		;5f7a   ; al reves: A cambiado de signo
	ld d,a			;5f7c
	ld (0c15ch),a		;5f7d   ; RD: direccion pedida
	ld a,d			;5f80
	ld (0c08ah),a		;5f81   ; MF: respuesta de la rutina
	call guarda_punteros		;5f84   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call mira_al_lado		;5f87   ; MF = lo que hay en el mapa en la direccion MF desde el tren
	call recupera_punteros		;5f8a   ; Los saca
	ret			;5f8d
levanta_via:		; Quita la via donde esta el tren y la carga
	ld hl,0c076h		;5f8e   ; TC: railes a bordo
	inc (hl)			;5f91   ; un rail mas a bordo
	ld a,(0c076h)		;5f92   ; TC: railes a bordo
	ld d,a			;5f95
	ld (0c0fdh),a		;5f96   ; AC: carga del tren A, la que se ensena
	xor a			;5f99   ; queda vacio
	ld (0c003h),a		;5f9a   ; A0: dibujo, o dato de paso
	ld a,(0c03fh)		;5f9d   ; TX: columna de la cabeza
	ld d,a			;5fa0
	ld (0c008h),a		;5fa1   ; A1: columna
	ld a,(0c044h)		;5fa4   ; TY: fila de la cabeza
	ld d,a			;5fa7
	ld (0c00dh),a		;5fa8   ; A2: fila
	call guarda_punteros		;5fab   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call escribe_mapa		;5fae   ; Mapa
	call recupera_punteros		;5fb1   ; Los saca
	call guarda_punteros		;5fb4   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call borra_punto		;5fb7   ; Da de baja el punto donde esta el tren
	call recupera_punteros		;5fba   ; Los saca
	call guarda_punteros		;5fbd   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call gasto_levantar		;5fc0   ; 2
	call recupera_punteros		;5fc3   ; Los saca
	ld de,(0c0f3h)		;5fc6   ; RN: railes puestos
	ld bc,00001h		;5fca   ; un rail menos en el mapa
	ld l,e			;5fcd
	ld h,d			;5fce
	xor a			;5fcf
	sbc hl,bc		;5fd0   ; DE = DE - BC
	ld e,l			;5fd2
	ld d,h			;5fd3
	ld (0c0f3h),de		;5fd4   ; RN: railes puestos
	call guarda_punteros		;5fd8   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call pinta_carga		;5fdb   ; La carga del tren A, en toneladas
	call recupera_punteros		;5fde   ; Los saca
	ret			;5fe1
alta_o_baja_punto:		; Segun el dibujo que va a quedar, da de alta o de baja el punto
	ld a,(0c003h)		;5fe2   ; A0: dibujo, o dato de paso
	ld d,a			;5fe5
	cp 010h		;5fe6   ; de 0x10 a 0x1F, los puntos
	jr c,L_5FF9		;5fe8
	cp 020h		;5fea   ; A0: 32?
	jr nc,L_5FF9		;5fec
	call guarda_punteros		;5fee   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call apunta_punto		;5ff1   ; Da de alta el punto donde esta el tren, si no lo estaba
	call recupera_punteros		;5ff4   ; Los saca
	jr L_6002		;5ff7
L_5FF9:
	call guarda_punteros		;5ff9   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call borra_punto		;5ffc   ; Da de baja el punto donde esta el tren
	call recupera_punteros		;5fff   ; Los saca
L_6002:
	ret			;6002
tiende_via:		; Pone la via A0 donde esta el tren y la descuenta de la carga
	ld a,(0c03fh)		;6003   ; TX: columna de la cabeza
	ld d,a			;6006
	ld (0c008h),a		;6007   ; A1: columna
	ld a,(0c044h)		;600a   ; TY: fila de la cabeza
	ld d,a			;600d
	ld (0c00dh),a		;600e   ; A2: fila
	call guarda_punteros		;6011   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call escribe_mapa		;6014   ; la via
	call recupera_punteros		;6017   ; Los saca
	ld hl,0c076h		;601a   ; TC: railes a bordo
	dec (hl)			;601d   ; un rail menos a bordo
	ld a,(0c076h)		;601e   ; TC: railes a bordo
	ld d,a			;6021
	ld (0c0fdh),a		;6022   ; AC: carga del tren A, la que se ensena
	call guarda_punteros		;6025   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call gasto_tender		;6028   ; 1
	call recupera_punteros		;602b   ; Los saca
	ld de,(0c0f3h)		;602e   ; RN: railes puestos
	ld bc,00001h		;6032   ; un rail mas en el mapa
	ld l,e			;6035
	ld h,d			;6036
	add hl,bc			;6037   ; DE = DE + BC
	ld e,l			;6038
	ld d,h			;6039
	ld (0c0f3h),de		;603a   ; RN: railes puestos
	call guarda_punteros		;603e   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call pinta_carga		;6041   ; La carga del tren A, en toneladas
	call recupera_punteros		;6044   ; Los saca
	ret			;6047
empalma:		; Une la via a la que ya habia en la casilla de llegada
	call guarda_punteros		;6048   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call lee_mapa		;604b   ; A0 = mapa
	call recupera_punteros		;604e   ; Los saca
	ld a,(0c003h)		;6051   ; A0: dibujo, o dato de paso
	ld d,a			;6054
	cp 028h		;6055   ; de 0x28 a 0x2F, un final de via
	jr c,L_6090		;6057
	cp 030h		;6059   ; A0: 48?
	jr nc,L_6090		;605b
	ld d,00ah		;605d
	ld a,(0c03ah)		;605f   ; la direccion contraria a la que lleva
	sub d			;6062
	neg		;6063   ; al reves: A cambiado de signo
	ld d,a			;6065
	ld (0c02bh),a		;6066   ; A8: direccion
	call guarda_punteros		;6069   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call 07ae3h		;606c   ; la via que las une
	call recupera_punteros		;606f   ; Los saca
	ld a,(0c003h)		;6072   ; A0: dibujo, o dato de paso
	ld d,a			;6075
	cp 008h		;6076   ; vale solo si es una via sencilla
	jr c,L_6090		;6078
	cp 028h		;607a   ; A0: 40?
	jr nc,L_6090		;607c
	ld a,d			;607e
	cp 010h		;607f
	jr c,L_6087		;6081
	cp 020h		;6083
	jr c,L_6090		;6085
L_6087:
	call guarda_punteros		;6087   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call escribe_mapa		;608a   ; Mapa
	call recupera_punteros		;608d   ; Los saca
L_6090:
	ret			;6090
pinta_mensaje:		; Escribe el mensaje MS y lo quita al cabo de cinco vueltas
	ld a,(0c11bh)		;6091   ; WN: suceso: 1 meta, 2 pausa, 3 grabar, 4 plazo, 99 parar
	cp 000h		;6094   ; WN: 0?
	jr nz,L_6111		;6096
	ld a,(0c107h)		;6098   ; no hay mensaje nuevo
	ld (06112h),a		;609b   ; el mensaje
	cp 000h		;609e
	jr nz,L_60BF		;60a0
	ld a,(0c139h)		;60a2   ; MT: lo que le queda al mensaje
	cp 000h		;60a5   ; MT: 0?
	jr z,L_6111		;60a7   ; solo cuenta con el tren 0
	ld a,(0c035h)		;60a9   ; TN: el tren de turno
	cp 000h		;60ac   ; TN: 0?
	jr nz,L_6111		;60ae
	ld a,(0c139h)		;60b0   ; se acaba: el mensaje 0 son espacios
	dec a			;60b3
	ld (0c139h),a		;60b4   ; MT: lo que le queda al mensaje
	cp 000h		;60b7
	jr nz,L_6111		;60b9
	ld e,000h		;60bb
	jr L_60D0		;60bd
L_60BF:
	ld a,(0c107h)		;60bf   ; MS: mensaje pedido
	ld e,a			;60c2
	cp 011h		;60c3   ; MS: 17?
	jr nc,L_6111		;60c5   ; no hay mas que 17
	ld a,005h		;60c7   ; dura cinco vueltas
	ld (0c139h),a		;60c9   ; MT: lo que le queda al mensaje
	xor a			;60cc
	ld (0c107h),a		;60cd   ; MS: mensaje pedido
L_60D0:
	ld d,00ch		;60d0   ; 12 bytes por mensaje
	call multiplica		;60d2   ; DE = D x E, sumando
	ld hl,06113h		;60d5
	add hl,de			;60d8
	ld (0c87bh),hl		;60d9   ; primer puntero
	push hl			;60dc
	ld d,01ah		;60dd
	ld e,014h		;60df
	call 0c786h		;60e1   ; Columna D y fila E, en letras de 8 x 8
	call 0c783h		;60e4   ; El texto de C87B, acabado en 0
	ld de,00006h		;60e7
	pop hl			;60ea
	add hl,de			;60eb
	ld (0c87bh),hl		;60ec   ; primer puntero
	ld d,01ah		;60ef
	ld e,015h		;60f1
	call 0c786h		;60f3   ; Columna D y fila E, en letras de 8 x 8
	call 0c783h		;60f6   ; El texto de C87B, acabado en 0
	ld a,(06112h)		;60f9   ; el mensaje
	or a			;60fc   ; con un mensaje de verdad, pita
	jr z,L_6111		;60fd
	push af			;60ff
	ld a,0ffh		;6100
	ld (0c17fh),a		;6102   ; B0: ondas del pitido
	ld a,004h		;6105
	ld (0c184h),a		;6107   ; B1: media onda alta
	ld (0c189h),a		;610a   ; B2: media onda baja
	call pitido		;610d   ; B0 ondas en el altavoz del teclado
	pop af			;6110
L_6111:
	ret			;6111

; ----------------------------------------------------------------------
; DATOS mensaje_de_ahora: El mensaje que se acaba de pedir
;   0x6112..0x6113  (1 bytes)
DATA_mensaje_de_ahora:
	defb 000h	; 6112

; ----------------------------------------------------------------------
; DATOS mensajes: Los 17 mensajes, en dos filas de cinco letras cada uno
;   0x6113..0x61df  (204 bytes)
DATA_mensajes:
	defb 020h,020h,020h,020h,020h,000h	; 6113
	defb 020h,020h,020h,020h,020h,000h	; 6119
	defb 0bch,0bbh,0deh,0b2h,020h,000h	; 611f
	defb 020h,0b6h,0deh,0c5h,0b2h,000h	; 6125
	defb 0d3h,0b3h,020h,020h,020h,000h	; 612b
	defb 0c2h,0d2h,0cfh,0beh,0ddh,000h	; 6131
	defb 0b1h,0c4h,020h,031h,00ah,000h	; 6137
	defb 020h,0c3h,0deh,0bdh,020h,000h	; 613d
	defb 0b4h,0b7h,020h,020h,020h,000h	; 6143
	defb 0c3h,0deh,0bdh,020h,0d6h,000h	; 6149
	defb 0c3h,0deh,0b7h,020h,020h,000h	; 614f
	defb 020h,0cfh,0beh,0ddh,020h,000h	; 6155
	defb 0d5h,0d9h,0bbh,0dah,020h,000h	; 615b
	defb 020h,0cfh,0beh,0ddh,020h,000h	; 6161
	defb 0ceh,0b3h,0b6h,0deh,0b8h,000h	; 6167
	defb 020h,0dch,0d9h,0bch,020h,000h	; 616d
	defb 0ceh,0dfh,0b2h,0ddh,0c4h,000h	; 6173
	defb 0b6h,0deh,0b5h,0b5h,0b2h,000h	; 6179
	defb 0cbh,0c2h,0d6h,0b3h,020h,000h	; 617f
	defb 0b1h,0d8h,0cfh,0beh,0ddh,000h	; 6185
	defb 0b4h,0b7h,020h,0b6h,0deh,000h	; 618b
	defb 020h,0b5h,0b5h,0b2h,020h,000h	; 6191
	defb 0bch,0b7h,0c1h,020h,020h,000h	; 6197
	defb 0b6h,0deh,0beh,0cfh,0b2h,000h	; 619d
	defb 0c3h,0deh,0b7h,0cfh,020h,000h	; 61a3
	defb 020h,0beh,0ddh,020h,020h,000h	; 61a9
	defb 0c3h,0deh,0b7h,020h,020h,000h	; 61af
	defb 020h,0cfh,0beh,0ddh,020h,000h	; 61b5
	defb 0cch,0deh,0c2h,0b6h,0d8h,000h	; 61bb
	defb 020h,0cfh,0bdh,0d6h,020h,000h	; 61c1
	defb 0d3h,0b3h,020h,020h,020h,000h	; 61c7
	defb 0b1h,0d8h,0cfh,0bdh,020h,000h	; 61cd
	defb 0bch,0b7h,0ddh,0b6h,0deh,000h	; 61d3
	defb 0b1h,0cch,0deh,0c5h,0b2h,000h	; 61d9

; ======================================================================
; CODIGO 0x61df..0x62a6  (199 bytes)
; ======================================================================


gasto_marcha:		; 1: un tren que anda
	ld de,00001h		;61df
	jp suma_gasto		;61e2   ; QM = QM + DE, sin pasar de 30.000
gasto_ajuste:		; 1: cambiar un punto o un horario
	ld de,00001h		;61e5
	jp suma_gasto		;61e8   ; QM = QM + DE, sin pasar de 30.000
gasto_tender:		; 1: tender un rail
	ld de,00001h		;61eb
	jp suma_gasto		;61ee   ; QM = QM + DE, sin pasar de 30.000
gasto_levantar:		; 2: levantar un rail
	ld de,00002h		;61f1
	jp suma_gasto		;61f4   ; QM = QM + DE, sin pasar de 30.000
gasto_mover_carga:		; 4: cargar o descargar 25 railes en una estacion
	ld de,00004h		;61f7
	jp suma_gasto		;61fa   ; QM = QM + DE, sin pasar de 30.000
gasto_material:		; 50: comprar 25 railes en el almacen
	ld de,00032h		;61fd
	jp suma_gasto		;6200   ; QM = QM + DE, sin pasar de 30.000
gasto_tren:		; 200: comprar un tren
	ld de,000c8h		;6203
	jp suma_gasto		;6206   ; QM = QM + DE, sin pasar de 30.000
gasto_grua:		; 100: retirar un tren accidentado
	ld de,00064h		;6209
	jp suma_gasto		;620c   ; QM = QM + DE, sin pasar de 30.000
gasto_estacion:		; 400: construir una estacion
	ld de,00190h		;620f
	jp suma_gasto		;6212   ; QM = QM + DE, sin pasar de 30.000
gasto_quitar_estacion:		; 200: quitar una estacion
	ld de,000c8h		;6215
	jp suma_gasto		;6218   ; QM = QM + DE, sin pasar de 30.000
gasto_accidente:		; 1800 mas 51 por pasajero
	ld a,(0c071h)		;621b   ; TP: pasajeros
	ld d,a			;621e
	ld e,033h		;621f   ; 51 por pasajero
	call multiplica		;6221   ; DE = D x E, sumando
	ld bc,00708h		;6224   ; y 1800
	ld l,e			;6227
	ld h,d			;6228
	add hl,bc			;6229   ; DE = DE + BC
	ld e,l			;622a
	ld d,h			;622b
	jp suma_gasto		;622c   ; QM = QM + DE, sin pasar de 30.000
danos:		; Lo que cuesta lo que habia en la casilla del accidente, y lo que queda
	call guarda_punteros		;622f   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call lee_mapa		;6232   ; A0 = mapa
	call recupera_punteros		;6235   ; Los saca
	ld a,(0c003h)		;6238   ; A0: dibujo, o dato de paso
	ld d,a			;623b
	cp 008h		;623c   ; A0: 8?
	jp c,deja_solar		;623e   ; menos de 8: la quita, sin coste
	cp 030h		;6241   ; A0: 48?
	jp c,L_627A		;6243   ; las vias se quedan como estan
	cp 036h		;6246   ; A0: 54?
	jp c,L_6287		;6248   ; de 0x30 a 0x35, una estacion: 110
	cp 036h		;624b   ; A0: 54?
	jp z,deja_solar		;624d   ; 0x36, un monton: se pierde, sin coste
	cp 080h		;6250   ; A0: 128?
	jp c,L_627B		;6252   ; entre 0x37 y 0x7F, bosque y agua: 140, y siguen ahi
	cp 090h		;6255   ; A0: 144?
	jp c,L_6267		;6257   ; de 0x80 a 0x8F, una casa: 420, y desaparece
	cp 0afh		;625a   ; A0: 175?
	jr c,L_6261		;625c   ; de 0x90 a 0xAF, 140, y desaparece
	jp nz,L_627B		;625e
L_6261:
	call deja_solar		;6261   ; La casilla se queda vacia
	jp L_627B		;6264
L_6267:
	call deja_solar		;6267   ; La casilla se queda vacia
	jp L_6281		;626a
deja_solar:		; La casilla se queda vacia
	xor a			;626d
	ld (0c003h),a		;626e   ; A0: dibujo, o dato de paso
	call guarda_punteros		;6271   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call escribe_mapa		;6274   ; Mapa
	call recupera_punteros		;6277   ; Los saca
L_627A:
	ret			;627a
L_627B:
	ld de,0008ch		;627b   ; 140
	jp suma_gasto		;627e   ; QM = QM + DE, sin pasar de 30.000
L_6281:
	ld de,001a4h		;6281   ; 420
	jp suma_gasto		;6284   ; QM = QM + DE, sin pasar de 30.000
L_6287:
	ld de,0006eh		;6287   ; 110
	jp suma_gasto		;628a   ; QM = QM + DE, sin pasar de 30.000
suma_gasto:		; QM = QM + DE, sin pasar de 30.000
	ld hl,(0c0e9h)		;628d   ; QM: gastos de hoy
	add hl,de			;6290
	ld bc,07530h		;6291   ; 30.000
	xor a			;6294
	push hl			;6295
	sbc hl,bc		;6296
	pop hl			;6298
	jp c,L_62A2		;6299
	jp z,L_62A2		;629c
	ld hl,07530h		;629f
L_62A2:
	ld (0c0e9h),hl		;62a2   ; QM: gastos de hoy
	ret			;62a5

; ----------------------------------------------------------------------
; DATOS trabajo_mapa: Trabajo de las rutinas de fichas y del mapa
;   0x62a6..0x62bb  (21 bytes)
DATA_trabajo_mapa:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 62a6  ................
	defb 000h,000h,000h,000h,000h	; 62b6

; ======================================================================
; CODIGO 0x62bb..0x6c31  (2422 bytes)
; ======================================================================


escribe_mapa:		; Mapa(A1, A2) = A0
	call direccion_del_mapa		;62bb   ; C87B = 0x1E00 + 32 x A2 + A1
	ld de,(0c003h)		;62be   ; A0: dibujo, o dato de paso
	ld hl,(0c87bh)		;62c2   ; primer puntero
	ld (hl),e			;62c5
	ret			;62c6
direccion_del_mapa:		; C87B = 0x1E00 + 32 x A2 + A1
	ld a,(0c00dh)		;62c7   ; 32 casillas por fila
	ld e,a			;62ca
	ld d,020h		;62cb
	call multiplica		;62cd   ; DE = D x E, sumando
	ld hl,(0c008h)		;62d0   ; A1: columna
	add hl,de			;62d3
	ld e,l			;62d4   ; mas alla de 0x5000 vuelve al principio
	ld d,h			;62d5
	ld bc,05000h		;62d6   ; 20480
	xor a			;62d9
	sbc hl,bc		;62da   ; compara HL con BC
	jr c,L_62E2		;62dc
	ld d,000h		;62de
	ld e,000h		;62e0
L_62E2:
	ld bc,01e00h		;62e2   ; el mapa empieza en 0x1E00
	ld (0c87bh),bc		;62e5   ; primer puntero
	ld hl,(0c87bh)		;62e9   ; primer puntero
	add hl,de			;62ec
	ld (0c87bh),hl		;62ed   ; primer puntero
	ret			;62f0
lee_mapa:		; A0 = mapa(A1, A2)
	call direccion_del_mapa		;62f1   ; C87B = 0x1E00 + 32 x A2 + A1
	ld d,000h		;62f4
	ld hl,(0c87bh)		;62f6   ; primer puntero
	ld e,(hl)			;62f9
	ld (0c003h),de		;62fa   ; A0: dibujo, o dato de paso
	ret			;62fe
escribe_punto:		; Alta, cambio o baja de una ficha de punto
	ld bc,06e00h		;62ff   ; las fichas de los puntos: 0x6E00 a 0x75FF, 128 de 16 bytes
	ld (0c87bh),bc		;6302   ; primer puntero
	ld bc,075ffh		;6306
	ld (0c87fh),bc		;6309   ; tercer puntero
	ld a,(0c008h)		;630d   ; A1: columna
	ld d,a			;6310
	ld a,(0c00dh)		;6311   ; A2: fila
	ld e,a			;6314
	call busca_ficha_punto		;6315   ; La ficha con esa casilla, o la primera libre
	ld a,(0c881h)		;6318   ; la respuesta
	cp 000h		;631b
	jr z,L_6325		;631d
	xor a			;631f
	ld (0c021h),a		;6320   ; PT: tren (posicion en la ficha del punto)
	jr L_6384		;6323
L_6325:
	ld a,(0c021h)		;6325   ; PT: 0, alta; 1 a 14, el tren que cambia; 15 o mas, baja
	ld d,a			;6328
	cp 00fh		;6329   ; PT: 15?
	jr nc,L_6348		;632b
	ld a,d			;632d
	cp 000h		;632e
	jr nz,L_635D		;6330
	ld a,(0c008h)		;6332   ; A1: columna
	ld d,a			;6335   ; la fila y la columna
	ld a,(0c00dh)		;6336   ; A2: fila
	ld e,a			;6339
	ld hl,(0c87bh)		;633a   ; primer puntero
	ld (hl),e			;633d
	inc hl			;633e
	ld (hl),d			;633f
	inc hl			;6340
	ld (0c87bh),hl		;6341   ; primer puntero
	ld e,00eh		;6344
	jr L_634A		;6346
L_6348:
	ld e,010h		;6348
L_634A:
	xor a			;634a
	ld hl,(0c87bh)		;634b   ; primer puntero
	ld (hl),a			;634e
	inc hl			;634f
	ld (0c87bh),hl		;6350   ; primer puntero
	dec e			;6353
	jr nz,L_634A		;6354
	ld d,001h		;6356
	ld a,d			;6358
	ld (0c021h),a		;6359   ; PT: tren (posicion en la ficha del punto)
	ret			;635c
L_635D:
	ld a,(0c008h)		;635d   ; A1: columna
	ld d,a			;6360
	ld a,(0c00dh)		;6361   ; A2: fila
	ld e,a			;6364
	ld hl,(0c87bh)		;6365   ; primer puntero
	ld (hl),e			;6368
	inc hl			;6369
	ld (hl),d			;636a
	ld (0c87bh),hl		;636b   ; primer puntero
	ld a,(0c021h)		;636e   ; PT: tren (posicion en la ficha del punto)
	ld d,a			;6371
	ld hl,(0c87bh)		;6372   ; primer puntero
	ld bc,00000h		;6375
	ld c,d			;6378
	add hl,bc			;6379   ; 0, 1 y vuelta a 0
	ld e,(hl)			;637a
	inc e			;637b
	ld a,e			;637c
	cp 002h		;637d
	jr c,L_6383		;637f
	ld e,000h		;6381
L_6383:
	ld (hl),e			;6383
L_6384:
	ret			;6384
lee_punto:		; PD = la posicion del punto para el tren PT; 0xFFFF si no hay punto
	ld de,0ffffh		;6385
	ld (0c026h),de		;6388   ; PD: como esta el punto
	ld bc,06e00h		;638c   ; 0xFFFF: no hay
	ld (0c87bh),bc		;638f   ; primer puntero
	ld bc,075ffh		;6393
	ld (0c87fh),bc		;6396   ; tercer puntero
	ld a,(0c008h)		;639a   ; A1: columna
	ld d,a			;639d
	ld a,(0c00dh)		;639e   ; A2: fila
	ld e,a			;63a1
	call busca_ficha_punto		;63a2   ; La ficha con esa casilla, o la primera libre
	ld a,(0c021h)		;63a5   ; PT: tren (posicion en la ficha del punto)
	ld d,a			;63a8
	ld a,(0c881h)		;63a9   ; la respuesta
	cp 000h		;63ac
	jr nz,L_63DD		;63ae
	ld hl,(0c87bh)		;63b0   ; primer puntero
	ld c,(hl)			;63b3   ; BC = la palabra de ahi
	inc hl			;63b4
	ld b,(hl)			;63b5
	ld (0c87fh),bc		;63b6   ; tercer puntero
	ld hl,(0c87fh)		;63ba   ; tercer puntero
	ld a,h			;63bd
	or l			;63be   ; HL = 0?
	jr z,L_63DD		;63bf
	ld a,d			;63c1
	cp 000h		;63c2
	jr z,L_63DD		;63c4
	cp 00fh		;63c6
	jr nc,L_63DD		;63c8
	ld hl,(0c87bh)		;63ca   ; primer puntero
	inc hl			;63cd
	ld (0c87bh),hl		;63ce   ; primer puntero
	ld bc,00000h		;63d1   ; la posicion para ese tren
	ld c,d			;63d4
	add hl,bc			;63d5
	ld e,(hl)			;63d6
	ld d,000h		;63d7
	ld (0c026h),de		;63d9   ; PD: como esta el punto
L_63DD:
	ret			;63dd
busca_ficha_punto:		; La ficha con esa casilla, o la primera libre
	ld bc,(0c87fh)		;63de   ; tercer puntero
	push bc			;63e2
	ld (062a6h),bc		;63e3   ; la ultima ficha
	ld bc,00000h		;63e7
	ld (0c87fh),bc		;63ea   ; tercer puntero
L_63EE:
	ld hl,(0c87bh)		;63ee   ; primer puntero
	ld c,(hl)			;63f1   ; BC = la palabra de ahi
	inc hl			;63f2
	ld b,(hl)			;63f3
	ld l,e			;63f4
	ld h,d			;63f5
	xor a			;63f6
	sbc hl,bc		;63f7   ; compara DE con BC
	jr z,L_6447		;63f9
	ld hl,(0c87fh)		;63fb   ; tercer puntero
	ld a,h			;63fe   ; la primera libre se apunta, por si no aparece
	or l			;63ff   ; HL = 0?
	jr nz,L_6416		;6400
	ld hl,(0c87bh)		;6402   ; primer puntero
	ld c,(hl)			;6405   ; BC = la palabra de ahi
	inc hl			;6406
	ld b,(hl)			;6407
	ld hl,(0c87fh)		;6408   ; tercer puntero
	xor a			;640b
	sbc hl,bc		;640c   ; compara HL con BC
	jr nz,L_6416		;640e
	ld hl,(0c87bh)		;6410   ; primer puntero
	ld (0c87fh),hl		;6413   ; tercer puntero
L_6416:
	ld hl,(0c87bh)		;6416   ; primer puntero
	ld bc,00010h		;6419   ; la ficha siguiente
	add hl,bc			;641c
	ld (0c87bh),hl		;641d   ; primer puntero
	ld bc,(062a6h)		;6420   ; la ultima ficha
	ld hl,(0c87bh)		;6424   ; primer puntero
	xor a			;6427
	sbc hl,bc		;6428   ; no cabe
	jr c,L_63EE		;642a
	ld bc,(062a6h)		;642c   ; la ultima ficha
	ld hl,(0c87fh)		;6430   ; tercer puntero
	xor a			;6433
	sbc hl,bc		;6434   ; compara HL con BC
	jr c,L_643F		;6436
	ld a,001h		;6438
	ld (0c881h),a		;643a   ; la respuesta
	jr L_644B		;643d
L_643F:
	ld bc,(0c87fh)		;643f   ; tercer puntero
	ld (0c87bh),bc		;6443   ; primer puntero
L_6447:
	xor a			;6447
	ld (0c881h),a		;6448   ; la respuesta
L_644B:
	pop bc			;644b
	ld (0c87fh),bc		;644c   ; tercer puntero
	ret			;6450
escribe_estacion:		; Alta (SF 0), cambio (SF 1) o baja (SF 255) de una ficha de estacion
	ld bc,07600h		;6451   ; las fichas de las estaciones: 0x7600 a 0x79FF, 64 de 16 bytes
	ld (0c87bh),bc		;6454   ; primer puntero
	ld bc,079ffh		;6458
	ld (0c87fh),bc		;645b   ; tercer puntero
	ld a,(0c008h)		;645f   ; A1: columna
	ld d,a			;6462
	ld a,(0c00dh)		;6463   ; A2: fila
	ld e,a			;6466
	call busca_ficha_estacion		;6467   ; La ficha con esa casilla, o la primera libre
	ld a,(0c881h)		;646a   ; la respuesta
	cp 000h		;646d
	jp nz,L_6511		;646f
	ld a,(0c099h)		;6472   ; SF: 0 si hay estacion
	ld d,a			;6475
	cp 001h		;6476   ; SF: 1?
	jr c,L_647E		;6478
	jr nz,L_64C6		;647a
	jr L_64D6		;647c
L_647E:
	call guarda_punteros		;647e   ; cuenta las casas
	call cuenta_casas		;6481   ; E = casas
	ld a,e			;6484
	call recupera_punteros		;6485   ; Los saca
	ld e,a			;6488
	ld bc,(0c87bh)		;6489   ; primer puntero
	push bc			;648d
	ld bc,00000h		;648e
	ld c,e			;6491
	push bc			;6492
	ld a,(0c008h)		;6493   ; A1: columna
	ld d,a			;6496
	ld a,(0c00dh)		;6497   ; A2: fila
	ld e,a			;649a
	ld hl,(0c87bh)		;649b   ; primer puntero
	ld (hl),e			;649e
	inc hl			;649f
	ld (hl),d			;64a0
	inc hl			;64a1
	ld (0c87bh),hl		;64a2   ; primer puntero
	ld e,00eh		;64a5
L_64A7:
	xor a			;64a7
	ld hl,(0c87bh)		;64a8   ; primer puntero
	ld (hl),a			;64ab
	inc hl			;64ac
	ld (0c87bh),hl		;64ad   ; primer puntero
	dec e			;64b0
	jr nz,L_64A7		;64b1
	pop bc			;64b3
	ld e,c			;64b4
	pop bc			;64b5
	ld (0c87bh),bc		;64b6   ; primer puntero
	ld a,e			;64ba
	ld hl,(0c87bh)		;64bb   ; primer puntero
	ld bc,0000fh		;64be   ; y las deja en el ultimo byte
	add hl,bc			;64c1
	ld (hl),a			;64c2
	jp L_650C		;64c3
L_64C6:
	ld e,010h		;64c6   ; baja: 16 ceros
L_64C8:
	xor a			;64c8
	ld hl,(0c87bh)		;64c9   ; primer puntero
	ld (hl),a			;64cc
	inc hl			;64cd
	ld (0c87bh),hl		;64ce   ; primer puntero
	dec e			;64d1
	jr nz,L_64C8		;64d2
	jr L_650C		;64d4
L_64D6:
	ld de,(0c0a8h)		;64d6   ; SI: progreso de la estacion
	ld hl,(0c87bh)		;64da   ; el progreso de la estacion, en los bytes 13 y 14
	ld bc,0000dh		;64dd
	add hl,bc			;64e0
	ld (hl),e			;64e1
	inc hl			;64e2
	ld (hl),d			;64e3
	ld a,(0c09eh)		;64e4   ; ST: el tren que mira la estacion
	ld d,a			;64e7
	cp 000h		;64e8   ; ST: 0?
	jr z,L_6511		;64ea
	cp 009h		;64ec   ; ST: 9?
	jr nc,L_6511		;64ee
	ld hl,(0c87bh)		;64f0   ; primer puntero
	inc hl			;64f3
	ld bc,00000h		;64f4
	ld c,d			;64f7
	add hl,bc			;64f8
	ld (0c87bh),hl		;64f9   ; primer puntero
	ld e,(hl)			;64fc   ; cinco salidas: 0 a 4
	inc e			;64fd
	ld a,e			;64fe
	cp 004h		;64ff
	jr c,L_6507		;6501
	jr z,L_6507		;6503
	ld e,000h		;6505
L_6507:
	ld a,e			;6507
	ld hl,(0c87bh)		;6508   ; primer puntero
	ld (hl),a			;650b
L_650C:
	ld de,00000h		;650c
	jr L_6514		;650f
L_6511:
	ld de,00001h		;6511
L_6514:
	ld (0c099h),de		;6514   ; SF: 0 si hay estacion
	ret			;6518
cuenta_casas:		; E = casas (0x80 a 0x8F) en 11 columnas por 9 filas alrededor
	call guarda_punteros		;6519   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call direccion_del_mapa		;651c   ; C87B = 0x1E00 + 32 x A2 + A1
	ld ix,(0c87bh)		;651f   ; primer puntero
	call recupera_punteros		;6523   ; Los saca
	ld (0c87bh),ix		;6526   ; primer puntero
	ld de,(0c87bh)		;652a   ; primer puntero
	ld a,0e0h		;652e   ; el principio de la fila
	and e			;6530
	ld e,a			;6531
	ld (0c87bh),de		;6532   ; primer puntero
	ld a,(0c008h)		;6536   ; A1: columna
	ld e,a			;6539
	ld a,005h		;653a   ; cinco columnas a cada lado
	sub e			;653c
	neg		;653d   ; al reves: A cambiado de signo
	ld e,a			;653f
	jp p,L_6545		;6540
	ld e,000h		;6543
L_6545:
	ld a,e			;6545
	ld (04423h),a		;6546   ; dato guardado
	ld a,(0c008h)		;6549   ; A1: columna
	ld e,a			;654c
	ld a,005h		;654d   ; hasta la 27
	add a,e			;654f
	ld e,a			;6550
	cp 01bh		;6551
	jr c,L_6559		;6553
	jr z,L_6559		;6555
	ld e,01bh		;6557
L_6559:
	ld a,e			;6559
	ld (04424h),a		;655a   ; dato guardado
	ld bc,00000h		;655d
	ld (0c87fh),bc		;6560   ; tercer puntero
	ld hl,(0c87bh)		;6564   ; cuatro filas mas arriba
	ld bc,0ff80h		;6567   ; 128 casillas atras
	add hl,bc			;656a
	ld (0c87bh),hl		;656b   ; primer puntero
	ld e,009h		;656e   ; nueve filas
	ld a,e			;6570
	ld (062a8h),a		;6571   ; filas que faltan
L_6574:
	ld a,(04423h)		;6574   ; dato guardado
	ld e,a			;6577
L_6578:
	ld hl,(0c87bh)		;6578   ; primer puntero
	ld bc,00000h		;657b
	ld c,e			;657e
	add hl,bc			;657f
	ld d,(hl)			;6580   ; de 0x80 a 0x8F, casa
	ld a,d			;6581
	cp 080h		;6582
	jr c,L_6593		;6584
	cp 08fh		;6586
	jr c,L_658C		;6588
	jr nz,L_6593		;658a
L_658C:
	ld hl,(0c87fh)		;658c   ; tercer puntero
	inc hl			;658f
	ld (0c87fh),hl		;6590   ; tercer puntero
L_6593:
	inc e			;6593
	ld a,(04424h)		;6594   ; dato guardado
	cp e			;6597
	jr c,L_659C		;6598
	jr L_6578		;659a
L_659C:
	ld hl,(0c87bh)		;659c   ; primer puntero
	ld bc,00020h		;659f   ; una fila mas abajo
	add hl,bc			;65a2
	ld (0c87bh),hl		;65a3   ; primer puntero
	ld hl,062a8h		;65a6
	dec (hl)			;65a9
	jr nz,L_6574		;65aa
	ld de,(0c87fh)		;65ac   ; tercer puntero
	ret			;65b0
lee_estacion:		; SI, SH y SS de la estacion que hay ahi; SF = 1 si no hay
	ld de,0ffffh		;65b1
	ld (0c026h),de		;65b4   ; PD: como esta el punto
	ld bc,07600h		;65b8
	ld (0c87bh),bc		;65bb   ; primer puntero
	ld bc,079ffh		;65bf
	ld (0c87fh),bc		;65c2   ; tercer puntero
	ld a,(0c008h)		;65c6   ; A1: columna
	ld d,a			;65c9
	ld a,(0c00dh)		;65ca   ; A2: fila
	ld e,a			;65cd
	call busca_ficha_estacion		;65ce   ; La ficha con esa casilla, o la primera libre
	ld a,(0c881h)		;65d1   ; la respuesta
	cp 000h		;65d4
	jr nz,L_6627		;65d6
	ld hl,(0c87bh)		;65d8   ; primer puntero
	ld c,(hl)			;65db   ; BC = la palabra de ahi
	inc hl			;65dc
	ld b,(hl)			;65dd
	ld (0c87fh),bc		;65de   ; tercer puntero
	ld hl,(0c87fh)		;65e2   ; tercer puntero
	ld a,h			;65e5
	or l			;65e6   ; HL = 0?
	jr z,L_6627		;65e7
	ld hl,(0c87bh)		;65e9   ; primer puntero
	ld bc,0000dh		;65ec
	add hl,bc			;65ef
	ld e,(hl)			;65f0   ; DE = la palabra de ahi
	inc hl			;65f1
	ld d,(hl)			;65f2
	ld (0c0a8h),de		;65f3   ; SI: progreso de la estacion
	call guarda_punteros		;65f7   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call cuenta_casas		;65fa   ; E = casas
	ld a,e			;65fd
	call recupera_punteros		;65fe   ; Los saca
	ld e,a			;6601
	ld (0c0adh),a		;6602   ; SH: casas alrededor
	ld a,(0c09eh)		;6605   ; ST: el tren que mira la estacion
	ld d,a			;6608
	cp 000h		;6609   ; ST: 0?
	jr z,L_6627		;660b
	cp 00dh		;660d   ; ST: 13?
	jr nc,L_6627		;660f
	ld hl,(0c87bh)		;6611   ; primer puntero
	inc hl			;6614
	ld bc,00000h		;6615
	ld c,d			;6618
	add hl,bc			;6619
	ld (0c87bh),hl		;661a   ; primer puntero
	ld e,(hl)			;661d
	ld a,e			;661e
	ld (0c0a3h),a		;661f   ; SS: salida, 0 HH, 1 las 6, 2 las 12, 3 las 18, 4 las 21
	ld de,00000h		;6622
	jr L_662A		;6625
L_6627:
	ld de,00001h		;6627
L_662A:
	ld (0c099h),de		;662a   ; SF: 0 si hay estacion
	ret			;662e
copia_vecinas:		; Las 25 casillas de alrededor, a la matriz S del BASIC
	call direccion_del_mapa		;662f   ; C87B = 0x1E00 + 32 x A2 + A1
	ld bc,(0c87bh)		;6632   ; primer puntero
	push bc			;6636
	ld hl,(0f6c4h)		;6637   ; ARYTAB: donde empieza la matriz S
	ld bc,00008h		;663a
	add hl,bc			;663d
	ld (062b9h),hl		;663e   ; sitio en la matriz
	ld hl,(0c87bh)		;6641   ; primer puntero
	ld bc,0ffbeh		;6644   ; la esquina: dos filas arriba y dos columnas a la izquierda
	add hl,bc			;6647
	ld (0c87bh),hl		;6648   ; primer puntero
	call copia_cinco		;664b   ; Cinco casillas a la matriz
	call siguiente_fila		;664e   ; Una fila mas abajo
	call siguiente_fila		;6651   ; Una fila mas abajo
	call siguiente_fila		;6654   ; Una fila mas abajo
	call siguiente_fila		;6657   ; Una fila mas abajo
	pop bc			;665a
	ld (0c87bh),bc		;665b   ; primer puntero
	ret			;665f
siguiente_fila:		; Una fila mas abajo
	ld hl,(0c87bh)		;6660   ; primer puntero
	ld bc,0001bh		;6663
	add hl,bc			;6666
	ld (0c87bh),hl		;6667   ; primer puntero
copia_cinco:		; Cinco casillas a la matriz
	ld e,005h		;666a
L_666C:
	ld hl,(0c87bh)		;666c   ; primer puntero
	ld d,(hl)			;666f
	inc hl			;6670
	ld (0c87bh),hl		;6671   ; primer puntero
	ld hl,(062b9h)		;6674   ; sitio en la matriz
	ld (hl),d			;6677
	inc hl			;6678
	inc hl			;6679
	ld (062b9h),hl		;667a   ; sitio en la matriz
	dec e			;667d
	jr nz,L_666C		;667e
	ret			;6680
busca_solar:		; En espiral, la primera casilla vacia o con un campo; MF = 1 si no hay
	xor a			;6681
	ld (0c08ah),a		;6682   ; MF: respuesta de la rutina
	ld bc,00001h		;6685   ; pasos de este lado de la espiral
	ld (0c87bh),bc		;6688   ; primer puntero
	ld (062a9h),bc		;668c   ; pasos de cada lado
	ld de,(0c008h)		;6690   ; A1: columna
	ld a,d			;6694
	or e			;6695   ; DE = 0?
	jp z,L_67D0		;6696
	ld l,e			;6699
	ld h,d			;669a
	ld bc,07fffh		;669b   ; 32767
	xor a			;669e
	sbc hl,bc		;669f   ; compara HL con BC
	jr c,L_66A8		;66a1
	jr z,L_66A8		;66a3
	ld de,00002h		;66a5   ; fuera por la izquierda
L_66A8:
	ld l,e			;66a8
	ld h,d			;66a9
	ld bc,0001ch		;66aa   ; 28
	xor a			;66ad
	sbc hl,bc		;66ae   ; compara HL con BC
	jr c,L_66B5		;66b0
	ld de,0001ah		;66b2   ; no mas alla de la columna 26
L_66B5:
	ld (0c008h),de		;66b5   ; A1: columna
	ld de,(0c00dh)		;66b9   ; A2: fila
	ld l,e			;66bd
	ld h,d			;66be
	ld bc,07fffh		;66bf   ; 32767
	xor a			;66c2
	sbc hl,bc		;66c3   ; compara HL con BC
	jr c,L_66CC		;66c5
	jr z,L_66CC		;66c7
	ld de,00003h		;66c9
L_66CC:
	ld l,e			;66cc
	ld h,d			;66cd
	ld bc,000ffh		;66ce   ; 255
	xor a			;66d1
	sbc hl,bc		;66d2   ; compara HL con BC
	jp nc,L_67D0		;66d4
	ld (0c00dh),de		;66d7   ; A2: fila
	call es_solar		;66db   ; C881 = 1 si la casilla esta vacia o es de 0xA0 a 0xAF
	ld a,(0c881h)		;66de   ; la respuesta
	cp 000h		;66e1
	jp nz,L_67AA		;66e3
L_66E6:
	ld bc,(062a9h)		;66e6   ; pasos de cada lado
	ld (0c87bh),bc		;66ea   ; primer puntero
L_66EE:
	ld hl,0c008h		;66ee   ; hacia el este
	inc (hl)			;66f1
	call solar_en_columna		;66f2   ; Prueba con la columna nueva
	ld a,(0c881h)		;66f5   ; la respuesta
	cp 000h		;66f8
	jp nz,L_67AA		;66fa
	ld hl,(0c87bh)		;66fd   ; primer puntero
	dec hl			;6700
	ld (0c87bh),hl		;6701   ; primer puntero
	ld a,h			;6704
	or l			;6705   ; HL = 0?
	jr nz,L_66EE		;6706
	ld bc,(062a9h)		;6708   ; pasos de cada lado
	ld (0c87bh),bc		;670c   ; primer puntero
L_6710:
	ld de,(0c00dh)		;6710   ; hacia el sur
	ld l,e			;6714
	ld h,d			;6715
	inc hl			;6716   ; DE = DE + 1
	ld e,l			;6717
	ld d,h			;6718
	call solar_en_fila		;6719   ; Prueba con la fila nueva
	ld a,(0c881h)		;671c   ; la respuesta
	cp 000h		;671f
	jp nz,L_67AA		;6721
	ld hl,(0c87bh)		;6724   ; primer puntero
	dec hl			;6727
	ld (0c87bh),hl		;6728   ; primer puntero
	ld a,h			;672b
	or l			;672c   ; HL = 0?
	jr nz,L_6710		;672d
	ld bc,(062a9h)		;672f   ; pasos de cada lado
	ld (0c87bh),bc		;6733   ; primer puntero
	ld hl,(0c87bh)		;6737   ; primer puntero
	inc hl			;673a
	ld (0c87bh),hl		;673b   ; primer puntero
	ld bc,(0c87bh)		;673e   ; primer puntero
	ld (062a9h),bc		;6742   ; pasos de cada lado
L_6746:
	ld hl,0c008h		;6746   ; hacia el oeste
	dec (hl)			;6749
	call solar_en_columna		;674a   ; Prueba con la columna nueva
	ld a,(0c881h)		;674d   ; la respuesta
	cp 000h		;6750
	jr nz,L_67AA		;6752
	ld hl,(0c87bh)		;6754   ; primer puntero
	dec hl			;6757
	ld (0c87bh),hl		;6758   ; primer puntero
	ld a,h			;675b
	or l			;675c   ; HL = 0?
	jr nz,L_6746		;675d
	ld bc,(062a9h)		;675f   ; pasos de cada lado
	ld (0c87bh),bc		;6763   ; primer puntero
L_6767:
	ld de,(0c00dh)		;6767   ; hacia el norte
	ld l,e			;676b
	ld h,d			;676c
	dec hl			;676d   ; DE = DE - 1
	ld e,l			;676e
	ld d,h			;676f
	call solar_en_fila		;6770   ; Prueba con la fila nueva
	ld a,(0c881h)		;6773   ; la respuesta
	cp 000h		;6776
	jr nz,L_67AA		;6778
	ld hl,(0c87bh)		;677a   ; primer puntero
	dec hl			;677d
	ld (0c87bh),hl		;677e   ; primer puntero
	ld a,h			;6781
	or l			;6782   ; HL = 0?
	jr nz,L_6767		;6783
	ld bc,(062a9h)		;6785   ; pasos de cada lado
	ld (0c87bh),bc		;6789   ; primer puntero
	ld hl,(0c87bh)		;678d   ; primer puntero
	inc hl			;6790
	ld (0c87bh),hl		;6791   ; primer puntero
	ld bc,(0c87bh)		;6794   ; primer puntero
	ld (062a9h),bc		;6798   ; pasos de cada lado
	ld hl,(0c87bh)		;679c   ; primer puntero
	ld bc,00010h		;679f   ; dieciseis vueltas de lado como mucho
	xor a			;67a2
	sbc hl,bc		;67a3   ; compara HL con BC
	jp c,L_66E6		;67a5
	jr L_67D0		;67a8
L_67AA:
	ld de,(0c008h)		;67aa   ; A1: columna
	ld a,d			;67ae
	or e			;67af   ; DE = 0?
	cp 000h		;67b0
	jr z,L_67D0		;67b2
	ld l,e			;67b4
	ld h,d			;67b5
	ld bc,0001ch		;67b6   ; 28
	xor a			;67b9
	sbc hl,bc		;67ba   ; compara HL con BC
	jr nc,L_67D0		;67bc
	ld de,(0c00dh)		;67be   ; A2: fila
	ld a,d			;67c2
	or e			;67c3   ; DE = 0?
	jr z,L_67D0		;67c4
	ld l,e			;67c6
	ld h,d			;67c7
	ld bc,000ffh		;67c8   ; 255
	xor a			;67cb
	sbc hl,bc		;67cc   ; compara HL con BC
	jr c,L_67D4		;67ce
L_67D0:
	ld hl,0c08ah		;67d0   ; MF: respuesta de la rutina
	inc (hl)			;67d3
L_67D4:
	ld bc,(062a9h)		;67d4   ; pasos de cada lado
	ld (0c87bh),bc		;67d8   ; primer puntero
	ret			;67dc
solar_en_columna:		; Prueba con la columna nueva
	ld a,(0c008h)		;67dd   ; A1: columna
	ld d,a			;67e0
	cp 000h		;67e1   ; columnas 1 a 27
	jr z,L_6818		;67e3
	cp 01ch		;67e5   ; A1: 28?
	jr nc,L_6818		;67e7
	jr es_solar		;67e9
solar_en_fila:		; Prueba con la fila nueva
	ld (0c00dh),de		;67eb   ; A2: fila
	ld a,d			;67ef
	or e			;67f0   ; DE = 0?
	jr z,L_6818		;67f1
	ld l,e			;67f3
	ld h,d			;67f4
	ld bc,000feh		;67f5   ; 254
	xor a			;67f8
	sbc hl,bc		;67f9   ; compara HL con BC
	jr c,es_solar		;67fb   ; C881 = 1 si la casilla esta vacia o es de 0xA0 a 0xAF
	jr nz,L_6818		;67fd
es_solar:		; C881 = 1 si la casilla esta vacia o es de 0xA0 a 0xAF
	call guarda_punteros		;67ff   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call lee_mapa		;6802   ; A0 = mapa
	call recupera_punteros		;6805   ; Los saca
	ld a,(0c003h)		;6808   ; A0: dibujo, o dato de paso
	ld d,a			;680b
	cp 000h		;680c   ; A0: 0?
	jr z,L_681D		;680e
	cp 0a0h		;6810   ; A0: 160?
	jr c,L_6818		;6812   ; 0xA0 a 0xAF, un campo, tambien vale
	cp 0b0h		;6814   ; A0: 176?
	jr c,L_681D		;6816
L_6818:
	xor a			;6818
	ld (0c881h),a		;6819   ; la respuesta
	ret			;681c
L_681D:
	ld a,001h		;681d
	ld (0c881h),a		;681f   ; la respuesta
	ret			;6822
busca_ficha_estacion:		; La ficha con esa casilla, o la primera libre
	ld bc,(0c87fh)		;6823   ; tercer puntero
	push bc			;6827
	ld (062abh),bc		;6828   ; la ultima ficha
	ld bc,00000h		;682c
	ld (0c87fh),bc		;682f   ; tercer puntero
L_6833:
	ld hl,(0c87bh)		;6833   ; primer puntero
	ld c,(hl)			;6836   ; BC = la palabra de ahi
	inc hl			;6837
	ld b,(hl)			;6838
	ld l,e			;6839
	ld h,d			;683a
	xor a			;683b
	sbc hl,bc		;683c   ; compara DE con BC
	jr z,L_688C		;683e
	ld hl,(0c87fh)		;6840   ; tercer puntero
	ld a,h			;6843
	or l			;6844   ; HL = 0?
	jr nz,L_685B		;6845
	ld hl,(0c87bh)		;6847   ; primer puntero
	ld c,(hl)			;684a   ; BC = la palabra de ahi
	inc hl			;684b
	ld b,(hl)			;684c
	ld hl,(0c87fh)		;684d   ; tercer puntero
	xor a			;6850
	sbc hl,bc		;6851   ; compara HL con BC
	jr nz,L_685B		;6853
	ld hl,(0c87bh)		;6855   ; primer puntero
	ld (0c87fh),hl		;6858   ; tercer puntero
L_685B:
	ld hl,(0c87bh)		;685b   ; primer puntero
	ld bc,00010h		;685e   ; la ficha siguiente
	add hl,bc			;6861
	ld (0c87bh),hl		;6862   ; primer puntero
	ld bc,(062abh)		;6865   ; la ultima ficha
	ld hl,(0c87bh)		;6869   ; primer puntero
	xor a			;686c
	sbc hl,bc		;686d   ; compara HL con BC
	jr c,L_6833		;686f
	ld bc,(062abh)		;6871   ; la ultima ficha
	ld hl,(0c87fh)		;6875   ; tercer puntero
	xor a			;6878
	sbc hl,bc		;6879   ; compara HL con BC
	jr c,L_6884		;687b
	ld a,001h		;687d
	ld (0c881h),a		;687f   ; la respuesta
	jr L_6890		;6882
L_6884:
	ld bc,(0c87fh)		;6884   ; tercer puntero
	ld (0c87bh),bc		;6888   ; primer puntero
L_688C:
	xor a			;688c
	ld (0c881h),a		;688d   ; la respuesta
L_6890:
	pop bc			;6890
	ld (0c87fh),bc		;6891   ; tercer puntero
	ret			;6895
guarda_tren:		; Las 16 variables del tren, a su ficha
	call ficha_del_tren		;6896   ; C87B = 0x7A00 + 16 x TN
	ld bc,0c035h		;6899   ; TN: el tren de turno
	ld hl,(0c87bh)		;689c   ; primer puntero
	ld e,010h		;689f
L_68A1:
	ld a,(bc)			;68a1   ; una variable del BASIC cada cinco bytes
	ld (hl),a			;68a2
	inc hl			;68a3
	ld a,c			;68a4
	add a,005h		;68a5
	ld c,a			;68a7
	ld a,b			;68a8
	adc a,000h		;68a9
	ld b,a			;68ab
	dec e			;68ac
	jr nz,L_68A1		;68ad
	ret			;68af
carga_tren:		; Las 16 variables del tren, desde su ficha
	call ficha_del_tren		;68b0   ; C87B = 0x7A00 + 16 x TN
	ld bc,0c03ah		;68b3   ; TD: direccion del tren; 0 accidentado, 5 parado
	ld hl,(0c87bh)		;68b6   ; primer puntero
	inc hl			;68b9
	ld e,00fh		;68ba
L_68BC:
	ld a,(hl)			;68bc
	inc hl			;68bd
	ld (bc),a			;68be
	ld a,c			;68bf
	add a,005h		;68c0
	ld c,a			;68c2
	ld a,b			;68c3
	adc a,000h		;68c4
	ld b,a			;68c6
	dec e			;68c7
	jr nz,L_68BC		;68c8
	ret			;68ca
busca_choque:		; TZ = 1 + el tren con el que choca, o 0
	call ficha_del_tren		;68cb   ; C87B = 0x7A00 + 16 x TN
	xor a			;68ce
	ld (0c085h),a		;68cf   ; TZ: 1 + el tren con el que choca
	call guarda_punteros		;68d2   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call choque_de_frente		;68d5   ; Dos trenes en la misma casilla
	call recupera_punteros		;68d8   ; Los saca
	call guarda_punteros		;68db   ; Mete en la pila DE y los tres punteros de trabajo, 0xC87B, 0xC87D y 0xC87F
	call choque_en_aspa		;68de   ; Dos trenes que se cruzan en diagonal
	call recupera_punteros		;68e1   ; Los saca
	ret			;68e4
ficha_del_tren:		; C87B = 0x7A00 + 16 x TN
	push de			;68e5
	ld bc,07a00h		;68e6
	ld (0c87bh),bc		;68e9   ; primer puntero
	ld a,(0c035h)		;68ed   ; TN: el tren de turno
	ld d,a			;68f0
	cp 007h		;68f1   ; TN: 7?
	jr c,L_68F7		;68f3
	jr nz,L_6903		;68f5   ; mas de 7: usa la 0
L_68F7:
	ld e,010h		;68f7
	call multiplica		;68f9   ; DE = D x E, sumando
	ld hl,(0c87bh)		;68fc   ; primer puntero
	add hl,de			;68ff
	ld (0c87bh),hl		;6900   ; primer puntero
L_6903:
	pop de			;6903
	ret			;6904
choque_de_frente:		; Dos trenes en la misma casilla
	ld hl,(0c87bh)		;6905   ; un tren accidentado no choca: para eso esta la grua
	inc hl			;6908
	ld a,(hl)			;6909
	cp 000h		;690a
	jp z,L_698F		;690c
	inc hl			;690f
	ld c,(hl)			;6910   ; la cabeza
	inc hl			;6911
	ld b,(hl)			;6912
	ld (0c87fh),bc		;6913   ; tercer puntero
	push hl			;6917
	call choque_con		;6918   ; Mira si algun tren tiene la cabeza o la cola en C87F
	pop hl			;691b
	inc hl			;691c   ; y la cola, salvo en el tren A
	ld c,(hl)			;691d   ; BC = la palabra de ahi
	inc hl			;691e
	ld b,(hl)			;691f
	ld (0c87fh),bc		;6920   ; tercer puntero
	inc hl			;6924
	inc hl			;6925
	inc hl			;6926
	ld a,(hl)			;6927
	cp 000h		;6928
	jr z,L_698F		;692a
choque_con:		; Mira si algun tren tiene la cabeza o la cola en C87F
	ld bc,07a00h		;692c
	ld (0c87bh),bc		;692f   ; primer puntero
L_6933:
	ld hl,(0c87bh)		;6933   ; primer puntero
	inc hl			;6936
	inc hl			;6937
	ld c,(hl)			;6938   ; BC = la palabra de ahi
	inc hl			;6939
	ld b,(hl)			;693a
	ld hl,(0c87fh)		;693b   ; tercer puntero
	xor a			;693e
	sbc hl,bc		;693f   ; compara HL con BC
	jr nz,L_694D		;6941
	ld hl,(0c87bh)		;6943   ; es el mismo tren?
	ld e,(hl)			;6946
	ld a,(0c035h)		;6947   ; TN: el tren de turno
	cp e			;694a
	jr nz,L_698A		;694b
L_694D:
	ld hl,(0c87bh)		;694d   ; primer puntero
	ld bc,00008h		;6950
	add hl,bc			;6953
	ld a,(hl)			;6954   ; la cola de los demas, menos la del tren A
	cp 000h		;6955
	jr z,L_6975		;6957
	ld hl,(0c87bh)		;6959   ; primer puntero
	ld bc,00004h		;695c
	add hl,bc			;695f
	ld c,(hl)			;6960   ; BC = la palabra de ahi
	inc hl			;6961
	ld b,(hl)			;6962
	ld hl,(0c87fh)		;6963   ; tercer puntero
	xor a			;6966
	sbc hl,bc		;6967   ; compara HL con BC
	jr nz,L_6975		;6969
	ld hl,(0c87bh)		;696b   ; primer puntero
	ld e,(hl)			;696e
	ld a,(0c035h)		;696f   ; TN: el tren de turno
	cp e			;6972
	jr nz,L_698A		;6973
L_6975:
	ld hl,(0c87bh)		;6975   ; primer puntero
	ld bc,00010h		;6978   ; la ficha siguiente
	add hl,bc			;697b
	ld (0c87bh),hl		;697c   ; primer puntero
	ld bc,07a7fh		;697f   ; 0x7A7F, el final de las fichas
	xor a			;6982
	sbc hl,bc		;6983   ; compara HL con BC
	jp c,L_6933		;6985
	jr L_698F		;6988
L_698A:
	inc e			;698a   ; TZ = tren + 1
	ld a,e			;698b
	ld (0c085h),a		;698c   ; TZ: 1 + el tren con el que choca
L_698F:
	ret			;698f
choque_en_aspa:		; Dos trenes que se cruzan en diagonal
	ld hl,(0c87bh)		;6990   ; compara los centros de los dos: cabeza mas cola
	inc hl			;6993
	ld a,(hl)			;6994
	cp 000h		;6995
	jp z,L_6A26		;6997
	ld d,000h		;699a
	inc hl			;699c
	ld e,(hl)			;699d
	inc hl			;699e
	inc hl			;699f
	ld a,(hl)			;69a0
	add a,e			;69a1
	ld e,a			;69a2
	ld (062adh),de		;69a3   ; centro del tren, X
	dec hl			;69a7
	ld e,(hl)			;69a8
	inc hl			;69a9
	inc hl			;69aa
	ld c,(hl)			;69ab
	ld b,000h		;69ac
	ld l,c			;69ae
	ld h,b			;69af
	add hl,de			;69b0
	ld e,l			;69b1
	ld d,h			;69b2
	ld (062afh),de		;69b3   ; centro del tren, Y
	ld hl,(0c87bh)		;69b7   ; primer puntero
	ld a,(hl)			;69ba
	cp 000h		;69bb
	jr nz,L_69CB		;69bd
	ld hl,(0c87bh)		;69bf   ; primer puntero
	inc hl			;69c2   ; el tren A no tiene cola: se apunta la cabeza
	inc hl			;69c3
	ld e,(hl)			;69c4   ; DE = la palabra de ahi
	inc hl			;69c5
	ld d,(hl)			;69c6
	inc hl			;69c7
	ld (hl),e			;69c8
	inc hl			;69c9
	ld (hl),d			;69ca
L_69CB:
	ld bc,07a10h		;69cb
	ld (0c87bh),bc		;69ce   ; primer puntero
L_69D2:
	ld d,000h		;69d2
	ld hl,(0c87bh)		;69d4   ; primer puntero
	inc hl			;69d7
	inc hl			;69d8
	ld e,(hl)			;69d9
	inc hl			;69da
	inc hl			;69db
	ld a,(hl)			;69dc
	add a,e			;69dd
	ld e,a			;69de
	ld bc,(062adh)		;69df   ; centro del tren, X
	ld l,e			;69e3
	ld h,d			;69e4
	xor a			;69e5
	sbc hl,bc		;69e6   ; compara DE con BC
	jr nz,L_6A13		;69e8
	ld hl,(0c87bh)		;69ea   ; primer puntero
	inc hl			;69ed
	inc hl			;69ee
	inc hl			;69ef
	ld e,(hl)			;69f0
	inc hl			;69f1
	inc hl			;69f2
	ld c,(hl)			;69f3
	ld b,000h		;69f4
	ld l,c			;69f6
	ld h,b			;69f7
	add hl,de			;69f8
	ld e,l			;69f9
	ld d,h			;69fa
	ld bc,(062afh)		;69fb   ; centro del tren, Y
	xor a			;69ff
	sbc hl,bc		;6a00   ; compara HL con BC
	jr nz,L_6A13		;6a02
	ld hl,(0c87bh)		;6a04   ; primer puntero
	ld e,(hl)			;6a07
	ld a,(0c035h)		;6a08   ; TN: el tren de turno
	cp e			;6a0b
	jr z,L_6A13		;6a0c
	inc e			;6a0e
	ld a,e			;6a0f
	ld (0c085h),a		;6a10   ; TZ: 1 + el tren con el que choca
L_6A13:
	ld hl,(0c87bh)		;6a13   ; primer puntero
	ld bc,00010h		;6a16   ; la ficha siguiente
	add hl,bc			;6a19
	ld (0c87bh),hl		;6a1a   ; primer puntero
	ld bc,07a7fh		;6a1d   ; 0x7A7F, el final de las fichas
	xor a			;6a20
	sbc hl,bc		;6a21   ; compara HL con BC
	jp c,L_69D2		;6a23
L_6A26:
	ret			;6a26
busca_cursor:		; El punto o estacion donde esta el cursor, el siguiente o el anterior
	ld bc,06e00h		;6a27
	ld (0c87bh),bc		;6a2a   ; primer puntero
	ld a,(0c01ch)		;6a2e   ; PY: fila del cursor de los ajustes
	ld d,a			;6a31
	ld a,(0c017h)		;6a32   ; PX: columna del cursor de los ajustes
	ld e,a			;6a35
	ld (0c87fh),de		;6a36   ; tercer puntero
	ld a,(0c012h)		;6a3a   ; 0x1C, el siguiente; 0x1D, el anterior
	ld d,a			;6a3d
	cp 01ch		;6a3e   ; PF: 28?
	jr z,L_6A50		;6a40
	cp 01dh		;6a42   ; PF: 29?
	jr z,L_6A4B		;6a44
	call ficha_exacta		;6a46   ; La de esa misma casilla
	jr L_6A53		;6a49
L_6A4B:
	call ficha_anterior		;6a4b   ; La casilla mas alta de las que van antes
	jr L_6A53		;6a4e
L_6A50:
	call ficha_siguiente		;6a50   ; La casilla mas baja de las que van despues
L_6A53:
	ld a,d			;6a53
	or e			;6a54   ; DE = 0?
	jr z,L_6A93		;6a55
	ld l,e			;6a57
	ld h,d			;6a58
	ld bc,0ffffh		;6a59
	xor a			;6a5c
	sbc hl,bc		;6a5d   ; compara HL con BC
	jr z,L_6A93		;6a5f
	xor a			;6a61
	ld (0c01dh),a		;6a62   ; PY, byte alto
	ld a,d			;6a65
	ld (0c01ch),a		;6a66   ; PY: fila del cursor de los ajustes
	xor a			;6a69
	ld (0c018h),a		;6a6a   ; PX, byte alto
	ld a,e			;6a6d
	ld (0c017h),a		;6a6e   ; PX: columna del cursor de los ajustes
	xor a			;6a71
	ld (0c013h),a		;6a72   ; PF, byte alto
	xor a			;6a75
	ld (0c012h),a		;6a76   ; PF: el cursor de los ajustes, 0 en un punto, 1 en una estacion
	ld hl,(0c87bh)		;6a79   ; primer puntero
	ld bc,07600h		;6a7c   ; 0x7600, el final de las fichas
	xor a			;6a7f
	sbc hl,bc		;6a80   ; compara HL con BC
	jr c,L_6A9A		;6a82
	ld hl,0c012h		;6a84   ; PF: el cursor de los ajustes, 0 en un punto, 1 en una estacion
	inc (hl)			;6a87
	ld hl,(0c87bh)		;6a88   ; primer puntero
	ld bc,079ffh		;6a8b   ; 0x79FF, el final de las fichas
	xor a			;6a8e
	sbc hl,bc		;6a8f   ; compara HL con BC
	jr c,L_6A9A		;6a91
L_6A93:
	ld a,(0c012h)		;6a93   ; no hay: 255 o 254
	cpl			;6a96
	ld (0c012h),a		;6a97   ; PF: el cursor de los ajustes, 0 en un punto, 1 en una estacion
L_6A9A:
	ret			;6a9a
ficha_anterior:		; La casilla mas alta de las que van antes
	ld d,000h		;6a9b
	ld e,000h		;6a9d
	ld bc,(0c87fh)		;6a9f   ; tercer puntero
	ld (062b1h),bc		;6aa3   ; la casilla del cursor
	ld bc,(0c87bh)		;6aa7   ; primer puntero
	ld (062b3h),bc		;6aab   ; la mejor ficha
	ld (062b5h),de		;6aaf   ; la mejor casilla
L_6AB3:
	ld hl,(0c87bh)		;6ab3   ; primer puntero
	inc hl			;6ab6
	ld e,(hl)			;6ab7
	dec hl			;6ab8
	ld d,(hl)			;6ab9
	ld bc,(062b1h)		;6aba   ; la casilla del cursor
	ld l,e			;6abe
	ld h,d			;6abf
	xor a			;6ac0
	sbc hl,bc		;6ac1   ; compara DE con BC
	jr nc,L_6ADE		;6ac3
	ld bc,(062b5h)		;6ac5   ; la mejor casilla
	ld l,e			;6ac9
	ld h,d			;6aca
	xor a			;6acb
	sbc hl,bc		;6acc   ; compara DE con BC
	jr c,L_6ADE		;6ace
	jr z,L_6ADE		;6ad0
	ld (062b5h),de		;6ad2   ; la mejor casilla
	ld bc,(0c87bh)		;6ad6   ; primer puntero
	ld (062b3h),bc		;6ada   ; la mejor ficha
L_6ADE:
	ld hl,(0c87bh)		;6ade   ; primer puntero
	ld bc,00010h		;6ae1   ; la ficha siguiente
	add hl,bc			;6ae4
	ld (0c87bh),hl		;6ae5   ; primer puntero
	ld bc,07600h		;6ae8   ; 0x7600, el final de las fichas
	xor a			;6aeb
	sbc hl,bc		;6aec   ; compara HL con BC
	jr c,L_6AB3		;6aee
	jr z,L_6AB3		;6af0
	ld hl,(0c87bh)		;6af2   ; primer puntero
	ld bc,079ffh		;6af5   ; 0x79FF, el final de las fichas
	xor a			;6af8
	sbc hl,bc		;6af9   ; compara HL con BC
	jr c,L_6AB3		;6afb
	ld de,(062b5h)		;6afd   ; la mejor casilla
	ld bc,(062b3h)		;6b01   ; la mejor ficha
	ld (0c87bh),bc		;6b05   ; primer puntero
	ld bc,(062b1h)		;6b09   ; la casilla del cursor
	ld (0c87fh),bc		;6b0d   ; tercer puntero
	ret			;6b11
ficha_siguiente:		; La casilla mas baja de las que van despues
	ld de,0ffffh		;6b12
	ld bc,(0c87fh)		;6b15   ; tercer puntero
	ld (062b1h),bc		;6b19   ; la casilla del cursor
	ld bc,(0c87bh)		;6b1d   ; primer puntero
	ld (062b3h),bc		;6b21   ; la mejor ficha
	ld (062b5h),de		;6b25   ; la mejor casilla
L_6B29:
	ld hl,(0c87bh)		;6b29   ; primer puntero
	inc hl			;6b2c
	ld e,(hl)			;6b2d
	dec hl			;6b2e
	ld d,(hl)			;6b2f
	ld bc,(062b1h)		;6b30   ; la casilla del cursor
	ld l,e			;6b34
	ld h,d			;6b35
	xor a			;6b36
	sbc hl,bc		;6b37   ; compara DE con BC
	jr c,L_6B54		;6b39
	jr z,L_6B54		;6b3b
	ld bc,(062b5h)		;6b3d   ; la mejor casilla
	ld l,e			;6b41
	ld h,d			;6b42
	xor a			;6b43
	sbc hl,bc		;6b44   ; compara DE con BC
	jr nc,L_6B54		;6b46
	ld (062b5h),de		;6b48   ; la mejor casilla
	ld bc,(0c87bh)		;6b4c   ; primer puntero
	ld (062b3h),bc		;6b50   ; la mejor ficha
L_6B54:
	ld hl,(0c87bh)		;6b54   ; primer puntero
	ld bc,00010h		;6b57   ; la ficha siguiente
	add hl,bc			;6b5a
	ld (0c87bh),hl		;6b5b   ; primer puntero
	ld bc,07600h		;6b5e   ; 0x7600, el final de las fichas
	xor a			;6b61
	sbc hl,bc		;6b62   ; compara HL con BC
	jr c,L_6B29		;6b64
	jr z,L_6B29		;6b66
	ld hl,(0c87bh)		;6b68   ; primer puntero
	ld bc,079ffh		;6b6b   ; 0x79FF, el final de las fichas
	xor a			;6b6e
	sbc hl,bc		;6b6f   ; compara HL con BC
	jr c,L_6B29		;6b71
	ld de,(062b5h)		;6b73   ; la mejor casilla
	ld bc,(062b3h)		;6b77   ; la mejor ficha
	ld (0c87bh),bc		;6b7b   ; primer puntero
	ld bc,(062b1h)		;6b7f   ; la casilla del cursor
	ld (0c87fh),bc		;6b83   ; tercer puntero
	ret			;6b87
ficha_exacta:		; La de esa misma casilla
	ld de,(0c87fh)		;6b88   ; tercer puntero
	ld a,d			;6b8c
	ld d,e			;6b8d
	ld e,a			;6b8e
L_6B8F:
	ld hl,(0c87bh)		;6b8f   ; primer puntero
	ld c,(hl)			;6b92   ; BC = la palabra de ahi
	inc hl			;6b93
	ld b,(hl)			;6b94
	ld l,e			;6b95
	ld h,d			;6b96
	xor a			;6b97
	sbc hl,bc		;6b98   ; compara DE con BC
	jr z,L_6BBB		;6b9a
	ld hl,(0c87bh)		;6b9c   ; primer puntero
	ld bc,00010h		;6b9f   ; la ficha siguiente
	add hl,bc			;6ba2
	ld (0c87bh),hl		;6ba3   ; primer puntero
	ld bc,07600h		;6ba6   ; 0x7600, el final de las fichas
	xor a			;6ba9
	sbc hl,bc		;6baa   ; compara HL con BC
	jr c,L_6B8F		;6bac
	jr z,L_6B8F		;6bae
	ld hl,(0c87bh)		;6bb0   ; primer puntero
	ld bc,079ffh		;6bb3   ; 0x79FF, el final de las fichas
	xor a			;6bb6
	sbc hl,bc		;6bb7   ; compara HL con BC
	jr c,L_6B8F		;6bb9
L_6BBB:
	ld a,d			;6bbb
	ld d,e			;6bbc
	ld e,a			;6bbd
	ret			;6bbe
cuenta_fichas:		; NP y NS: puntos y estaciones que hay
	ld bc,06e00h		;6bbf
	ld (0c87bh),bc		;6bc2   ; primer puntero
	ld bc,075ffh		;6bc6
	ld (0c87fh),bc		;6bc9   ; tercer puntero
	call cuenta_tramo		;6bcd   ; Cuantas fichas de 16 bytes no estan vacias
	ld bc,(0c87fh)		;6bd0   ; tercer puntero
	ld (0c12fh),bc		;6bd4   ; NP: puntos
	ld bc,07600h		;6bd8
	ld (0c87bh),bc		;6bdb   ; primer puntero
	ld bc,079ffh		;6bdf
	ld (0c87fh),bc		;6be2   ; tercer puntero
	call cuenta_tramo		;6be6   ; Cuantas fichas de 16 bytes no estan vacias
	ld bc,(0c87fh)		;6be9   ; tercer puntero
	ld (0c134h),bc		;6bed   ; NS: estaciones
	ret			;6bf1
cuenta_tramo:		; Cuantas fichas de 16 bytes no estan vacias
	ld bc,(0c87fh)		;6bf2   ; tercer puntero
	ld (062b7h),bc		;6bf6   ; la ultima ficha
	ld bc,00000h		;6bfa
	ld (0c87fh),bc		;6bfd   ; tercer puntero
L_6C01:
	ld hl,(0c87bh)		;6c01   ; primer puntero
	ld e,(hl)			;6c04   ; DE = la palabra de ahi
	inc hl			;6c05
	ld d,(hl)			;6c06
	ld a,d			;6c07
	or e			;6c08   ; DE = 0?
	jr z,L_6C12		;6c09
	ld hl,(0c87fh)		;6c0b   ; tercer puntero
	inc hl			;6c0e
	ld (0c87fh),hl		;6c0f   ; tercer puntero
L_6C12:
	ld hl,(0c87bh)		;6c12   ; primer puntero
	ld bc,00010h		;6c15   ; la ficha siguiente
	add hl,bc			;6c18
	ld (0c87bh),hl		;6c19   ; primer puntero
	ld bc,(062b7h)		;6c1c   ; la ultima ficha
	ld hl,(0c87bh)		;6c20   ; primer puntero
	xor a			;6c23
	sbc hl,bc		;6c24   ; compara HL con BC
	jr c,L_6C01		;6c26
	ld bc,(062b7h)		;6c28   ; la ultima ficha
	ld (0c87bh),bc		;6c2c   ; primer puntero
	ret			;6c30

; ----------------------------------------------------------------------
; DATOS relleno_3E00: Relleno: lo que habia en la memoria al grabar la ROM
;   0x6c31..0x6e00  (463 bytes)
DATA_relleno_3E00:
	defb 0f5h,0bfh,0fdh,0ebh,0ffh,0ffh,0f1h,009h,050h,00ch,010h,00bh,0c0h,02eh,001h,0dfh	; 6c31  ........P.......
	defb 0fbh,0ffh,0ffh,0ffh,0feh,0ffh,0fdh,000h,096h,047h,011h,005h,0c2h,00fh,040h,0dfh	; 6c41  .........G....@.
	defb 0feh,0ffh,0f7h,07fh,0f7h,07fh,0d1h,009h,0f0h,083h,090h,004h,0f0h,02dh,061h,0d7h	; 6c51  .............-a.
	defb 0feh,0ffh,0bfh,05fh,0ffh,06fh,0feh,002h,0f0h,000h,060h,08ah,080h,00bh,000h,0ffh	; 6c61  ..._.o....`.....
	defb 0fdh,0ffh,0ffh,0cfh,0f7h,0dfh,0f9h,00dh,060h,02eh,010h,007h,056h,00dh,0c0h,0afh	; 6c71  ........`...V...
	defb 0ddh,0ffh,0ffh,0efh,0ffh,03fh,0f2h,002h,0e1h,009h,024h,00dh,090h,02fh,000h,09fh	; 6c81  .....?....$../..
	defb 0fdh,06fh,0d6h,0dfh,0fdh,0ffh,0fch,083h,060h,04ah,040h,080h,0c0h,006h,000h,0ffh	; 6c91  .o......`J@.....
	defb 077h,0ffh,0e6h,0a7h,0efh,00fh,07fh,010h,022h,0e8h,012h,004h,061h,06ah,070h,0ffh	; 6ca1  w......."...ajp.
	defb 0ddh,0dfh,07bh,0ffh,0fdh,0ffh,071h,003h,0d8h,047h,080h,006h,0f8h,00eh,000h,03fh	; 6cb1  ..{...q..G.....?
	defb 0f7h,0ffh,0feh,0ffh,0ffh,0feh,0aah,04eh,090h,00ah,0e0h,080h,012h,04eh,000h,0ffh	; 6cc1  .......N.....N..
	defb 0ffh,0bfh,0f6h,0dfh,0ffh,0ffh,0eah,00dh,010h,01dh,010h,086h,0c0h,01fh,000h,0bfh	; 6cd1  ................
	defb 0f7h,0ffh,0ffh,0efh,07fh,07fh,0e3h,000h,014h,02dh,0c0h,000h,0b0h,083h,000h,0dfh	; 6ce1  .........-......
	defb 0ffh,0ffh,075h,0fdh,0deh,0ffh,0fdh,028h,060h,009h,020h,088h,074h,04dh,030h,081h	; 6cf1  ..u....(`. .tM0.
	defb 0c4h,013h,000h,007h,0e4h,08bh,000h,07fh,0ffh,06fh,0ffh,06fh,0ffh,0ffh,0ffh,000h	; 6d01  .........o.o....
	defb 060h,00bh,000h,00ch,0f0h,048h,020h,05fh,0f7h,0dfh,0ffh,0ffh,0f5h,0ffh,0fch,089h	; 6d11  `....H _........
	defb 010h,0efh,000h,000h,0a0h,09ah,044h,06fh,0fch,0dfh,0f3h,0ffh,0ffh,07fh,0fbh,00ch	; 6d21  ......Do........
	defb 070h,0b7h,010h,002h,062h,04ch,0c2h,0dfh,0ffh,07fh,0fch,05fh,0ffh,07fh,0fbh,008h	; 6d31  p...bL....._....
	defb 034h,00dh,0a0h,00ch,049h,000h,0c0h,0dfh,0ffh,0ffh,0f3h,0efh,0f3h,07fh,0fbh,005h	; 6d41  4...I...........
	defb 015h,00bh,032h,002h,040h,003h,000h,04fh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,07ah,029h	; 6d51  ..2.@..O......z)
	defb 099h,06bh,030h,000h,0b0h,002h,000h,0dfh,0f5h,0ffh,0ffh,0ffh,0fah,0ffh,0fah,015h	; 6d61  .k0.............
	defb 050h,00bh,000h,000h,075h,025h,000h,0ffh,0fch,0ffh,0ffh,0cfh,0ffh,0ffh,0ffh,051h	; 6d71  P...u%.........Q
	defb 0d4h,003h,052h,009h,0cah,00dh,001h,0dfh,07fh,0ffh,0eah,09fh,0fbh,04fh,076h,0ach	; 6d81  ..R..........Ov.
	defb 020h,02fh,000h,02ch,031h,009h,080h,00fh,0ffh,05fh,0fbh,0dfh,0fdh,0ffh,0e0h,088h	; 6d91   /.,1...._......
	defb 064h,031h,060h,022h,0a0h,005h,000h,0feh,0fbh,0bfh,0fbh,0dfh,0dfh,0ffh,05ah,000h	; 6da1  d1`"..........Z.
	defb 000h,04ch,080h,000h,061h,0cbh,001h,0cfh,0ffh,0ffh,075h,0ffh,0ffh,0ffh,0ebh,003h	; 6db1  .L..a.....u.....
	defb 050h,003h,050h,081h,090h,019h,000h,0dfh,0ffh,05fh,0ffh,0ffh,0ffh,05fh,0f6h,000h	; 6dc1  P.P......_..._..
	defb 0d0h,02fh,000h,018h,098h,01ah,040h,0cfh,0f9h,0bfh,0fah,0bfh,0feh,0fdh,0fch,000h	; 6dd1  ./....@.........
	defb 0d0h,000h,010h,009h,092h,088h,082h,05fh,0ffh,0bfh,077h,0dfh,0f7h,0dfh,0feh,000h	; 6de1  ......._..w.....
	defb 042h,0a1h,000h,004h,004h,000h,080h,0ffh,0feh,0bfh,0ffh,0afh,0ffh,07fh,0fch	; 6df1  B..............

;#### TROZO b03
; ==========================================================================
; b03 - el resto del banco
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0b000


; ----------------------------------------------------------------------
; DATOS relleno_banco_3: Relleno: lo que habia en la memoria al grabar la ROM
;   0xb000..0xc000  (4096 bytes)
DATA_relleno_banco_3:
	defb 0ebh,0f2h,0ffh,0ffh,0dfh,0ffh,07fh,0feh,005h,0a0h,00ah,080h,008h,0b1h,088h,020h,03fh,0ffh,0dfh,0f7h,097h,0fch,0bfh,0fdh,02fh,0a0h,00eh,0a8h,006h,090h,007h,000h	; b000  ............... ?......./.......
	defb 0ffh,0fdh,0ffh,0fch,07dh,0ffh,03fh,0fch,000h,050h,02ch,070h,003h,070h,006h,058h,0efh,0f6h,0ffh,0f5h,01fh,0ffh,0efh,0f8h,004h,088h,088h,0e0h,009h,070h,04fh,098h	; b020  ....}.?..P,p.p.X.............pO.
	defb 0efh,0ffh,0dfh,0fdh,0bfh,0ffh,0ffh,0fbh,004h,0e7h,000h,010h,080h,0e1h,003h,022h,03bh,0f3h,0ffh,0f4h,0efh,0ffh,07fh,0d8h,08dh,090h,085h,071h,04ch,050h,007h,0c0h	; b040  ..............."...........qLP..
	defb 0ffh,0fbh,0dfh,0fdh,0bdh,0ffh,07fh,0f5h,005h,020h,082h,000h,001h,0e8h,0b4h,020h,0cfh,0fbh,0ffh,0f7h,0bfh,0f7h,0bfh,0f6h,001h,0c0h,006h,010h,084h,0d0h,04dh,050h	; b060  ......... ..... ..............MP
	defb 0bfh,0fbh,0bbh,0ffh,0ffh,0ffh,0ffh,0f2h,012h,0f0h,004h,020h,001h,050h,002h,040h,0bfh,0f9h,0ffh,0d6h,07fh,0fch,0bfh,0f9h,095h,0c4h,00ch,060h,002h,071h,00ch,008h	; b080  ........... .P.@...........`.q..
	defb 0adh,0ffh,07fh,0f6h,0ffh,0f8h,0afh,0f6h,024h,052h,001h,0a3h,008h,0a4h,085h,010h,0efh,0f7h,0bfh,0fdh,0ffh,0feh,0ffh,0f4h,041h,0e2h,06fh,020h,00eh,0d0h,00ch,020h	; b0a0  ........$R..............A.o ...
	defb 0afh,0fbh,0bfh,0dfh,0bfh,0ffh,0efh,0f9h,002h,0f0h,0cdh,044h,009h,0f0h,006h,0f0h,07fh,0fch,07fh,076h,06fh,0f7h,0efh,0fdh,085h,070h,00ch,010h,010h,030h,0cdh,0a0h	; b0c0  ...........D.......vo....p...0..
	defb 0efh,0f7h,06fh,0fbh,0ffh,0f9h,0dfh,0f8h,004h,010h,06bh,000h,005h,0a1h,02fh,070h,0dfh,0fbh,0ffh,0f3h,04fh,0ffh,0ffh,0fbh,067h,0c0h,08dh,080h,02ch,0f0h,0afh,000h	; b0e0  ..o.......k.../p....O...g...,...
	defb 01ch,0a0h,004h,010h,08fh,0b0h,0aah,0a0h,0efh,0f9h,0dfh,0feh,03fh,0ffh,0efh,0f1h,084h,0e0h,080h,080h,002h,0b0h,00eh,001h,0efh,0feh,05fh,0f5h,0ffh,0ffh,03fh,0f7h	; b100  ............?............._...?.
	defb 006h,010h,00fh,000h,004h,034h,009h,004h,07fh,0ffh,0ffh,0f9h,0bfh,0f7h,0ffh,0fch,084h,050h,04eh,080h,00fh,0f0h,010h,090h,0efh,0ffh,0bfh,0f9h,06fh,0f9h,0ffh,0dah	; b120  .....4...........PN.........o...
	defb 005h,092h,08ah,000h,090h,044h,08bh,030h,0ffh,0fbh,0ffh,0feh,07fh,0fdh,0bfh,0fdh,08dh,0e0h,036h,0b0h,00dh,0d0h,000h,000h,09fh,0f0h,04fh,0f6h,0bfh,0f8h,0efh,0fah	; b140  .....D.0..........6.......O.....
	defb 005h,0e0h,011h,080h,008h,012h,001h,040h,05fh,0ffh,09fh,0ffh,0ffh,0f6h,07fh,0fdh,00ch,090h,01eh,0b0h,006h,094h,005h,020h,0efh,0f9h,0dfh,0fdh,0efh,0fdh,0ffh,0feh	; b160  .......@_.............. ........
	defb 000h,072h,003h,092h,00ah,060h,088h,020h,0efh,0eeh,04fh,0fdh,03fh,0ffh,0ffh,0ffh,007h,048h,044h,034h,023h,0f4h,004h,020h,0cfh,0fah,0efh,0fah,0afh,0fbh,06fh,0ffh	; b180  .r...`. ..O.?....HD4#.. ......o.
	defb 000h,024h,068h,060h,014h,010h,006h,000h,0efh,0f3h,0ffh,0f6h,0ffh,0fbh,0dfh,0f8h,080h,036h,003h,040h,00bh,0e0h,0adh,010h,02fh,0f6h,0ffh,0ffh,0bfh,0feh,0cfh,0beh	; b1a0  .$h`.............6.@..../.......
	defb 046h,040h,043h,0d0h,006h,040h,03bh,088h,07fh,0feh,0ffh,0f6h,0dfh,0fdh,0efh,0f9h,009h,040h,002h,080h,009h,040h,00eh,010h,0efh,0ffh,0ffh,0fch,0bfh,0fah,08fh,0bch	; b1c0  F@C..@...........@...@..........
	defb 080h,052h,00ch,0b0h,004h,0f0h,04dh,040h,05fh,0f4h,0ffh,0f9h,0bfh,0f7h,0ebh,0ffh,004h,0b0h,010h,012h,025h,0b0h,01bh,000h,0abh,0bdh,07fh,0fdh,0bfh,0f2h,0ffh,0ffh	; b1e0  .R....M@_...........%...........
	defb 0efh,0ffh,0dfh,0fdh,0bfh,0f7h,0bfh,0f9h,000h,0b0h,053h,020h,00ch,010h,016h,000h,0afh,0f7h,03fh,0ffh,09fh,0ffh,0ffh,0f7h,000h,093h,00eh,000h,046h,042h,055h,020h	; b200  ..........S ......?.........FBU
	defb 0efh,0dfh,07fh,0f7h,0cfh,0ffh,0ffh,0f2h,001h,0a5h,0c7h,030h,00dh,0e5h,08ch,000h,07fh,0ffh,0ffh,0f9h,0ffh,07fh,0efh,0f7h,009h,0c0h,012h,042h,007h,070h,04ch,010h	; b220  ...........0...............B.pL.
	defb 0ffh,0fdh,0ffh,0f7h,0ffh,0fch,0ffh,0feh,001h,0ach,00bh,090h,085h,098h,00dh,091h,0ffh,0f7h,0ffh,0fbh,0bfh,0ffh,0dfh,0f7h,089h,090h,06fh,020h,006h,069h,001h,010h	; b240  ..........................o .i..
	defb 0efh,0ffh,0ffh,0fdh,09fh,0ffh,0bfh,0efh,001h,054h,021h,000h,08ah,0e0h,00bh,090h,0efh,0ffh,0ffh,0fdh,0ffh,0fdh,0ffh,0fah,085h,082h,00ah,081h,011h,0c0h,03ch,000h	; b260  .........T!...................<.
	defb 0dfh,0f4h,0ffh,0f9h,05fh,0ffh,0ffh,0f7h,00dh,0ach,003h,0a0h,005h,031h,006h,028h,07fh,0f7h,07fh,0ffh,0ffh,0ffh,03fh,0f6h,0c5h,0c8h,09dh,000h,007h,0a0h,00fh,070h	; b280  ...._........1.(......?........p
	defb 07fh,0fch,0efh,0efh,0efh,0f7h,0ffh,0fch,02dh,0f0h,00ch,0c1h,005h,09ah,08bh,040h,0bfh,0ffh,0ffh,0f9h,0bfh,0ffh,0ffh,073h,081h,072h,02fh,0c1h,024h,050h,08fh,000h	; b2a0  ........-......@.......s.r/.$P..
	defb 0ffh,0ffh,0ffh,0f4h,0ffh,0feh,0efh,0f8h,001h,0f1h,002h,010h,001h,05ch,0a4h,000h,0afh,0ffh,0ffh,0fch,0afh,0ffh,0ffh,0f9h,008h,0e0h,003h,090h,009h,0c5h,0c3h,0a0h	; b2c0  .............\..................
	defb 0e7h,0fbh,05fh,0ffh,0ffh,0ffh,0ffh,0ffh,001h,0e4h,0cbh,000h,001h,072h,005h,000h,0ffh,0f7h,06fh,0f9h,0beh,0fdh,0ffh,0f7h,005h,0f1h,00eh,060h,040h,0a4h,00fh,028h	; b2e0  .._..........r....o........`@..(
	defb 001h,056h,06dh,051h,087h,028h,003h,090h,0efh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0eeh,023h,0d0h,0d5h,050h,085h,0f4h,042h,099h,00fh,0fdh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh	; b300  .VmQ.(..........#..P..B.........
	defb 005h,0dah,057h,088h,029h,0e0h,003h,090h,0bfh,0fdh,0bfh,0f5h,0ebh,0ffh,0ffh,0f3h,005h,0f1h,027h,078h,001h,070h,01bh,062h,0ffh,0fbh,0efh,0f7h,0efh,0ffh,0afh,07fh	; b320  ..W.).............'x.p.b........
	defb 005h,0a0h,008h,002h,00dh,0d3h,003h,000h,0efh,0ffh,0edh,0f8h,0ffh,0feh,0ffh,0e0h,002h,080h,00ch,050h,08fh,021h,085h,000h,07fh,0fbh,0ffh,0bdh,0ffh,0ffh,07fh,0fdh	; b340  ...................P.!..........
	defb 021h,038h,04eh,000h,0c3h,0f0h,0c4h,010h,0bfh,0ffh,0dfh,0f7h,0bfh,0ffh,0dfh,09fh,005h,051h,01dh,0a1h,001h,040h,02fh,000h,0fbh,0ffh,0dfh,0ffh,0bfh,0ffh,0ffh,0ffh	; b360  !8N..............Q...@/.........
	defb 085h,000h,006h,0a4h,011h,018h,012h,040h,0ffh,0fch,0efh,0f7h,0ffh,0feh,0ffh,0fbh,005h,094h,018h,012h,000h,0f0h,007h,000h,0cfh,0fbh,0bfh,0eeh,0efh,0fbh,0ffh,0f6h	; b380  .......@........................
	defb 022h,030h,007h,031h,006h,029h,01eh,0c0h,0ebh,0ffh,0bfh,0fdh,0ffh,0f7h,0ffh,0feh,001h,0b0h,00ah,030h,00eh,0f0h,01ch,040h,077h,0ffh,0ffh,07ah,07dh,0dbh,0ffh,0ffh	; b3a0  "0.1.).............0...@w..z}...
	defb 00ch,070h,00bh,014h,08ch,050h,00ch,040h,0ffh,0fbh,0ffh,0bfh,0ffh,0fdh,0ffh,0feh,004h,060h,09ah,014h,044h,0a4h,04fh,0c0h,0ffh,0ffh,07fh,0ffh,0fdh,0ffh,0efh,0f3h	; b3c0  .p...P.@.........`..D.O.........
	defb 004h,0f8h,09bh,080h,004h,00bh,002h,080h,0beh,0f1h,0ffh,0ffh,0ffh,0f7h,07fh,0feh,089h,048h,06eh,0a0h,027h,07eh,02ch,018h,0ffh,0f3h,0ffh,0fah,0bfh,0f7h,0dfh,0fbh	; b3e0  .................Hn.'~,.........
	defb 0afh,0fdh,0efh,0f5h,0ffh,0fah,0cfh,0f6h,000h,094h,002h,0a0h,088h,010h,009h,040h,08fh,0ebh,0efh,0f9h,07fh,0ffh,0bfh,0fch,006h,070h,001h,082h,000h,020h,001h,080h	; b400  ...............@.........p... ..
	defb 08fh,0f3h,06fh,0bah,0dfh,0fdh,0cfh,0f6h,002h,0b0h,010h,020h,004h,0f0h,000h,010h,07fh,0feh,09fh,0e4h,01fh,0f6h,0efh,0fbh,009h,0c0h,005h,004h,00dh,0a8h,057h,050h	; b420  ..o........ ..................WP
	defb 06fh,0f9h,0dfh,0f5h,09fh,0ffh,0ffh,0e4h,00eh,068h,008h,022h,00eh,0c4h,0a1h,020h,0bfh,0ffh,0ffh,0f0h,0ffh,0feh,07fh,0f8h,0a1h,094h,008h,0e0h,087h,0f0h,014h,010h	; b440  o........h."... ................
	defb 0bfh,0f7h,0ffh,0ffh,0ffh,0ffh,0efh,0feh,005h,0f8h,00eh,080h,00dh,0b0h,02fh,080h,0cfh,0fbh,07fh,0f0h,0efh,0ffh,0e7h,0feh,00ch,070h,00bh,028h,000h,072h,009h,040h	; b460  ............../..........p.(.r.@
	defb 0ffh,0f5h,05fh,0f3h,07fh,0ffh,03fh,0fah,001h,070h,003h,080h,001h,0d0h,042h,0c1h,0dfh,0ffh,07fh,0feh,0efh,0ffh,0dfh,0f8h,023h,030h,00eh,0c0h,040h,090h,084h,000h	; b480  .._...?..p....B.........#0..@...
	defb 03fh,0ffh,0bfh,0f1h,05fh,0fdh,06fh,0fbh,001h,0f0h,015h,050h,00bh,030h,006h,080h,04fh,0ffh,08fh,0f2h,047h,0feh,02fh,0f2h,041h,020h,001h,071h,00eh,0d0h,024h,054h	; b4a0  ?..._.o....P.0..O...G./.A .q..$T
	defb 0efh,0feh,0ffh,0f7h,0bfh,0ebh,02fh,0f7h,000h,050h,00fh,090h,00eh,060h,00ch,080h,0ffh,0ffh,0f7h,0fdh,0ffh,0fbh,07fh,0feh,001h,0e0h,062h,040h,045h,0e0h,04dh,004h	; b4c0  ....../..P...`............b@E.M.
	defb 0cfh,0ffh,0dfh,0fbh,00fh,0ffh,0ffh,0fah,00ch,0d2h,08ch,000h,008h,0d0h,0adh,000h,0dbh,0ffh,0ffh,0f9h,07fh,0fdh,0efh,0f7h,00bh,0d4h,08ch,040h,009h,0c0h,001h,000h	; b4e0  ...........................@....
	defb 008h,0d0h,00ah,091h,018h,0a0h,006h,010h,0efh,0fdh,0ffh,0d6h,06fh,0ffh,0ffh,0deh,01bh,0f0h,046h,020h,000h,078h,015h,024h,0ffh,0ffh,0ffh,0f1h,0dfh,0f1h,07eh,0bbh	; b500  ............o.....F .x.$......~.
	defb 000h,0f1h,020h,000h,008h,0e4h,00ah,070h,0dfh,0f9h,0ffh,0feh,06fh,0fbh,09fh,0fah,00fh,0f4h,018h,030h,002h,000h,050h,020h,09fh,0fch,077h,0ffh,07fh,0fdh,0efh,0f6h	; b520  .. ....p....o......0..P ..w.....
	defb 003h,030h,002h,080h,00ch,0c8h,00ah,090h,07fh,0f6h,07fh,0d1h,04fh,0fbh,0ffh,0fbh,00ch,090h,088h,0c0h,080h,0c0h,049h,024h,07fh,07eh,04fh,0fch,0dfh,0ffh,04fh,0feh	; b540  .0..........O.........I$.~O...O.
	defb 000h,050h,00ah,002h,009h,090h,00ch,020h,0afh,0ffh,09fh,0ffh,04fh,0feh,0dfh,0f5h,00bh,060h,020h,090h,010h,0c1h,056h,0c0h,08eh,0fch,0ffh,0feh,07fh,0f8h,06fh,0bfh	; b560  .P..... ....O....` ...V.......o.
	defb 007h,0f8h,0a5h,0a6h,025h,010h,001h,030h,0ffh,07ch,0bfh,07dh,0ffh,0fbh,0ebh,0f2h,04eh,060h,05eh,0f0h,008h,074h,00ch,000h,04fh,0fah,0ffh,0ffh,0ffh,0fah,09fh,0f6h	; b580  ....%..0.|.}....N`^..t..O.......
	defb 001h,0f0h,00ah,031h,005h,094h,00eh,000h,0a7h,0fdh,0ffh,0f9h,0dfh,0f7h,0efh,0f3h,00ch,0e4h,011h,050h,086h,070h,046h,052h,0ffh,0ffh,0ffh,0f9h,0bdh,0fbh,07fh,0ffh	; b5a0  ...1...............P.pFR........
	defb 083h,031h,054h,0c0h,003h,094h,008h,020h,0ffh,0ffh,0efh,0fbh,0cbh,0f3h,0ffh,0f6h,000h,0d4h,004h,000h,007h,0f2h,002h,070h,0ffh,0fbh,0cfh,0ffh,0efh,0ffh,04fh,0f7h	; b5c0  .1T.... ...............p......O.
	defb 060h,016h,04eh,0d0h,08ch,0a9h,004h,030h,0efh,0f3h,0cfh,0fch,09fh,0feh,0cfh,0ffh,002h,0b0h,005h,000h,08fh,090h,043h,044h,0ffh,0fbh,0ffh,0fdh,01fh,0ffh,0ffh,0ffh	; b5e0  `.N....0..............CD........
	defb 06fh,0ffh,0ffh,0b6h,02fh,0fdh,0fdh,0ffh,004h,050h,00bh,000h,002h,0b0h,046h,0f4h,0ffh,0fch,0ffh,0f6h,0ffh,0f8h,0ffh,0b0h,005h,091h,0cdh,020h,004h,031h,089h,030h	; b600  o.../....P....F............ .1.0
	defb 0dbh,0ffh,0ffh,0fbh,06fh,0ffh,0ffh,0feh,005h,0d0h,01ah,098h,000h,0a4h,085h,020h,06fh,0fdh,07fh,0fah,0ffh,0ffh,0bfh,0fbh,004h,030h,04dh,080h,081h,051h,00bh,0d0h	; b620  ....o.......... o........0M..Q..
	defb 05bh,0ffh,0dfh,0fbh,06fh,0ffh,06fh,0eeh,00bh,090h,04fh,000h,052h,0ach,087h,0c0h,09fh,0fah,06fh,0ffh,08fh,0feh,0ffh,0f5h,00ch,060h,009h,000h,063h,0e4h,094h,080h	; b640  [...o.o...O.R.....o......`..c...
	defb 07fh,077h,0ffh,07fh,0ffh,0feh,0ffh,0ech,000h,0f2h,099h,014h,008h,078h,087h,010h,0dfh,0ffh,0ffh,0fbh,0ffh,0ffh,0ffh,0bch,00eh,040h,005h,020h,000h,050h,036h,080h	; b660  .w...........x...........@. .P6.
	defb 05dh,0fdh,0efh,0fdh,0afh,0feh,0ffh,0fah,003h,0d0h,0a9h,030h,005h,040h,01bh,060h,0ffh,0fdh,0ffh,0feh,0ffh,0fbh,0ffh,0ffh,009h,006h,006h,000h,001h,0a0h,04eh,020h	; b680  ]..........0.@.`..............N
	defb 0efh,0feh,0ffh,0b8h,0dfh,0ffh,0ffh,0fdh,006h,070h,00eh,004h,000h,0a0h,00dh,010h,0dfh,0f7h,0ffh,0f0h,0efh,0fbh,0cfh,0bbh,003h,010h,00fh,000h,002h,020h,087h,000h	; b6a0  .........p................... ..
	defb 06bh,0ffh,0dfh,0f7h,0ffh,0fdh,0f7h,0eah,003h,030h,0dfh,000h,00dh,011h,01ah,030h,02fh,0fdh,0ffh,0f6h,0ffh,0ffh,0ffh,0f1h,008h,058h,005h,040h,000h,0d0h,009h,080h	; b6c0  k........0.....0/........X.@....
	defb 07fh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fch,001h,052h,05dh,050h,088h,0c0h,00ah,000h,07fh,0ffh,0ffh,0ffh,09fh,0f1h,0ffh,0beh,003h,006h,017h,0a0h,048h,0c0h,00bh,000h	; b6e0  .........R]P................H...
	defb 00ch,0b0h,04dh,010h,006h,030h,006h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0f7h,001h,030h,00ah,000h,048h,0f8h,007h,042h,0ffh,0f2h,0f5h,0f7h,0cfh,0fdh,0dfh,0fah	; b700  ..M..0...........0..H..B........
	defb 00eh,0a2h,030h,010h,000h,0a0h,00dh,000h,0ffh,0feh,0ffh,0dfh,0efh,0ffh,0dfh,0eeh,005h,0f0h,03ch,040h,0a8h,004h,003h,024h,07fh,0fbh,0ffh,0f2h,07fh,0ffh,0dfh,0f7h	; b720  ..0...............<@...$........
	defb 002h,0f2h,02dh,020h,083h,0f4h,09bh,090h,0ffh,0ffh,0ffh,0f1h,0fdh,0dfh,09fh,0fdh,000h,0f4h,00eh,0c0h,08dh,046h,001h,000h,07fh,0feh,0ffh,0fah,0cfh,0fch,0ffh,0f9h	; b740  ..- .................F..........
	defb 002h,044h,080h,024h,001h,0b0h,002h,080h,0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,07fh,0b7h,001h,031h,086h,000h,000h,0d7h,09bh,018h,0fbh,0ffh,0e7h,0fbh,05fh,0edh,0ffh,0feh	; b760  .D.$.............1.........._...
	defb 001h,0e1h,02bh,0a0h,008h,050h,08fh,000h,09fh,0ffh,0ffh,073h,0efh,0fdh,0ffh,055h,002h,05ch,00ah,000h,004h,0b4h,003h,000h,0dfh,07fh,0bfh,0feh,0dfh,0ffh,0ffh,0feh	; b780  ..+..P.....s...U.\..............
	defb 008h,0a0h,015h,012h,016h,060h,027h,000h,0efh,0f7h,0ffh,0b9h,03dh,0fbh,0efh,0f1h,006h,0a3h,013h,044h,008h,070h,00dh,010h,0ffh,0ffh,0ffh,0fbh,0efh,0ffh,0ffh,0feh	; b7a0  .....`'.....=......D.p..........
	defb 00ah,03ah,02fh,020h,00ch,0aah,00eh,010h,07fh,0ffh,0ffh,0f3h,0ffh,0feh,0bbh,0f1h,058h,0a0h,06bh,012h,020h,010h,015h,000h,0dfh,0ffh,0ffh,0fdh,0dch,0f9h,0ffh,092h	; b7c0  .:/ ............X.k. ...........
	defb 00ah,0f2h,00fh,090h,00fh,01ch,08dh,022h,0ffh,0fdh,0ffh,0f7h,02fh,0fbh,0ffh,0bfh,020h,0dbh,0b5h,020h,048h,019h,0a7h,010h,0efh,0fah,06fh,0fbh,07fh,0ffh,0efh,0beh	; b7e0  ......."..../... .. H.....o.....
	defb 04eh,0ffh,07bh,0dfh,0ffh,0feh,0ffh,0ffh,027h,0d1h,088h,0e8h,007h,0e8h,00eh,060h,0efh,0fbh,06fh,0f9h,06fh,0f7h,0dfh,0f3h,00dh,0d0h,019h,000h,025h,0e0h,002h,088h	; b800  N.{.....'......`..o.o.......%...
	defb 0bfh,0ffh,0ffh,0fbh,07dh,0f7h,0efh,0f9h,005h,052h,01fh,0b0h,006h,014h,025h,020h,0ffh,0fbh,0ebh,0edh,0afh,0ffh,0ffh,0fbh,00dh,0ech,006h,084h,00fh,040h,005h,000h	; b820  ....}....R....% .............@..
	defb 0cfh,0ffh,03fh,0fah,0ffh,0fbh,0ceh,0fdh,006h,0f0h,046h,000h,045h,090h,045h,014h,0efh,0fbh,0dfh,0feh,0afh,0f7h,0ffh,0f8h,0a1h,0a0h,082h,069h,0ach,042h,00fh,010h	; b840  ..?.......F.E.E............i.B..
	defb 0bdh,0feh,0ffh,0fdh,0bfh,07bh,0cfh,0fch,004h,0d0h,00fh,0f1h,043h,0f4h,04fh,0b0h,0efh,0fch,0bfh,0f3h,06fh,0f2h,0fbh,0fah,005h,0d0h,00ah,024h,001h,090h,005h,010h	; b860  .....{......C.O.....o......$....
	defb 0ffh,0ffh,03fh,0fch,097h,0ffh,0efh,0feh,005h,031h,062h,020h,007h,042h,02fh,000h,0efh,0f3h,0dfh,0f5h,0dfh,0f7h,0dfh,079h,062h,0f0h,008h,080h,08bh,030h,01eh,080h	; b880  ..?......1b .B/........yb....0..
	defb 0bfh,0feh,01fh,0b7h,09fh,0feh,0f7h,07bh,004h,038h,0afh,080h,002h,07ch,09bh,008h,0ffh,0ffh,0ffh,0f7h,07fh,0ffh,09fh,0f8h,087h,0e0h,00dh,030h,006h,0f0h,001h,000h	; b8a0  .......{.8...|.............0....
	defb 0ffh,0fbh,0ffh,0f5h,0ffh,0f4h,06fh,0fbh,00dh,0f2h,00bh,0e3h,001h,0e4h,00fh,018h,0ffh,0f9h,0bfh,0fch,0ffh,0ffh,09fh,0fdh,025h,060h,007h,0b0h,005h,091h,07eh,0a0h	; b8c0  ......o.................%`....~.
	defb 0dfh,0ffh,09fh,0ffh,06fh,0f5h,0bfh,0f8h,00ch,000h,049h,0a0h,001h,0fah,00bh,032h,07fh,0fbh,0bfh,0ffh,03fh,0ffh,0cfh,0e6h,000h,020h,00ch,0f1h,003h,070h,007h,000h	; b8e0  ....o.....I....2....?.... ...p..
	defb 000h,023h,000h,000h,0e9h,016h,0d8h,000h,0bfh,0feh,0ffh,0fbh,0bfh,0f6h,0ffh,0f1h,004h,0a0h,008h,080h,001h,061h,025h,080h,0afh,0eeh,0cfh,0f6h,0cfh,0feh,0efh,0f4h	; b900  .#...................a%.........
	defb 005h,0fah,008h,030h,009h,0a8h,083h,024h,0afh,0ffh,07eh,0fdh,04fh,0f7h,0ffh,0fch,00fh,014h,00fh,0e6h,087h,03ah,00dh,080h,0ffh,0f5h,01fh,0fdh,0ffh,0ffh,0ffh,0fah	; b920  ...0...$..~.O........:..........
	defb 004h,070h,008h,0e1h,005h,050h,007h,010h,0ffh,0feh,0ffh,0b5h,0dfh,0fbh,07fh,0ffh,0a1h,05ch,00ch,082h,00ch,0f0h,029h,004h,09fh,0f7h,0ffh,0f5h,0ffh,0ffh,077h,0f3h	; b940  .p...P...........\....).......w.
	defb 005h,05ch,007h,000h,004h,0e0h,08eh,048h,05fh,0f7h,0fdh,0f7h,01fh,0f8h,0dfh,0feh,005h,050h,00bh,000h,084h,051h,005h,048h,0ffh,0f9h,09fh,0f7h,0efh,0ffh,0bfh,0fbh	; b960  .\.....H_........P...Q.H........
	defb 080h,022h,054h,006h,000h,002h,00ah,005h,07fh,0ffh,0dfh,0fbh,05fh,0feh,09fh,0feh,01dh,014h,00fh,034h,007h,0f1h,006h,000h,07eh,0f3h,0ffh,0f5h,07fh,0feh,0dfh,0f8h	; b980  ."T........._......4....~.......
	defb 095h,0d0h,012h,090h,044h,0f0h,02eh,050h,06fh,0fdh,0dfh,0fbh,0bfh,0feh,05fh,0f6h,001h,060h,00fh,060h,007h,070h,009h,040h,0efh,0ffh,03fh,0ffh,0dfh,0ffh,09fh,0fbh	; b9a0  ....D..Po....._..`.`.p.@..?.....
	defb 08dh,084h,017h,060h,007h,070h,00eh,000h,0ffh,0feh,07fh,0f7h,0afh,0fbh,06fh,0f9h,00ch,0e4h,023h,0c0h,005h,0e2h,00fh,000h,0efh,0feh,09fh,0e0h,06fh,0f4h,07fh,07ch	; b9c0  ...`.p........o...#.........o..|
	defb 084h,020h,090h,080h,00fh,0c0h,00ah,0f2h,03fh,0f7h,0ffh,0ffh,07fh,0fbh,03fh,0ffh,007h,0e0h,0deh,080h,00dh,03ch,00bh,000h,0ffh,0fdh,0ffh,0beh,0ffh,0f0h,0cfh,0fdh	; b9e0  . ......?.....?......<..........
	defb 0efh,0fdh,0b7h,0ffh,0efh,07fh,07fh,0f9h,025h,068h,00eh,080h,005h,0c1h,002h,000h,0bfh,0f9h,077h,0fch,0ffh,0fdh,07fh,0fdh,005h,0f1h,00dh,002h,028h,041h,014h,080h	; ba00  ........%h........w.........(A..
	defb 0bdh,0feh,0f7h,0f9h,0ffh,0f5h,0ffh,0dch,004h,056h,006h,0a0h,087h,0f0h,00ah,050h,0ffh,0fbh,0bfh,0ffh,0beh,0fbh,07fh,0fdh,005h,0e4h,00bh,0ach,00dh,050h,009h,000h	; ba20  .........V.....P.............P..
	defb 0dfh,0fbh,0ffh,0ffh,0afh,0ffh,0bfh,0f1h,009h,010h,00eh,020h,010h,0f9h,044h,082h,0bdh,0feh,0ffh,0ffh,07fh,0feh,0ffh,0ffh,00dh,040h,006h,030h,02dh,070h,033h,080h	; ba40  ........... ..D..........@.0-p3.
	defb 0efh,0f5h,0ffh,0dfh,0bfh,0ffh,0efh,0ebh,005h,070h,08eh,040h,005h,092h,01eh,0e0h,02fh,0f2h,0eeh,0f7h,0efh,0f7h,0efh,0feh,041h,0d0h,02dh,000h,007h,084h,00fh,000h	; ba60  .........p.@..../.......A.-.....
	defb 0ffh,0fah,0dfh,0feh,0ffh,07fh,0ffh,0fbh,001h,0b8h,00bh,040h,005h,088h,005h,000h,04fh,0ffh,0dfh,0fdh,0ffh,0bdh,0ffh,0f7h,005h,0f0h,003h,040h,007h,0a0h,005h,002h	; ba80  ...........@....O..........@....
	defb 0bfh,0ffh,0dfh,0ffh,0ffh,0fdh,09fh,0fch,008h,071h,00eh,000h,003h,061h,045h,020h,0bfh,0ffh,0bfh,0f7h,0edh,0f3h,07fh,0f7h,009h,070h,012h,040h,005h,0d0h,003h,020h	; baa0  .........q...aE .........p.@...
	defb 0ffh,0feh,07fh,0ffh,0ffh,0ffh,0dfh,0ffh,004h,0e0h,00eh,0e4h,004h,0c2h,002h,090h,0efh,0f1h,0efh,0f5h,08fh,0f6h,0efh,0f3h,008h,0f1h,08bh,000h,007h,040h,00ch,000h	; bac0  .............................@..
	defb 0ffh,0f7h,0dfh,0fdh,0ffh,0fbh,0ffh,0ffh,009h,040h,05ah,024h,004h,000h,005h,0a0h,0bfh,0feh,07fh,0ffh,0efh,0ffh,0f7h,0fbh,000h,0c2h,022h,000h,048h,040h,002h,060h	; bae0  .........@Z$..............".H@.`
	defb 000h,094h,00dh,080h,005h,0d0h,00fh,040h,0bfh,0f7h,0ffh,0f9h,0ddh,0f6h,0ffh,0f7h,029h,060h,099h,084h,09ch,070h,000h,030h,0ffh,0ffh,0ffh,0f3h,0cfh,0deh,0aeh,0ffh	; bb00  .......@........)`...p.0........
	defb 00bh,0b3h,00dh,090h,058h,0e0h,007h,060h,0afh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0f2h,008h,0e2h,02ah,0a0h,00ch,0c0h,005h,0a0h,03fh,0f7h,09fh,0f5h,0bfh,0ffh,0ffh,0fch	; bb20  ....X..`..........*.....?.......
	defb 00dh,060h,019h,010h,007h,0c1h,01dh,010h,0ffh,0fah,07fh,0fbh,06fh,0ffh,0ffh,0efh,08fh,060h,00ch,0e2h,002h,020h,002h,008h,0efh,0ffh,0ffh,0ffh,0dfh,0f7h,0ffh,0fah	; bb40  .`..........o....`... ..........
	defb 00dh,0e0h,002h,0c0h,023h,0b0h,019h,000h,0efh,0ffh,0ffh,0ffh,0bfh,0f3h,0fbh,0f7h,007h,079h,00eh,0c0h,004h,0b0h,00fh,081h,057h,0f7h,03fh,0bfh,0ffh,0fdh,0dfh,0fbh	; bb60  ....#............y......W.?.....
	defb 012h,0c0h,002h,008h,000h,042h,040h,000h,0efh,0ffh,0ffh,0ffh,0dfh,0fdh,0dfh,077h,090h,040h,002h,000h,010h,000h,040h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh	; bb80  .....B@........w.@....@.........
	defb 00dh,000h,00bh,020h,045h,040h,00ah,050h,0beh,0ffh,06fh,0ffh,0dfh,0f9h,0ffh,0fdh,001h,0f8h,028h,080h,002h,0a4h,012h,020h,0c7h,0feh,07fh,0feh,0cfh,0ffh,03fh,0e9h	; bba0  ... E@.P..o.......(.... ......?.
	defb 005h,090h,004h,021h,00ch,041h,003h,044h,02fh,0ffh,0efh,0ffh,0dfh,0ffh,0efh,0e7h,024h,000h,01fh,0d2h,014h,012h,00ch,030h,0ffh,0ffh,0feh,0feh,0ffh,0ffh,0ffh,0ffh	; bbc0  ...!.A.D/.......$......0........
	defb 010h,0b2h,00ah,000h,00bh,050h,001h,022h,05fh,0ffh,0ffh,0ffh,0bfh,0f7h,0dfh,0f0h,007h,061h,011h,080h,025h,050h,005h,000h,063h,02eh,0d0h,07ah,0d8h,082h,066h,0adh	; bbe0  .....P."_........a..%P..c..z..f.
	defb 0ffh,07fh,0ffh,0ffh,0ffh,0d7h,0fbh,07fh,020h,090h,044h,080h,001h,0c1h,029h,0b0h,04fh,0f7h,0ffh,0f3h,07fh,0f6h,0dfh,0f8h,004h,060h,01dh,090h,00bh,020h,00eh,080h	; bc00  ........ .D...).O........`... ..
	defb 0cfh,0b3h,0ffh,072h,0dfh,0f6h,09fh,0feh,00ch,0a1h,018h,020h,000h,0b2h,086h,040h,0ffh,0ffh,08fh,0feh,05fh,0feh,02fh,0eah,006h,050h,026h,083h,002h,03ah,014h,040h	; bc20  ...r....... ...@...._./..P&..:.@
	defb 0ffh,0feh,0ffh,0feh,0dfh,0f9h,0dfh,0fbh,004h,0c2h,04fh,020h,008h,0f8h,08eh,0a0h,0efh,0feh,05fh,0f5h,06fh,0f9h,0ffh,07ah,003h,070h,004h,0a0h,00ch,0b2h,053h,020h	; bc40  ..........O ......_.o..z.p....S
	defb 05fh,0fdh,07fh,0fch,0cfh,0f6h,0cfh,0fch,008h,0f0h,02dh,020h,004h,050h,00ah,000h,06fh,0f2h,0ffh,0b9h,02fh,0ffh,0afh,0f8h,008h,0f0h,00ah,010h,021h,0d0h,027h,080h	; bc60  _.........- .P..o.../.......!.'.
	defb 0cfh,0f3h,0bfh,0f7h,04fh,0f6h,0ffh,0fah,00eh,099h,00fh,0a8h,083h,0b0h,00fh,0a0h,0efh,0ffh,0ffh,0fbh,0cfh,0fbh,04fh,0feh,000h,0b0h,00fh,002h,006h,0d4h,00ch,000h	; bc80  ....O.................O.........
	defb 00fh,0f4h,03fh,0bbh,03fh,0fdh,0cfh,0feh,000h,0a8h,022h,018h,005h,070h,005h,050h,0ffh,0ffh,05dh,0fch,05fh,0ffh,0afh,0fbh,005h,0b8h,08bh,080h,088h,0d8h,002h,000h	; bca0  ..?.?....."..p.P..]._...........
	defb 0efh,0f3h,0ffh,0ffh,06fh,0ffh,0ffh,0b4h,009h,0f5h,00fh,020h,009h,0f4h,08bh,000h,03fh,0fdh,0dfh,0fbh,07fh,0f3h,0efh,0f8h,002h,094h,00bh,090h,000h,060h,08fh,010h	; bcc0  ....o...... ....?............`..
	defb 06fh,0ffh,0ffh,0fbh,07dh,0fdh,0efh,0f7h,008h,070h,00eh,040h,003h,070h,00bh,010h,0bfh,0f7h,0efh,0feh,0ffh,0fdh,06fh,0fah,008h,0f2h,06dh,000h,005h,094h,05fh,002h	; bce0  o...}....p.@.p........o...m..._.
	defb 018h,001h,040h,029h,00eh,001h,080h,000h,0ffh,0f7h,0bfh,0f7h,0dfh,0f6h,0dfh,0ffh,00ch,070h,00eh,0d4h,00bh,0f8h,01eh,010h,03fh,0f3h,0afh,0f3h,07fh,0f6h,0ffh,0f4h	; bd00  ..@).............p......?.......
	defb 002h,060h,047h,0c1h,00bh,0b0h,00fh,010h,0efh,0d7h,0dfh,0fdh,0efh,0fdh,0ffh,0f4h,00eh,080h,02eh,0a0h,006h,060h,00ah,080h,06fh,0f5h,09fh,0fdh,09bh,0f7h,0efh,0feh	; bd20  .`G..................`..o.......
	defb 042h,07dh,06ch,0e0h,00fh,0e1h,01fh,040h,0dfh,0ffh,0dfh,0b1h,07fh,0fdh,0afh,0f4h,082h,030h,013h,020h,00eh,0f8h,002h,000h,03fh,0ffh,0ffh,0f8h,0cfh,0f7h,0ffh,0bah	; bd40  B}l....@.........0. ....?.......
	defb 04ch,031h,00ch,070h,000h,0f0h,00eh,040h,0ffh,0f7h,0efh,0f7h,01dh,0ffh,0afh,0feh,003h,0e0h,087h,0c0h,001h,014h,005h,020h,07bh,0ffh,0ffh,0feh,0ffh,0f1h,0ffh,0ffh	; bd60  L1.p...@............... {.......
	defb 020h,0c0h,006h,016h,009h,080h,013h,080h,00fh,0ffh,0ffh,07ch,08fh,0ffh,09fh,0feh,023h,0b0h,02dh,000h,006h,0e2h,04fh,000h,02fh,0fch,03fh,07eh,0bfh,0ffh,03fh,0f0h	; bd80   ..........|....#.-...O./.?~..?.
	defb 041h,0e0h,01fh,050h,002h,0f0h,00fh,0a0h,04fh,0ffh,05fh,0fah,0dfh,0ffh,0dfh,0fdh,007h,0f8h,01fh,080h,000h,030h,00fh,020h,07fh,0feh,0dfh,0feh,0efh,0fdh,0efh,0feh	; bda0  A..P....O._..........0. ........
	defb 005h,0f0h,00ch,0d0h,000h,0b2h,005h,004h,0afh,0f9h,09fh,0fbh,06eh,0fah,0ffh,0f3h,020h,0e0h,00eh,060h,015h,0b0h,00ah,010h,02fh,0feh,0cfh,0fch,0ffh,0ffh,07fh,0f4h	; bdc0  ............n... ..`..../.......
	defb 005h,0d0h,00eh,080h,00dh,0f0h,019h,020h,0dfh,0feh,0ffh,0fbh,0ffh,0efh,07fh,0ffh,000h,0e1h,00ch,0b0h,00ch,0d0h,005h,088h,0cfh,0feh,0cfh,0feh,04fh,0ffh,0afh,0ffh	; bde0  ....... ....................O...
	defb 0dbh,0ffh,0ffh,0f3h,07fh,0fdh,0ffh,0e4h,002h,040h,003h,010h,002h,000h,007h,080h,0ffh,0f6h,0ffh,0f2h,0dfh,0ffh,0ffh,0f7h,00fh,070h,00ch,000h,009h,070h,014h,010h	; be00  .........@...............p...p..
	defb 09fh,0ffh,0ffh,0f9h,0cfh,0ffh,0ffh,0f2h,00ah,070h,01ch,0c0h,006h,040h,06eh,020h,0dfh,0fdh,09fh,0f0h,0ffh,0f7h,0bfh,0fdh,012h,088h,009h,010h,003h,0a0h,065h,090h	; be20  .........p...@n ..............e.
	defb 09fh,0f6h,05fh,075h,00fh,0feh,0ffh,0ebh,00ah,062h,007h,080h,00ah,000h,00fh,010h,0dfh,0ffh,0ffh,0f4h,07fh,0ffh,0ffh,0f1h,008h,030h,00eh,050h,00eh,090h,00fh,010h	; be40  .._u.....b...............0.P....
	defb 07fh,0feh,03fh,0ddh,0dfh,0f5h,09fh,0ech,004h,030h,082h,090h,001h,0c8h,008h,081h,09fh,0f6h,0bfh,0ffh,09fh,0ffh,0dfh,0ffh,001h,09ah,001h,0d0h,00eh,060h,056h,002h	; be60  ..?......0...................`V.
	defb 087h,0e7h,0dfh,0ffh,0cfh,0fdh,0bfh,0ffh,002h,050h,088h,0a0h,008h,0a0h,016h,020h,0ffh,0f5h,0dfh,0fdh,0ffh,0feh,0dfh,0fah,00ch,090h,006h,010h,003h,070h,040h,048h	; be80  .........P..... .............p@H
	defb 08fh,0f9h,0efh,0f7h,0bdh,0feh,03fh,0bdh,004h,050h,000h,004h,00ch,010h,00dh,030h,0dfh,0feh,0ffh,0f7h,07fh,0fah,0cfh,0fah,002h,091h,00dh,013h,005h,030h,007h,000h	; bea0  ......?..P.....0.............0..
	defb 05fh,0ffh,0ffh,0fbh,03fh,0f7h,0ffh,077h,001h,0b0h,00bh,020h,003h,0a0h,00ah,060h,04fh,0dfh,0bfh,0f5h,0afh,0ffh,0efh,0fbh,000h,030h,00bh,080h,00ah,0f0h,007h,041h	; bec0  _...?..w... ...`O........0.....A
	defb 0afh,0f3h,01fh,0fch,07fh,0ffh,0ffh,0f5h,00bh,0b8h,009h,020h,008h,0a0h,01dh,020h,02fh,0ffh,0cfh,0ffh,03fh,0fah,0efh,0fch,005h,0d0h,000h,080h,00ch,090h,000h,000h	; bee0  ........... ... /...?...........
	defb 040h,041h,005h,000h,001h,0d5h,007h,020h,06fh,0ffh,0ffh,0f6h,0ffh,0f7h,0bfh,0feh,000h,03ah,003h,010h,00dh,040h,008h,010h,0ffh,0fah,0ffh,0f6h,0afh,0fch,0efh,0f9h	; bf00  @A..... o........:...@..........
	defb 002h,072h,041h,010h,000h,05ah,04dh,000h,04fh,0f7h,0ffh,0fdh,0bfh,0ffh,0efh,0fbh,050h,090h,006h,010h,008h,010h,003h,000h,07fh,0feh,0ffh,0dfh,06fh,0fdh,0dfh,0fbh	; bf20  .rA..ZM.O.......P...........o...
	defb 000h,0a1h,00fh,010h,000h,0bch,081h,0a0h,0efh,0ffh,0dfh,0ffh,07fh,0ffh,0efh,0f5h,001h,080h,00ch,040h,000h,0b0h,007h,088h,0dfh,0ffh,0dfh,0fbh,0efh,0ffh,05fh,0deh	; bf40  ...................@.........._.
	defb 003h,000h,025h,020h,001h,000h,083h,000h,05fh,0fch,0afh,0fdh,03fh,0feh,0beh,0fdh,000h,000h,00dh,0a4h,088h,051h,001h,000h,0bfh,0feh,0ffh,0fah,0ffh,0ffh,0ffh,0fdh	; bf60  ..% ...._...?........Q..........
	defb 020h,000h,009h,040h,000h,000h,050h,000h,0ffh,0fbh,0efh,0fdh,06fh,0ffh,07fh,0fdh,000h,008h,001h,045h,0c0h,040h,0a0h,000h,0ffh,0ffh,0dfh,0f7h,0fdh,0fdh,0ffh,0beh	; bf80   ..@..P.....o......E.@..........
	defb 008h,030h,047h,0c0h,001h,0f2h,01dh,000h,03fh,0f6h,0ffh,0f7h,0ffh,070h,0efh,0f6h,086h,0d1h,007h,001h,00ah,050h,007h,020h,0dfh,0fah,0dfh,0ffh,0cbh,0ffh,0ffh,06fh	; bfa0  .0G.....?....p.......P. .......o
	defb 000h,008h,01eh,000h,006h,080h,00ah,040h,0efh,0ffh,06fh,0fdh,0dfh,0fch,0afh,0b4h,080h,011h,00ch,034h,005h,090h,00dh,010h,0ffh,0ffh,0feh,0efh,0ffh,0ffh,0f7h,0f7h	; bfc0  .......@..o........4............
	defb 003h,058h,089h,040h,002h,050h,010h,010h,0afh,0feh,0bfh,0fdh,02eh,0ffh,0ffh,0ffh,006h,038h,007h,000h,005h,020h,00ch,000h,079h,0afh,0f9h,0d7h,0c8h,09dh,07dh,03fh	; bfe0  .X.@.P...........8... ..y.....}?
