; ==========================================================================
; Take the A Train - Artdink / Pony Canyon - MSX2 - MegaROM de 128 KB (ASCII 16 KB) con RAM con pila
; Banco 5
; ==========================================================================
; Los trozos de este banco, en el orden en que estan en la ROM. Cada uno se ensambla aparte, con su org:
;   b05       ROM 14000-17FFF, corre o se lee en 8000: banco 5

;#### TROZO b05
; ==========================================================================
; b05 - banco 5
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ======================================================================
; CODIGO 0x8000..0x8086  (134 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL TITULO =====
; ----------------------------------------------------------------------
L_8000:
	jp paleta		;8000   ; Los dieciseis colores del juego
v_titulo:		; Los dibujos del rotulo a la VRAM, el rotulo y las dos lineas de texto
	jp titulo		;8003   ; Los dibujos del rotulo a la VRAM, el rotulo y las dos lineas de texto
titulo:		; Los dibujos del rotulo a la VRAM, el rotulo y las dos lineas de texto
	ld a,001h		;8006   ; R#14 = 1: tapa los dibujos del mapa con los del rotulo
	out (099h),a		;8008
	ld a,08eh		;800a
	out (099h),a		;800c   ; R#14 = 1
	ld a,000h		;800e
	out (099h),a		;8010
	ld a,040h		;8012
	out (099h),a		;8014
	ld bc,01460h		;8016   ; 5216 bytes
	ld hl,0830bh		;8019
L_801C:
	ld a,(hl)			;801c
	out (098h),a		;801d   ; a la VRAM
	inc hl			;801f
	dec bc			;8020
	ld a,b			;8021
	or c			;8022
	jp nz,L_801C		;8023
	ld a,00bh		;8026   ; once filas
	ld (0c8f2h),a		;8028   ; filas que faltan
	ld de,00304h		;802b   ; columna 3, fila 4
	ld (0c8f0h),de		;802e   ; el sitio
	ld ix,081edh		;8032
	ld a,001h		;8036
	ld (0c8a4h),a		;8038   ; pagina de la VRAM
L_803B:
	ld de,(0c8f0h)		;803b   ; el sitio
	call situa_titulo		;803f   ; Columna D y fila E
	ld l,01ah		;8042   ; veintiseis piezas
L_8044:
	ld a,(ix+000h)		;8044
	call pieza_titulo		;8047   ; La pieza A del rotulo, 8 x 8
	inc ix		;804a
	dec l			;804c
	jp nz,L_8044		;804d
	ld de,(0c8f0h)		;8050   ; el sitio
	inc e			;8054
	ld (0c8f0h),de		;8055   ; el sitio
	ld a,(0c8f2h)		;8059   ; filas que faltan
	dec a			;805c
	ld (0c8f2h),a		;805d   ; filas que faltan
	jp nz,L_803B		;8060
	ld d,003h		;8063
	ld e,012h		;8065
	call situa_titulo		;8067   ; Columna D y fila E
	ld bc,08086h		;806a
	ld (0c87bh),bc		;806d   ; primer puntero
	call escribe_titulo		;8071   ; El texto de C87B
	ld d,007h		;8074
	ld e,014h		;8076
	call situa_titulo		;8078   ; Columna D y fila E
	ld bc,080a1h		;807b
	ld (0c87bh),bc		;807e   ; primer puntero
	call escribe_titulo		;8082   ; El texto de C87B
	ret			;8085

; ----------------------------------------------------------------------
; DATOS texto_titulo: Copyright PONY CANYON INC. y START (space-key)
;   0x8086..0x80b3  (45 bytes)
DATA_texto_titulo:
	defb 043h,06fh,070h,079h,072h,069h,067h,068h,074h,020h,050h,04fh,04eh,059h,020h,043h	; 8086  Copyright PONY C
	defb 041h,04eh,059h,04fh,04eh,020h,049h,04eh,043h,02eh,000h,053h,054h,041h,052h,054h	; 8096  ANYON INC..START
	defb 020h,028h,073h,070h,061h,063h,065h,02dh,06bh,065h,079h,029h,000h	; 80a6   (space-key).

; ======================================================================
; CODIGO 0x80b3..0x81cd  (282 bytes)
; ======================================================================


escribe_titulo:		; El texto de C87B
	ld hl,(0c87bh)		;80b3   ; hasta el 0
L_80B6:
	ld a,(hl)			;80b6
	cp 000h		;80b7
	jr z,L_80C1		;80b9
	call letra_titulo		;80bb   ; La letra A
	inc hl			;80be
	jr L_80B6		;80bf
L_80C1:
	ret			;80c1
paleta:		; Los dieciseis colores del juego
	ld hl,081cdh		;80c2
	ld c,010h		;80c5   ; dieciseis colores
	ld b,000h		;80c7
L_80C9:
	ld a,b			;80c9
	out (099h),a		;80ca
	ld a,090h		;80cc
	out (099h),a		;80ce   ; R#16
	ld a,(hl)			;80d0
	out (09ah),a		;80d1   ; un byte de la paleta
	inc hl			;80d3
	ld a,(hl)			;80d4
	out (09ah),a		;80d5   ; un byte de la paleta
	inc hl			;80d7
	inc b			;80d8
	dec c			;80d9
	jr nz,L_80C9		;80da
	ret			;80dc
pieza_titulo:		; La pieza A del rotulo, 8 x 8
	push af			;80dd
	call espera_titulo		;80de   ; Espera a que acabe la orden del VDP
	ld a,020h		;80e1
	out (099h),a		;80e3
	ld a,091h		;80e5
	out (099h),a		;80e7   ; R#17 = 32
	ld b,000h		;80e9
	pop af			;80eb
	sla a		;80ec
	rl b		;80ee
	sla a		;80f0
	rl b		;80f2
	sla a		;80f4
	rl b		;80f6
	out (09bh),a		;80f8   ; R#32, SX, baja
	xor a			;80fa
	out (09bh),a		;80fb   ; R#33, SX, alta
	ld a,b			;80fd
	sla a		;80fe   ; la fila: 128 + 8 x (A / 32), en la pagina 0
	sla a		;8100
	sla a		;8102
	add a,080h		;8104
	out (09bh),a		;8106   ; R#34, SY, baja
	ld a,000h		;8108
	out (09bh),a		;810a   ; R#35, SY: la pagina
	ld a,(0c8a2h)		;810c   ; X
	out (09bh),a		;810f   ; R#36, DX, baja
	xor a			;8111
	out (09bh),a		;8112   ; R#37, DX, alta
	ld a,(0c8a3h)		;8114   ; Y
	out (09bh),a		;8117   ; R#38, DY, baja
	ld a,(0c8a4h)		;8119   ; pagina de la VRAM
	out (09bh),a		;811c   ; R#39, DY: la pagina
	ld a,008h		;811e
	out (09bh),a		;8120   ; R#40, NX, baja
	xor a			;8122
	out (09bh),a		;8123   ; R#41, NX, alta
	ld a,008h		;8125
	out (09bh),a		;8127   ; R#42, NY, baja
	xor a			;8129
	out (09bh),a		;812a   ; R#43, NY, alta
	out (09bh),a		;812c   ; R#44, el color
	out (09bh),a		;812e   ; R#45, hacia donde
	ld a,0d0h		;8130
	out (09bh),a		;8132   ; R#46, la orden
	ld a,(0c8a2h)		;8134   ; ocho puntos a la derecha
	add a,008h		;8137
	ld (0c8a2h),a		;8139   ; X
	ret			;813c
letra_titulo:		; La letra A
	push af			;813d
	call espera_titulo		;813e   ; Espera a que acabe la orden del VDP
	ld a,020h		;8141
	out (099h),a		;8143
	ld a,091h		;8145
	out (099h),a		;8147   ; R#17 = 32
	ld b,000h		;8149
	pop af			;814b
	sla a		;814c
	rl b		;814e
	sla a		;8150
	rl b		;8152
	sla a		;8154
	rl b		;8156
	out (09bh),a		;8158   ; R#32, SX, baja
	xor a			;815a
	out (09bh),a		;815b   ; R#33, SX, alta
	ld a,b			;815d
	sla a		;815e
	sla a		;8160
	sla a		;8162
	add a,0c0h		;8164
	out (09bh),a		;8166   ; R#34, SY, baja
	ld a,000h		;8168
	out (09bh),a		;816a   ; R#35, SY: la pagina
	ld a,(0c8a2h)		;816c   ; X
	out (09bh),a		;816f   ; R#36, DX, baja
	xor a			;8171
	out (09bh),a		;8172   ; R#37, DX, alta
	ld a,(0c8a3h)		;8174   ; Y
	out (09bh),a		;8177   ; R#38, DY, baja
	ld a,(0c8a4h)		;8179   ; pagina de la VRAM
	out (09bh),a		;817c   ; R#39, DY: la pagina
	ld a,008h		;817e
	out (09bh),a		;8180   ; R#40, NX, baja
	xor a			;8182
	out (09bh),a		;8183   ; R#41, NX, alta
	ld a,008h		;8185
	out (09bh),a		;8187   ; R#42, NY, baja
	xor a			;8189
	out (09bh),a		;818a   ; R#43, NY, alta
	out (09bh),a		;818c   ; R#44, el color
	out (09bh),a		;818e   ; R#45, hacia donde
	ld a,0d0h		;8190
	out (09bh),a		;8192   ; R#46, la orden
	ld a,(0c8a2h)		;8194   ; X
	add a,008h		;8197
	ld (0c8a2h),a		;8199   ; X
	ret			;819c
espera_titulo:		; Espera a que acabe la orden del VDP
	ld a,002h		;819d
	out (099h),a		;819f
	ld a,08fh		;81a1
	out (099h),a		;81a3   ; R#15 = 2
	in a,(099h)		;81a5   ; el registro de estado
	and 001h		;81a7
	jp nz,espera_titulo		;81a9   ; Espera a que acabe la orden del VDP
	xor a			;81ac
	out (099h),a		;81ad
	ld a,08fh		;81af
	out (099h),a		;81b1   ; R#15 = 0
	in a,(099h)		;81b3   ; el registro de estado
	ret			;81b5
situa_titulo:		; Columna D y fila E
	push hl			;81b6
	ld a,d			;81b7
	sla a		;81b8
	sla a		;81ba
	sla a		;81bc
	ld (0c8a2h),a		;81be   ; X
	ld a,e			;81c1
	sla a		;81c2
	sla a		;81c4
	sla a		;81c6
	ld (0c8a3h),a		;81c8   ; Y
	pop hl			;81cb
	ret			;81cc

; ----------------------------------------------------------------------
; DATOS paleta_juego: Dieciseis colores: rojo y azul en un byte, verde en el
;   otro
;   0x81cd..0x81ed  (32 bytes)
DATA_paleta_juego:
	defb 000h,000h	; 81cd
	defb 000h,000h	; 81cf
	defb 003h,006h	; 81d1
	defb 053h,007h	; 81d3
	defb 017h,001h	; 81d5
	defb 036h,003h	; 81d7
	defb 040h,000h	; 81d9
	defb 027h,006h	; 81db
	defb 071h,001h	; 81dd
	defb 073h,004h	; 81df
	defb 051h,005h	; 81e1
	defb 064h,006h	; 81e3
	defb 011h,004h	; 81e5
	defb 050h,004h	; 81e7
	defb 055h,005h	; 81e9
	defb 077h,007h	; 81eb

; ----------------------------------------------------------------------
; DATOS rotulo: 26 x 11 piezas de 8 x 8
;   0x81ed..0x830b  (286 bytes)
DATA_rotulo:
	defb 060h,062h,062h,062h,062h,062h,062h,062h,062h,062h,062h,062h,062h,062h,062h,062h,062h,062h,062h,062h,062h,062h,062h,062h,062h,063h	; 81ed  `bbbbbbbbbbbbbbbbbbbbbbbbc
	defb 070h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,073h	; 8207  prrrrrrrrrrrrrrrrrrrrrrrrs
	defb 070h,088h,001h,001h,001h,002h,003h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,001h,001h,001h,001h,001h,001h,001h,001h,073h	; 8221  p........................s
	defb 070h,088h,001h,001h,001h,012h,013h,014h,015h,016h,017h,018h,019h,01ah,01bh,01ch,01dh,001h,001h,001h,001h,001h,001h,001h,001h,073h	; 823b  p........................s
	defb 070h,088h,001h,020h,021h,022h,023h,024h,025h,026h,027h,028h,029h,02ah,02bh,02ch,02dh,02eh,02fh,04eh,04fh,082h,083h,097h,001h,073h	; 8255  p.. !"#$%&'()*+,-./NO....s
	defb 070h,088h,001h,030h,031h,032h,033h,034h,035h,036h,037h,038h,039h,03ah,03bh,03ch,03dh,03eh,03fh,05eh,05fh,092h,093h,096h,001h,073h	; 826f  p..0123456789:.<=>?^_....s
	defb 070h,088h,001h,040h,041h,042h,043h,044h,045h,046h,047h,048h,049h,04ah,04bh,04ch,04dh,086h,087h,094h,095h,084h,085h,001h,001h,073h	; 8289  p..@ABCDEFGHIJKLM........s
	defb 070h,01eh,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,01fh,00fh,00fh,00fh,00fh,00eh,050h,050h,073h	; 82a3  p.PPPPPPPPPPPPPPP......PPs
	defb 064h,065h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,066h,067h	; 82bd  de......................fg
	defb 074h,075h,089h,089h,089h,089h,089h,089h,068h,069h,06ah,06bh,06ch,06dh,06eh,06fh,080h,081h,076h,076h,076h,076h,076h,076h,076h,077h	; 82d7  tu......hijklmno..vvvvvvvw
	defb 000h,000h,000h,000h,000h,000h,000h,000h,078h,079h,07ah,07bh,07ch,07dh,07eh,07fh,090h,091h,000h,000h,000h,000h,000h,000h,000h,000h	; 82f1  ........xyz{|}~...........

; ----------------------------------------------------------------------
; DATOS piezas_rotulo: Las piezas, 32 por fila, 128 bytes por linea
;   0x830b..0x976b  (5216 bytes)
DATA_piezas_rotulo:
	defb 000h,000h,000h,000h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; 830b  ....DDDDDDDDDDDDDDDDDDDDDDDDDDDD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,011h,011h,044h,044h,011h,011h,011h,011h	; 832b  DDDDDDDDDDDDDDDDDDDDDDDD..DD....
	defb 0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,044h,044h,044h,0feh,0efh,0eeh,0eeh,0eeh,0feh,0efh,0feh,0ffh,0eeh,0eeh,0efh,0efh,0eeh,0eeh,0eeh,0eeh,0ffh,0eeh,0eeh,0feh	; 834b  ........DDD.....................
	defb 0efh,0ffh,0feh,0eeh,01eh,0eeh,0e1h,011h,044h,044h,01eh,0eeh,011h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,014h,044h,044h,044h,041h,011h,011h,011h	; 836b  ........DD...DDDDDDDDDDD.DDDA...
	defb 000h,000h,000h,000h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,04fh,014h,044h,044h,04fh,0f1h,0f1h,044h,044h,044h,04fh,0ffh,0ffh,014h,044h,04fh	; 838b  ....DDDDDDDDDDDDO.DDO..DDDO...DO
	defb 014h,04fh,0ffh,0f4h,044h,04fh,0f1h,044h,044h,044h,044h,044h,044h,044h,044h,04fh,0f1h,044h,044h,0ffh,014h,044h,044h,044h,011h,014h,044h,044h,011h,011h,011h,011h	; 83ab  .O..DO.DDDDDDDDO.DD..DDD..DD....
	defb 0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,044h,044h,04fh,0efh,0eeh,0eeh,0ffh,0eeh,0eeh,0eeh,0ffh,0eeh,0feh,0ffh,0feh,0eeh,0eeh,0eeh,0eeh,0efh,0eeh,0eeh,0eeh,0eeh	; 83cb  ........DDO.....................
	defb 0ffh,0eeh,0eeh,0e1h,011h,011h,011h,044h,044h,044h,044h,011h,014h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,014h,044h,044h,044h,044h,011h,011h,011h	; 83eb  .......DDDD..DDDDDDDDDDD.DDDD...
	defb 000h,000h,000h,000h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,0feh,0f1h,0ffh,0ffh,0ffh,0feh,0ffh,0f1h,04fh,0ffh,0ffh,0feh,0ffh,0f1h,04fh,0ffh	; 840b  ....DDDDDDDDDDDD........O.....O.
	defb 0f1h,0ffh,0ffh,0feh,04fh,0efh,0efh,0e1h,044h,044h,044h,044h,044h,044h,04eh,0feh,0feh,014h,04fh,0efh,0e1h,044h,044h,044h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 842b  ....O...DDDDDDN...O..DDD........
	defb 0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,044h,044h,04fh,0ffh,0ffh,0eeh,0eeh,0e1h,0eeh,0ffh,0feh,0efh,0feh,0eeh,0eeh,0eeh,0e1h,011h,01eh,0eeh,0eeh,0e1h,0eeh,0eeh	; 844b  ........DDO.....................
	defb 0eeh,0eeh,0e1h,011h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 846b  ....DDDDDDDDDDDDDDDDDDDD........
	defb 000h,000h,000h,000h,044h,044h,044h,044h,044h,044h,044h,044h,044h,04eh,0feh,0eeh,0efh,0efh,0ffh,0efh,0efh,0efh,0ffh,0feh,0efh,0feh,0ffh,0feh,0ffh,0efh,0eeh,0ffh	; 848b  ....DDDDDDDDDN..................
	defb 0feh,01eh,0ffh,0eeh,0ffh,0eeh,0ffh,0e1h,044h,044h,04fh,0ffh,014h,044h,0ffh,0efh,0feh,014h,044h,0eeh,014h,044h,044h,044h,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh	; 84ab  ........DDO..D....D..DDD........
	defb 0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,044h,044h,0feh,0feh,0eeh,0eeh,0eeh,014h,04eh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,011h,011h,044h,044h,04eh,0eeh,014h,011h,01eh	; 84cb  ........DD......N........DDN....
	defb 0eeh,0e1h,011h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh	; 84eb  ...DDDDDDDDDDDDDDDDDDDDD........
	defb 000h,000h,000h,000h,044h,044h,044h,044h,044h,044h,044h,044h,04fh,0efh,0ffh,0feh,0ffh,0efh,0efh,0feh,0ffh,0ffh,0eeh,0feh,0feh,0ffh,0efh,0efh,0ffh,0ffh,0feh,0efh	; 850b  ....DDDDDDDDO...................
	defb 0ffh,0efh,0eeh,0e1h,0ffh,0ffh,0feh,0feh,014h,04eh,0efh,0efh,0e1h,044h,04eh,0efh,0e1h,014h,044h,041h,014h,044h,044h,044h,011h,0ddh,0d6h,011h,011h,0ddh,0d6h,011h	; 852b  .........N...DN...DA.DDD........
	defb 0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,044h,044h,04fh,0eeh,0e1h,011h,011h,044h,044h,0eeh,0e1h,01eh,0eeh,011h,011h,014h,044h,044h,044h,044h,011h,044h,044h,044h	; 854b  ........DDO....DD.......DDDD.DDD
	defb 011h,011h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,011h,0ddh,0d6h,011h,011h,0ddh,0d6h,011h	; 856b  ..DDDDDDDDDDDDDDDDDDDDDD........
	defb 000h,000h,000h,000h,044h,044h,044h,044h,044h,044h,044h,04eh,0efh,0efh,0feh,0ffh,0efh,0feh,0feh,0ffh,0ffh,0eeh,0ffh,0efh,0feh,0eeh,0eeh,0ffh,0feh,0feh,0efh,0feh	; 858b  ....DDDDDDDN....................
	defb 0ffh,0efh,0ffh,0ffh,0e1h,0efh,0efh,0feh,014h,0ffh,0feh,0ffh,0feh,014h,044h,01eh,011h,044h,044h,044h,044h,044h,044h,044h,0cch,0c1h,011h,01ch,0cch,0c1h,011h,01ch	; 85ab  ..............D..DDDDDDD........
	defb 0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,044h,044h,044h,0e1h,014h,044h,044h,044h,044h,041h,011h,044h,011h,014h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; 85cb  ........DDD..DDDDA.D..DDDDDDDDDD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,01ch,0c1h,011h,01ch,0cch,0c1h,011h,01ch	; 85eb  DDDDDDDDDDDDDDDDDDDDDDDD........
	defb 000h,000h,000h,000h,044h,044h,044h,044h,044h,044h,044h,0efh,0ffh,0feh,0efh,0feh,0feh,0efh,0ffh,0efh,0eeh,0efh,0ffh,0feh,0eeh,0ffh,0eeh,0ffh,0eeh,0efh,0feh,0ffh	; 860b  ....DDDDDDD.....................
	defb 0eeh,0ffh,0efh,0feh,01fh,0feh,0ffh,0efh,014h,0ffh,0ffh,0efh,0eeh,014h,044h,044h,014h,044h,044h,044h,044h,044h,044h,044h,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch	; 862b  ..............DD.DDDDDDD........
	defb 0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; 864b  ........DDDDDDDDDDDDDDDDDDDDDDDD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,0fbh,091h,014h,044h,044h,01ch,0cch,0cch,0cch,0cch,0cch,0cch,0cch	; 866b  DDDDDDDDDDDDDDDDDDD...DD........
	defb 000h,000h,000h,000h,044h,044h,044h,044h,044h,044h,044h,0efh,0feh,0ffh,0feh,0ffh,0ffh,0feh,0efh,0feh,0efh,0efh,0ffh,0eeh,0ffh,0feh,0ffh,0eeh,0eeh,0feh,0eeh,0eeh	; 868b  ....DDDDDDD.....................
	defb 0ffh,0eeh,0ffh,0feh,0eeh,0ffh,0eeh,0e1h,014h,04fh,0efh,0feh,0e1h,014h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch	; 86ab  .........O....DDDDDDDDDD........
	defb 0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,044h,0fbh,0bbh,0bbh,0b9h,011h,044h,044h,044h,044h,044h,04bh,0b9h,011h,044h,044h,044h,044h,044h,044h,044h,0fbh,0b9h,011h	; 86cb  ........D.....DDDDDK..DDDDDDD...
	defb 044h,04fh,0b9h,011h,04bh,0ffh,0bbh,091h,014h,044h,04fh,0fbh,0fbh,0b9h,011h,044h,044h,044h,04fh,0bbh,0bbh,091h,014h,044h,01ch,0cch,0cch,0cch,0cch,0cch,0cch,0cch	; 86eb  DO..K....DO....DDDO....D........
	defb 044h,044h,044h,049h,096h,011h,044h,044h,044h,0bbh,0bbh,0bbh,0b9h,011h,04fh,0b9h,011h,044h,044h,04fh,0b9h,011h,044h,044h,044h,044h,044h,04fh,0fbh,0bbh,0bbh,091h	; 870b  DDDI..DDD.....O..DDO..DDDDDO....
	defb 014h,04bh,0b9h,011h,04fh,0bbh,0bbh,091h,014h,044h,0fbh,0bbh,0bbh,0bbh,0b9h,011h,044h,044h,044h,0bbh,0bbh,091h,014h,044h,044h,044h,044h,044h,033h,033h,033h,033h	; 872b  .K..O....D......DDD....DDDDD3333
	defb 044h,049h,088h,099h,099h,088h,096h,011h,044h,044h,01bh,0bbh,091h,0b9h,01fh,0b9h,011h,0bbh,091h,01bh,0b9h,011h,0fbh,091h,014h,04bh,0fbh,091h,014h,0fbh,091h,014h	; 874b  DI......DD...............K......
	defb 04bh,0bbh,0b9h,011h,044h,04bh,0b9h,011h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,0fbh,0b9h,011h,044h,044h,043h,0cch,0cch,0cch,0ffh,051h	; 876b  K...DK..DDDDDDDDDDDDD...DDC....Q
	defb 044h,044h,044h,098h,089h,061h,014h,044h,044h,041h,01fh,0b9h,011h,0fbh,06bh,0b9h,011h,0fbh,0bbh,0bfh,0bbh,0bbh,0bbh,091h,01fh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,091h	; 878b  DDD..a.DDA....k.................
	defb 014h,0fbh,091h,014h,041h,011h,011h,011h,044h,044h,04bh,0bbh,0bbh,0bbh,0bbh,091h,044h,044h,044h,041h,011h,011h,044h,044h,044h,044h,044h,043h,033h,033h,033h,033h	; 87ab  ....A...DDK.....DDDA..DDDDDC3333
	defb 044h,098h,088h,088h,088h,088h,089h,061h,014h,044h,04bh,0b9h,011h,041h,01fh,0b9h,011h,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,091h,014h,04bh,0bbh,091h,014h,0bbh,091h,014h	; 87cb  D......a.DK..A...........K......
	defb 044h,04fh,0b9h,011h,044h,04bh,0b9h,011h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,04bh,0bbh,091h,014h,044h,044h,042h,022h,022h,022h,0ffh,051h	; 87eb  DO..DK..DDDDDDDDDDDDK...DDB""".Q
	defb 044h,044h,044h,098h,089h,061h,014h,044h,044h,044h,04bh,0b9h,011h,0fbh,06bh,0b9h,011h,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,091h,01bh,0bbh,0bfh,0bbh,0bbh,0bbh,091h,014h	; 880b  DDD..a.DDDK...k.................
	defb 04bh,0bbh,091h,014h,044h,044h,044h,044h,044h,044h,044h,011h,011h,0bbh,0b9h,011h,014h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,043h,0cch,0cch,0cch,0cch	; 882b  K...DDDDDDD......DDDDDDDDDDC....
	defb 044h,098h,099h,099h,099h,099h,089h,061h,014h,044h,0fbh,0b9h,011h,044h,04bh,0b9h,011h,0bbh,0bbh,0bfh,0bbh,0bbh,0bbh,091h,014h,04bh,0bbh,091h,014h,041h,011h,044h	; 884b  D......a.D...DK..........K...A.D
	defb 044h,04fh,0b9h,011h,044h,04fh,0b9h,011h,044h,0fbh,091h,014h,044h,044h,044h,044h,044h,044h,044h,044h,04fh,0bbh,091h,014h,044h,044h,033h,033h,033h,03fh,04fh,051h	; 886b  DO..DO..D...DDDDDDDDO...DD333?OQ
	defb 044h,044h,049h,088h,088h,096h,011h,044h,044h,044h,0bbh,0bbh,0b6h,0bbh,06bh,0b9h,011h,041h,011h,01bh,0b9h,011h,011h,011h,044h,0bbh,0bbh,0bbh,0bbh,091h,014h,044h	; 888b  DDI....DDD....k..A......D......D
	defb 04bh,0b9h,01bh,0b6h,0bbh,0bbh,0bbh,0b9h,011h,044h,044h,044h,044h,041h,011h,014h,044h,044h,04fh,0bbh,0bbh,0b9h,011h,044h,044h,044h,044h,042h,022h,022h,022h,022h	; 88ab  K........DDDDA..DDO....DDDDB""""
	defb 049h,089h,061h,011h,011h,011h,098h,096h,011h,044h,0fbh,091h,014h,044h,0fbh,0b9h,011h,041h,011h,01fh,0b9h,011h,011h,011h,044h,044h,0bbh,0b9h,011h,044h,044h,044h	; 88cb  I.a......D...D...A......DD...DDD
	defb 044h,04bh,0b9h,011h,044h,04bh,0b9h,011h,04fh,0bbh,0bbh,091h,014h,044h,044h,044h,044h,044h,044h,044h,0bbh,0b9h,011h,044h,044h,044h,03ch,0cch,0cch,0cfh,04fh,051h	; 88eb  DK..DK..O....DDDDDDD...DDD<...OQ
	defb 044h,044h,049h,089h,098h,096h,011h,044h,044h,04fh,0bfh,0bbh,0b6h,0bbh,06bh,0b9h,011h,0ffh,0bbh,0bbh,0bbh,0bbh,0bbh,091h,014h,041h,011h,0bbh,0b9h,011h,044h,044h	; 890b  DDI....DDO....k..........A....DD
	defb 044h,011h,01bh,0b6h,0bbh,0bbh,0bbh,0b9h,011h,044h,044h,044h,044h,044h,044h,044h,044h,04bh,0fbh,0bbh,0bbh,0bbh,091h,014h,044h,044h,044h,033h,033h,033h,033h,033h	; 892b  D........DDDDDDDDK......DDD33333
	defb 049h,089h,061h,011h,011h,011h,098h,096h,011h,04bh,0bbh,091h,014h,044h,0bbh,0b9h,01fh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0b9h,011h,044h,0bbh,0b9h,011h,044h,044h,044h	; 894b  I.a......K...D...........D...DDD
	defb 044h,04fh,0b9h,011h,044h,04bh,0b9h,011h,044h,0bbh,0bbh,0bbh,0bbh,0bbh,0b9h,011h,044h,044h,044h,04fh,0bbh,0b9h,011h,044h,044h,044h,022h,022h,022h,02fh,04fh,051h	; 896b  DO..DK..D.......DDDO...DDD"""/OQ
	defb 044h,044h,098h,096h,019h,089h,061h,014h,044h,0fbh,0b9h,01bh,0b6h,0bbh,06bh,0b9h,011h,0fbh,0bbh,0bbh,0bbh,0bbh,0bbh,091h,014h,044h,04fh,0bbh,091h,014h,0f9h,011h	; 898b  DD....a.D.....k..........DO.....
	defb 044h,044h,0fbh,0b9h,011h,01bh,0b9h,011h,014h,044h,044h,044h,044h,044h,044h,044h,044h,0fbh,0bbh,0bbh,0bfh,0bbh,091h,014h,044h,044h,044h,03ch,0cch,0cch,0cch,0cch	; 89ab  DD.......DDDDDDDD.......DDD<....
	defb 098h,096h,011h,044h,044h,044h,049h,089h,061h,0bfh,0b9h,011h,044h,044h,0bbh,0b9h,01fh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0b9h,011h,044h,04bh,0bbh,091h,014h,044h,044h	; 89cb  ...DDDI.a...DD...........DK...DD
	defb 044h,04bh,0b9h,011h,044h,0bbh,0b9h,011h,044h,04fh,0bbh,0bbh,0bbh,0bbh,0bbh,091h,014h,044h,044h,0bbh,0bbh,091h,014h,044h,044h,043h,033h,033h,033h,0f5h,01fh,05fh	; 89eb  DK..D...DO.......DD....DDC333.._
	defb 044h,044h,098h,096h,019h,089h,061h,014h,044h,0bbh,0bbh,09bh,0b6h,0bbh,06bh,0b9h,011h,0bbh,091h,01fh,0b9h,011h,0fbh,091h,014h,044h,0bbh,0b9h,011h,044h,0fbh,091h	; 8a0b  DD....a.D.....k..........D...D..
	defb 014h,04fh,0bbh,091h,014h,04fh,0b9h,011h,044h,044h,044h,044h,044h,044h,044h,044h,044h,04bh,0b1h,011h,011h,0bbh,0b9h,014h,044h,044h,044h,022h,022h,022h,022h,022h	; 8a2b  .O...O..DDDDDDDDDK......DDD"""""
	defb 099h,096h,011h,044h,044h,044h,049h,099h,061h,0bbh,091h,014h,044h,044h,0bbh,091h,014h,011h,011h,01fh,0b9h,011h,011h,011h,011h,044h,04bh,0bbh,0b9h,011h,044h,044h	; 8a4b  ...DDDI.a...DD...........DK...DD
	defb 044h,04bh,0b9h,011h,044h,0bbh,0b9h,011h,044h,044h,01bh,0bbh,0bbh,0bbh,0b9h,011h,044h,044h,04bh,0bbh,0b9h,011h,044h,044h,044h,043h,0cch,0cch,0cch,0f5h,01fh,05fh	; 8a6b  DK..D...DD......DDK...DDDC....._
	defb 044h,049h,089h,061h,014h,098h,096h,011h,044h,041h,0bbh,0bbh,091h,0bbh,06bh,0b9h,011h,0fbh,0bbh,0bbh,0bbh,0bbh,0bbh,091h,014h,044h,0fbh,0b9h,011h,0f9h,0bbh,091h	; 8a8b  DI.a....DA....k..........D......
	defb 01bh,0bbh,0bbh,011h,044h,04fh,0b9h,011h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,011h,044h,044h,0fbh,0b9h,011h,044h,044h,043h,033h,033h,033h,0ffh,053h	; 8aab  ....DO..DDDDDDDDDD.DD...DDC333.S
	defb 041h,011h,014h,044h,044h,044h,044h,011h,011h,041h,011h,044h,044h,044h,041h,011h,044h,044h,044h,04fh,0b9h,011h,044h,044h,044h,044h,044h,0bbh,091h,014h,044h,044h	; 8acb  A..DDDD..A.DDDA.DDDO..DDDDD...DD
	defb 044h,044h,011h,011h,044h,0bbh,091h,014h,044h,044h,044h,011h,011h,011h,011h,014h,044h,044h,0bbh,0b9h,011h,044h,044h,044h,044h,042h,022h,022h,022h,0f5h,01fh,05fh	; 8aeb  DD..D...DDD.....DD...DDDDB""".._
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,041h,011h,044h,044h,044h,044h,044h,041h,011h,044h,044h,044h	; 8b0b  DDDDDDDDDDDDDDDDDDDDA.DDDDDA.DDD
	defb 044h,044h,044h,044h,044h,041h,011h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,041h,011h,014h,044h,044h,044h,033h,033h,033h,033h,033h,033h,033h,033h	; 8b2b  DDDDDA.DDDDDDDDDDDA..DDD33333333
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; 8b4b  DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,01fh,0f5h,01fh,05ch,011h,011h,0f5h,01fh	; 8b6b  DDDDDDDDDDDDDDDDDDDDDDDD...\....
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; 8b8b  DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,033h,033h,033h,033h,033h,033h,033h,033h	; 8bab  DDDDDDDDDDDDDDDDDDDDDDDD33333333
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; 8bcb  DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,01fh,0f5h,01fh,051h,012h,022h,0f5h,011h	; 8beb  DDDDDDDDDDDDDDDDDDDDDDDD...Q."..
	defb 044h,0ffh,0ffh,0ffh,0e1h,01fh,0feh,011h,04fh,0feh,01fh,0feh,01fh,0ffh,0ffh,0feh,011h,04fh,0ffh,0ffh,0feh,01fh,0feh,011h,0feh,01fh,0ffh,0ffh,0feh,011h,044h,048h	; 8c0b  D.......O........O............DH
	defb 086h,011h,044h,04fh,0ffh,0ffh,0feh,01fh,0ffh,0ffh,0e1h,044h,04fh,0feh,011h,04fh,0feh,01fh,0feh,011h,0feh,011h,044h,044h,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch	; 8c2b  ..DO.......DO..O......DD........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8c4b  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f4h,0f5h,01fh,051h,033h,033h,031h,013h	; 8c6b  ...........................Q331.
	defb 044h,041h,0ffh,0e1h,011h,0ffh,01fh,0e1h,01fh,0feh,0ffh,0e1h,01fh,0feh,011h,011h,014h,044h,01fh,0feh,011h,04fh,0feh,011h,0feh,01fh,0feh,011h,011h,014h,044h,088h	; 8c8b  DA...............D...O........D.
	defb 018h,061h,014h,044h,01fh,0feh,011h,01fh,0feh,011h,0feh,014h,0ffh,01fh,0e1h,01fh,0feh,01fh,0ffh,0e1h,0feh,011h,044h,044h,022h,022h,022h,022h,022h,022h,022h,022h	; 8cab  .a.D..................DD""""""""
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh	; 8ccb  ................................
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0f4h,0f5h,01fh,051h,0cch,0cch,0cch,0cch	; 8ceb  ...........................Q....
	defb 044h,044h,0ffh,0e1h,014h,0ffh,0ffh,0e1h,01fh,0ffh,0feh,011h,04fh,0ffh,0ffh,0e1h,044h,044h,04fh,0feh,011h,04fh,0ffh,0ffh,0feh,01fh,0ffh,0ffh,0e1h,044h,044h,088h	; 8d0b  DD..........O...DDO..O.......DD.
	defb 088h,061h,014h,044h,04fh,0feh,011h,04fh,0ffh,0ffh,0e1h,014h,0ffh,0ffh,0e1h,01fh,0feh,01fh,0feh,0feh,0feh,011h,044h,044h,033h,033h,033h,033h,033h,033h,033h,033h	; 8d2b  .a.DO..O..............DD33333333
	defb 011h,0ddh,0d6h,011h,011h,0ddh,0d6h,011h,011h,0ddh,0d6h,011h,011h,0ddh,0d6h,011h,011h,0ddh,0d6h,011h,011h,0ddh,0d6h,011h,011h,0ddh,0d6h,011h,011h,0ddh,0d6h,011h	; 8d4b  ................................
	defb 011h,0ddh,0d6h,011h,011h,0ddh,0d6h,011h,011h,0ddh,0d6h,011h,011h,0ddh,0d6h,011h,011h,0ddh,0d6h,011h,011h,0ddh,0d6h,011h,0f4h,0f5h,011h,0ffh,0ffh,0ffh,051h,022h	; 8d6b  ..............................Q"
	defb 044h,044h,0ffh,0e1h,01fh,0feh,011h,0feh,01fh,0feh,01fh,0feh,01fh,0feh,011h,011h,044h,044h,04fh,0feh,011h,04fh,0feh,011h,0feh,01fh,0feh,011h,011h,044h,048h,086h	; 8d8b  DD..............DDO..O.......DH.
	defb 011h,086h,011h,044h,04fh,0feh,011h,04fh,0feh,01fh,0e1h,01fh,0feh,011h,0feh,01fh,0feh,01fh,0feh,01fh,0feh,011h,0ffh,0e1h,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch	; 8dab  ...DO..O........................
	defb 0cch,0c1h,011h,01ch,0cch,0c1h,011h,01ch,0cch,0c1h,011h,01ch,0cch,0c1h,011h,01ch,0cch,0c1h,011h,01ch,0cch,0c1h,011h,01ch,0cch,0c1h,011h,01ch,0cch,0c1h,011h,01ch	; 8dcb  ................................
	defb 0cch,0c1h,011h,01ch,0cch,0c1h,011h,01ch,0cch,0c1h,011h,01ch,0cch,0c1h,011h,01ch,0cch,0c1h,011h,01ch,0cch,0c1h,011h,01ch,051h,0f5h,011h,031h,011h,011h,0f5h,013h	; 8deb  ........................Q..1....
	defb 044h,044h,0ffh,0e1h,01fh,0feh,011h,0feh,01fh,0feh,01fh,0feh,01fh,0ffh,0ffh,0feh,011h,044h,04fh,0feh,011h,04fh,0feh,011h,0feh,01fh,0ffh,0ffh,0feh,011h,048h,086h	; 8e0b  DD...............DO..O........H.
	defb 011h,086h,011h,044h,04fh,0feh,011h,04fh,0feh,011h,0feh,01fh,0feh,011h,0feh,01fh,0feh,01fh,0feh,011h,0feh,011h,0ffh,0e1h,022h,022h,022h,022h,022h,022h,022h,022h	; 8e2b  ...DO..O................""""""""
	defb 0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch	; 8e4b  ................................
	defb 0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,051h,0f5h,011h,0cch,0cch,0cch,0f5h,011h	; 8e6b  ........................Q.......
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; 8e8b  DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,03fh,0f5h,031h,0ffh,0ffh,0ffh,051h,03fh	; 8eab  DDDDDDDDDDDDDDDDDDDDDDDD?.1...Q?
	defb 0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch	; 8ecb  ................................
	defb 0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,051h,0f5h,01fh,051h,022h,022h,0f5h,01fh	; 8eeb  ........................Q..Q""..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ddh,0ebh,0feh,01ch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cfh,0beh,0ddh,0e0h	; 8f0b  ................................
	defb 0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch	; 8f2b  ................................
	defb 000h,0ddh,0ebh,0feh,0e1h,011h,011h,011h,011h,011h,011h,011h,01fh,0beh,0ddh,0e0h,000h,0ddh,0ebh,0ffh,0ech,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0ffh,0beh,0ddh,0e0h	; 8f4b  ................................
	defb 0dfh,0e4h,044h,044h,0feh,014h,0feh,014h,04fh,0feh,014h,044h,0feh,014h,044h,0feh,014h,044h,0feh,014h,044h,0feh,014h,044h,0feh,014h,0feh,014h,0feh,01fh,014h,0feh	; 8f6b  ..DD....O..D..D..D..D..D........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ddh,0ebh,0feh,01ch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cfh,0beh,0ddh,0e0h	; 8f8b  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8fab  ................................
	defb 000h,0ddh,0ebh,0feh,011h,044h,044h,044h,044h,044h,044h,044h,04fh,0beh,0ddh,0e0h,000h,0ddh,0ebh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fbh,0beh,0ddh,0e0h	; 8fcb  .....DDDDDDDO...................
	defb 0dfh,0e4h,044h,044h,041h,04fh,0ffh,0ffh,0ffh,0ffh,0e1h,044h,0ffh,0ffh,0ffh,0e1h,044h,044h,0feh,014h,044h,0feh,014h,044h,0feh,014h,0feh,014h,0feh,014h,0f1h,0feh	; 8feb  ..DDAO.....D....DD..D..D........
	defb 000h,00dh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0deh,000h,000h,0ddh,0ebh,0feh,01ch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cfh,0beh,0ddh,0e0h	; 900b  ................................
	defb 0bfh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh	; 902b  ................................
	defb 000h,0ddh,0ebh,0feh,014h,044h,044h,044h,044h,044h,044h,044h,04fh,0beh,0ddh,0e0h,000h,0ddh,0deh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0edh,0ddh,0e0h	; 904b  .....DDDDDDDO...................
	defb 0dfh,0e4h,044h,044h,044h,04fh,0e1h,011h,011h,0ffh,0e1h,044h,0feh,011h,0feh,014h,044h,044h,0feh,014h,044h,0feh,014h,044h,0feh,014h,0feh,014h,0feh,014h,04fh,0feh	; 906b  ..DDDO.....D....DD..D..D......O.
	defb 000h,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0e0h,000h,0ddh,0ebh,0feh,01ch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cfh,0beh,0ddh,0e0h	; 908b  ................................
	defb 0efh,0e4h,04fh,0ffh,0ffh,0ffh,0e1h,0ffh,0feh,014h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; 90ab  ..O.......DDDDDDDDDDDDDDDDDDDDDD
	defb 000h,0ddh,0ebh,0feh,014h,044h,044h,044h,044h,044h,044h,044h,04fh,0beh,0ddh,0e0h,000h,0ddh,0ddh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0ddh,0ddh,0e0h	; 90cb  .....DDDDDDDO...................
	defb 0dfh,0e4h,044h,044h,044h,0feh,014h,044h,044h,04fh,0feh,014h,0feh,014h,04fh,0e1h,044h,044h,0feh,014h,044h,0feh,014h,044h,0feh,014h,0feh,014h,0feh,014h,044h,0feh	; 90eb  ..DDD..DDO....O.DD..D..D......D.
	defb 000h,0ddh,0ddh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0ddh,0ddh,0e0h,000h,0ddh,0ebh,0feh,01ch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cfh,0beh,0ddh,0e0h	; 910b  ................................
	defb 0dfh,0e4h,044h,0f6h,088h,0feh,014h,0ffh,0feh,014h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; 912b  ..D.......DDDDDDDDDDDDDDDDDDDDDD
	defb 000h,0ddh,0ebh,0feh,014h,044h,044h,044h,044h,044h,044h,044h,04fh,0beh,0ddh,0e0h,000h,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0e0h	; 914b  .....DDDDDDDO...................
	defb 0dfh,0e4h,044h,044h,044h,0feh,014h,044h,044h,04fh,0feh,014h,0feh,014h,044h,0feh,014h,044h,0feh,014h,044h,0ffh,0ffh,0ffh,0e1h,044h,0feh,014h,0feh,014h,044h,0feh	; 916b  ..DDD..DDO....D..D..D....D....D.
	defb 000h,0ddh,0deh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0edh,0ddh,0e0h,000h,0ddh,0ebh,0feh,01ch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cfh,0beh,0ddh,0e0h	; 918b  ................................
	defb 0dfh,0e4h,044h,0f6h,088h,0feh,01fh,0e1h,0ffh,0e1h,044h,044h,0ffh,0ffh,0ffh,0e1h,04fh,0ffh,0ffh,0ffh,0e1h,0ffh,0ffh,0ffh,0e1h,044h,0feh,014h,0feh,014h,044h,0feh	; 91ab  ..D.......DD....O........D....D.
	defb 000h,0ddh,0ebh,0feh,014h,044h,044h,044h,044h,044h,044h,044h,04fh,0beh,0ddh,0e0h,000h,00dh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0deh,000h	; 91cb  .....DDDDDDDO...................
	defb 0dfh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh	; 91eb  ................................
	defb 000h,0ddh,0ebh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fbh,0beh,0ddh,0e0h,000h,0ddh,0ebh,0feh,01ch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cfh,0beh,0ddh,0e0h	; 920b  ................................
	defb 0dfh,0e4h,044h,04fh,06fh,0e1h,04fh,0e1h,0ffh,0e1h,044h,044h,0feh,011h,011h,0feh,014h,011h,0feh,011h,011h,0feh,011h,011h,0feh,014h,0feh,014h,0ffh,014h,044h,0feh	; 922b  ..DOo.O...DD..................D.
	defb 000h,0ddh,0ebh,0feh,014h,044h,044h,044h,044h,044h,044h,044h,04fh,0beh,0ddh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 924b  .....DDDDDDDO...................
	defb 00dh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 926b  ................................
	defb 000h,0ddh,0ebh,0ffh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0efh,0beh,0ddh,0e0h,000h,0ddh,0ebh,0feh,01ch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cfh,0beh,0ddh,0e0h	; 928b  ................................
	defb 0dfh,0e4h,044h,04fh,06fh,0e1h,0feh,014h,04fh,0feh,014h,044h,0feh,014h,044h,0feh,014h,044h,0feh,014h,044h,0feh,014h,044h,0feh,014h,0feh,014h,0feh,0f1h,044h,0feh	; 92ab  ..DOo...O..D..D..D..D..D......D.
	defb 000h,0ddh,0ebh,0feh,014h,044h,044h,044h,044h,044h,044h,044h,04fh,0beh,0ddh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 92cb  .....DDDDDDDO...................
	defb 000h,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh	; 92eb  ................................
	defb 0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,033h,033h,033h,033h,033h,033h,033h,032h,051h,033h,0f5h,011h,033h,032h,0c1h,014h,044h,033h,033h,033h,03fh,051h,01fh,0f5h	; 930b  ........33333332Q3..32..D333?Q..
	defb 014h,044h,044h,044h,0cch,0cch,0cch,0cch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 932b  .DDD............................
	defb 014h,0ffh,0ffh,0e1h,044h,044h,04eh,0fdh,051h,011h,0f5h,011h,0cch,0cch,0c3h,02ch,011h,0f5h,01fh,051h,013h,033h,0f5h,01fh,011h,044h,044h,044h,0c1h,014h,044h,044h	; 934b  ....DDN.Q......,...Q.3...DDD..DD
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 936b  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,033h,033h,033h,033h,033h,033h,033h,033h,011h,0cch,0cfh,051h,01ch,032h,0c1h,014h,044h,03ch,0cch,0cch,0cfh,051h,0cfh,0f5h	; 938b  ........33333333...Q.2..D<...Q..
	defb 014h,044h,044h,044h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 93ab  .DDD............................
	defb 014h,0feh,011h,0feh,014h,044h,04eh,0fdh,0f5h,01fh,051h,012h,022h,022h,022h,02ch,01ch,0f5h,011h,0ffh,0ffh,0ffh,051h,0f5h,011h,044h,044h,044h,02ch,011h,044h,044h	; 93cb  .....DN...Q.""",......Q..DDD,.DD
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 93eb  ................................
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0fbh,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0c3h,022h,022h,022h,022h,022h,022h,0c1h,014h,044h,022h,022h,022h,022h,022h,022h,022h	; 940b  ................""""""..D"""""""
	defb 014h,044h,044h,044h,0bbh,0bbh,0bbh,0bbh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 942b  .DDD............................
	defb 014h,0feh,014h,04fh,0e1h,044h,04eh,0fdh,0f5h,01fh,051h,033h,033h,033h,032h,0c1h,022h,022h,022h,022h,022h,022h,022h,022h,014h,044h,044h,044h,02ch,011h,044h,044h	; 944b  ...O.DN...Q3332."""""""".DDD,.DD
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 946b  ................................
	defb 044h,044h,044h,044h,044h,044h,04eh,0feh,022h,022h,022h,022h,022h,022h,022h,022h,033h,033h,033h,033h,033h,02ch,011h,044h,043h,033h,033h,033h,033h,033h,033h,033h	; 948b  DDDDDDN.""""""""33333,.DC3333333
	defb 014h,044h,044h,044h,0eeh,0eeh,0eeh,0eeh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 94ab  .DDD............................
	defb 014h,0feh,014h,044h,0feh,014h,04eh,0fdh,0cfh,0f5h,01ch,0cch,0cch,0cch,032h,0c1h,033h,033h,033h,033h,033h,033h,033h,033h,014h,044h,044h,044h,0cch,011h,044h,044h	; 94cb  ...D..N.......2.33333333.DDD..DD
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 94eb  ................................
	defb 044h,044h,044h,044h,044h,044h,04eh,0fdh,033h,033h,033h,033h,033h,033h,033h,032h,0cch,0cch,0cch,0cch,0c3h,02ch,011h,044h,043h,0cch,0cch,0cch,0cch,0cch,0cch,0cch	; 950b  DDDDDDN.33333332.....,.DC.......
	defb 014h,044h,044h,044h,0ddh,0ddh,0ddh,0ddh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 952b  .DDD............................
	defb 014h,0feh,014h,044h,0feh,014h,04eh,0fdh,02fh,0f5h,011h,022h,022h,022h,022h,0c1h,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,014h,044h,044h,044h,0c1h,014h,044h,044h	; 954b  ...D..N./..""""..........DDD..DD
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 956b  ................................
	defb 014h,0feh,014h,044h,0feh,014h,04eh,0fdh,0cch,0cch,0cch,0cch,0cch,0cch,0cch,032h,022h,022h,022h,022h,022h,02ch,011h,044h,012h,022h,022h,022h,022h,022h,022h,022h	; 958b  ...D..N........2""""",.D."""""""
	defb 014h,044h,044h,044h,0ddh,0ddh,0ddh,0ddh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 95ab  .DDD............................
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0fdh,0f5h,01fh,051h,033h,033h,033h,02ch,011h,022h,022h,022h,022h,022h,022h,022h,022h,044h,044h,044h,044h,0c1h,014h,044h,044h	; 95cb  ..........Q333,.""""""""DDDD..DD
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 95eb  ................................
	defb 014h,0feh,014h,04fh,0e1h,044h,04eh,0fdh,022h,022h,022h,022h,022h,022h,022h,022h,033h,033h,033h,033h,032h,0c1h,014h,044h,033h,033h,033h,033h,033h,033h,033h,033h	; 960b  ...O.DN.""""""""33332..D33333333
	defb 014h,044h,044h,044h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 962b  .DDD............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0d0h,0f5h,01fh,051h,01ch,0cch,0c3h,02ch,011h,033h,033h,033h,033h,033h,033h,033h,033h,044h,044h,044h,044h,0c1h,014h,044h,044h	; 964b  ..........Q...,.33333333DDDD..DD
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 966b  ................................
	defb 014h,0feh,014h,0feh,014h,044h,04eh,0fdh,051h,033h,0f5h,013h,033h,033h,033h,02ch,0cch,0cch,0cch,0cch,032h,0c1h,014h,044h,03ch,0cch,0cch,0cch,0cch,0cch,0cch,0cch	; 968b  .....DN.Q3..333,....2..D<.......
	defb 014h,044h,044h,044h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 96ab  .DDD............................
	defb 0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,000h,051h,012h,0f5h,012h,022h,022h,02ch,011h,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,044h,044h,044h,044h,011h,044h,044h,044h	; 96cb  ........Q..."",.........DDDD.DDD
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 96eb  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 970b  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 972b  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 974b  ................................

; ----------------------------------------------------------------------
; DATOS relleno_titulo: Relleno: lo que habia en la memoria al grabar la ROM
;   0x976b..0xa000  (2197 bytes)
DATA_relleno_titulo:
	defb 000h,040h,040h,020h,0efh,0ffh,0a7h,0fbh,005h,08ah,075h,03eh,0fdh,0ffh,0b7h,0eeh,000h,083h,005h,086h,0ffh,0ffh,0a1h,06dh,020h,012h,03bh,069h,0c9h,0ffh,06ah,024h	; 976b  .@@ ......u>...........m ..i..j$
	defb 02ah,018h,034h,030h,0ffh,0ffh,01ah,088h,010h,000h,002h,082h,0ffh,0ffh,0ebh,059h,0a8h,098h,0a2h,000h,0fdh,0ffh,00ch,013h,000h,002h,049h,063h,0f8h,0ffh,09ch,0c7h	; 978b  *.40...........Y..........Ic....
	defb 029h,090h,014h,041h,0ffh,0ffh,026h,046h,006h,00ch,046h,062h,0ffh,0ffh,0cfh,0c6h,042h,0a2h,03ch,012h,0dfh,0ffh,002h,079h,0c4h,0d1h,021h,083h,0e8h,0ffh,008h,003h	; 97ab  )..A..&F..Fb....B.<....y..!.....
	defb 000h,068h,052h,0c8h,0ffh,0ffh,025h,051h,007h,000h,05ch,068h,0ddh,0ffh,016h,0d0h,000h,050h,0a8h,0a4h,0ffh,0ffh,086h,0cah,049h,000h,0a2h,05bh,0f9h,0ffh,0cdh,093h	; 97cb  .hR...%Q..\h.....P......I..[....
	defb 005h,00ch,048h,02bh,0ffh,0ffh,038h,0a5h,052h,021h,064h,0b1h,0ffh,0ffh,008h,028h,008h,032h,004h,000h,0ffh,000h,0ffh,0f5h,0ffh,05eh,04bh,0b5h,0ffh,000h,0ffh,09fh	; 97eb  ..H+..8.R!d....(.2.......^K.....
	defb 0ddh,01ch,05bh,0abh,0ffh,000h,0ffh,07fh,0ffh,070h,031h,0f9h,0ffh,000h,0adh,0e7h,0efh,03bh,076h,0feh,0ffh,000h,0ffh,0d7h,0ffh,06fh,0c7h,0a2h,0ffh,000h,0fdh,0ffh	; 980b  ..[......p1.......v......o......
	defb 0ffh,09bh,0dfh,0fah,0ffh,000h,0ffh,057h,0dfh,07ah,07bh,073h,0ffh,000h,0ffh,07fh,0fbh,0f6h,0f0h,05dh,0ffh,000h,0ffh,0feh,07fh,08fh,03dh,03eh,0ffh,000h,0ffh,0dfh	; 982b  .......W.z{s.......]......=>....
	defb 0fch,091h,0bbh,06bh,0ffh,000h,0ffh,0feh,0dfh,0b3h,0cdh,0f1h,0ffh,000h,0f6h,0ffh,0ffh,03ch,0eah,0f0h,0ffh,000h,0afh,0ffh,0ffh,05ah,049h,0bfh,0ffh,000h,0ffh,0e6h	; 984b  ...k.............<.......ZI.....
	defb 0ffh,03ah,06fh,058h,0ffh,000h,0ffh,0ffh,0fbh,092h,06ch,0f2h,0ffh,000h,0ffh,0ffh,0bfh,0eah,0ffh,0ffh,0ffh,000h,0ffh,0ffh,07fh,01dh,0fah,0efh,0ffh,000h,0cfh,0f7h	; 986b  .:oX......l.....................
	defb 0fdh,0b5h,0e5h,07fh,0ffh,000h,0ffh,0b7h,0bfh,087h,05dh,0feh,0ffh,000h,0feh,0fdh,0d7h,085h,055h,0b7h,0ffh,000h,0ffh,0ffh,0ffh,077h,00fh,0f4h,0ffh,000h,0ffh,0f7h	; 988b  ..........].......U......w......
	defb 0ffh,0d5h,0e2h,0f7h,0ffh,000h,06fh,0efh,0ffh,02eh,057h,0bah,0ffh,000h,0fch,0f7h,0ffh,0bdh,0edh,055h,0ffh,000h,0feh,0ffh,0ffh,0c0h,0fbh,0eeh,0ffh,000h,0deh,0e6h	; 98ab  ......o...W........U............
	defb 0ffh,03eh,0dfh,0feh,0ffh,000h,0dfh,0ffh,0dfh,0e4h,0c3h,0f1h,0ffh,000h,0feh,077h,0ffh,0c3h,05fh,0bah,0ffh,000h,0dfh,0ffh,0b7h,0b5h,053h,0cch,0ffh,000h,0ffh,0f7h	; 98cb  .>.............w.._.......S.....
	defb 0ffh,0e9h,07fh,09ch,0ffh,000h,0efh,0feh,0ffh,00fh,0f3h,0bbh,0ffh,000h,0bfh,0efh,0ffh,05eh,09ch,0fdh,0ffh,0ffh,040h,0b4h,0e9h,010h,005h,003h,0ffh,0ffh,042h,054h	; 98eb  .................^....@.......BT
	defb 0c3h,040h,040h,090h,0ffh,0ffh,0fah,0f5h,07fh,028h,07eh,081h,0ffh,0ffh,061h,05eh,0d1h,000h,009h,010h,0ffh,0ffh,03ah,07dh,08ch,004h,004h,0c4h,0efh,0ffh,0e2h,004h	; 990b  .@@......(~...a^......:}........
	defb 05eh,025h,081h,011h,0ffh,0ffh,00ch,05ch,099h,068h,051h,049h,0ffh,0ffh,0e2h,065h,096h,010h,001h,041h,0ffh,0ffh,0c8h,097h,09eh,002h,011h,000h,0ffh,0ffh,063h,0e7h	; 992b  ^%.....\.hQI...e...A..........c.
	defb 04ch,000h,01ch,026h,0ffh,0ffh,009h,034h,0adh,070h,043h,010h,0ffh,0ffh,02dh,00fh,088h,000h,000h,021h,0ffh,0ffh,0c1h,0d4h,096h,030h,015h,064h,0ffh,0ffh,0f4h,055h	; 994b  L..&...4.pC...-....!.....0.d...U
	defb 096h,070h,000h,000h,0ffh,0ffh,090h,0d6h,050h,050h,00dh,010h,0ffh,0ffh,021h,056h,0fch,081h,020h,010h,0ffh,0ffh,0a2h,01fh,021h,040h,00ah,04ch,0feh,0ffh,07eh,044h	; 996b  .p......PP....!V.. .....!@.L..~D
	defb 0e0h,080h,001h,042h,0ffh,0ffh,05ah,07dh,00fh,042h,041h,08ah,0ffh,0ffh,0bdh,04ch,09ch,080h,000h,048h,0ffh,0ffh,048h,02fh,007h,008h,003h,02ch,0feh,0ffh,051h,0e5h	; 998b  ...B..Z}.BA....L...H..H/...,..Q.
	defb 02ah,00ah,014h,0a0h,0ffh,0ffh,086h,06fh,0b3h,002h,028h,002h,0ffh,0ffh,019h,007h,000h,021h,080h,026h,0ffh,0ffh,09ch,0b7h,04bh,001h,001h,021h,0feh,0ffh,02ah,0d5h	; 99ab  *......o..(......!.&....K..!..*.
	defb 0c5h,010h,05ah,080h,0ffh,0ffh,0f1h,0e5h,0a6h,0e0h,001h,001h,0ffh,0ffh,0a2h,075h,0a0h,040h,080h,049h,0ffh,0ffh,0e1h,047h,024h,054h,001h,03ah,0ffh,0ffh,062h,0ddh	; 99cb  ..Z............u.@.I...G$T.:..b.
	defb 0cbh,088h,0a2h,050h,0ffh,0ffh,03eh,0fdh,008h,014h,018h,01ah,0ffh,0ffh,008h,0a7h,024h,040h,000h,002h,0ffh,000h,0d7h,0fdh,0fbh,0dfh,03fh,07fh,0ffh,000h,0abh,0ech	; 99eb  ...P..>.........$@........?.....
	defb 0ffh,0feh,0cfh,0cfh,0ffh,000h,097h,0ffh,0fch,0f0h,0dfh,0fbh,0ffh,000h,0feh,0ffh,0dfh,06ah,07ah,0d4h,0ffh,000h,0ffh,0afh,0ffh,05fh,0ffh,0f4h,0ffh,000h,0bbh,0d7h	; 9a0b  .................jz......_......
	defb 0bch,0bfh,0d7h,077h,0ffh,000h,0f7h,062h,07dh,0fah,08fh,037h,0ffh,000h,07fh,0f4h,0deh,0ddh,0ffh,0f7h,0ffh,000h,0b7h,03fh,047h,0fbh,035h,0ffh,0ffh,000h,0efh,09bh	; 9a2b  ...w...b}..7...........?G.5.....
	defb 0fbh,0bah,0f1h,07eh,0ffh,000h,0f7h,0f7h,0edh,066h,0dbh,0bfh,0ffh,000h,0ebh,0f7h,07dh,0f8h,09fh,0bfh,0ffh,000h,07fh,0f9h,0f7h,037h,0ffh,0edh,0ffh,000h,0b7h,0bfh	; 9a4b  ...~.....f......}........7......
	defb 0dfh,06eh,0cfh,0e7h,0ffh,000h,0bah,0c3h,0eeh,0fdh,01fh,0ffh,0ffh,000h,0fah,0f5h,0c9h,0cfh,07eh,0b7h,0ffh,000h,0ffh,0ffh,0ffh,0f9h,0feh,0fbh,0ffh,000h,0bfh,0eeh	; 9a6b  .n................~.............
	defb 0dfh,081h,07bh,0dfh,0ffh,000h,0efh,07fh,037h,0c6h,07dh,0cbh,0ffh,000h,0efh,0fdh,07eh,0deh,0dfh,055h,0ffh,000h,0ffh,0beh,0ffh,09eh,0fbh,09bh,0ffh,000h,0fdh,0fbh	; 9a8b  ..{.....7.}.....~..U............
	defb 075h,027h,0eah,03fh,0ffh,000h,067h,0d3h,07fh,0e3h,0f3h,0bbh,0ffh,000h,0ffh,0feh,0ddh,07ah,011h,0f4h,0ffh,000h,0e7h,0ffh,0deh,0d0h,0fch,0d5h,0ffh,000h,0bfh,0b7h	; 9aab  u'.?..g..........z..............
	defb 0e7h,057h,0dfh,0bdh,0ffh,000h,0dfh,0fdh,0e7h,08dh,03eh,057h,0ffh,000h,0afh,0afh,0ffh,0bfh,079h,0d1h,0ffh,000h,0a7h,05ch,0eeh,0cfh,075h,0a1h,0ffh,000h,087h,07dh	; 9acb  .W........>W......y....\..u....}
	defb 0cfh,074h,05dh,0f9h,0ffh,000h,0f5h,0ffh,0ffh,039h,0dfh,07fh,0ffh,000h,0bfh,0e5h,0ceh,02fh,06fh,0adh,0ffh,0ffh,0c1h,023h,0a4h,044h,060h,070h,0ffh,0ffh,050h,038h	; 9aeb  .t]......9......./o....#.D`p..P8
	defb 004h,040h,006h,047h,0ffh,0ffh,00ch,000h,012h,0a2h,062h,018h,0ffh,0ffh,028h,006h,08dh,071h,006h,068h,0ffh,0ffh,045h,024h,000h,040h,009h,00ah,0ffh,0ffh,003h,070h	; 9b0b  .@.G......b...(..q.h..E$.@.....p
	defb 044h,084h,04eh,003h,0ffh,0ffh,04ah,0f2h,011h,070h,037h,0a8h,0ffh,0ffh,000h,086h,051h,0f4h,01dh,062h,0ffh,0ffh,000h,044h,049h,062h,0a1h,081h,0ffh,0ffh,0e5h,008h	; 9b2b  D.N...J..p7.....Q..b...DIb......
	defb 008h,000h,080h,082h,0ffh,0ffh,020h,0a1h,000h,047h,031h,090h,0ffh,0ffh,002h,0e4h,01ch,088h,00fh,0c6h,0ffh,0ffh,025h,045h,081h,000h,068h,006h,0ffh,0ffh,000h,048h	; 9b4b  ...... ..G1...........%E..h....H
	defb 043h,009h,046h,031h,0ffh,0ffh,004h,008h,080h,008h,00fh,008h,0ffh,0ffh,000h,04ch,0b2h,084h,0f4h,022h,0ffh,0ffh,07ch,0c0h,000h,084h,0a0h,008h,0fbh,0ffh,020h,030h	; 9b6b  C.F1...........L..."..|....... 0
	defb 001h,041h,030h,061h,0ffh,0ffh,000h,006h,003h,003h,00ah,088h,0ffh,0ffh,038h,054h,042h,080h,020h,086h,0ffh,0ffh,020h,006h,08eh,004h,004h,047h,0ffh,0ffh,000h,061h	; 9b8b  .A0a..........8TB. ... ....G...a
	defb 007h,040h,0cch,0e3h,0ffh,0ffh,0e4h,051h,003h,01bh,077h,020h,0ffh,0ffh,036h,080h,0c1h,080h,015h,0a2h,0ffh,0ffh,001h,025h,0a4h,035h,081h,044h,0ffh,0ffh,021h,0eah	; 9bab  .@.....Q..w ..6........%.5.D..!.
	defb 0c2h,00ah,030h,0a3h,0ffh,0ffh,040h,070h,010h,090h,040h,080h,0ffh,0ffh,0ech,0f0h,053h,045h,0a2h,0fbh,0ffh,0ffh,050h,055h,011h,004h,060h,014h,0ffh,0ffh,0a4h,09ah	; 9bcb  ..0...@p..@.....SE....PU..`.....
	defb 087h,040h,090h,0e3h,0ffh,0ffh,02ah,0efh,004h,071h,007h,06ah,0ffh,0ffh,011h,011h,04ch,04fh,005h,001h,0ffh,000h,0fbh,0ffh,0dfh,0ebh,068h,05fh,0ffh,000h,09fh,0fdh	; 9beb  .@....*..q.j....LO........h_....
	defb 0bfh,0aeh,0f9h,0d7h,0ffh,000h,0ffh,0ffh,0fbh,079h,0fbh,073h,0ffh,000h,05fh,0bfh,0d7h,08eh,0f7h,0d5h,0ffh,000h,0ffh,06ch,0dfh,0bdh,0fah,07fh,0ffh,000h,0fbh,09fh	; 9c0b  .........y.s.._........l........
	defb 0fbh,009h,07bh,0cdh,0ffh,000h,0fdh,0ffh,07fh,0d3h,07ch,0dch,0ffh,000h,0beh,0fdh,07fh,057h,0ffh,0dch,0ffh,000h,0f7h,0ffh,0fdh,052h,0dfh,059h,07fh,000h,04fh,0afh	; 9c2b  ..{.......|......W.......R.Y..O.
	defb 07dh,0fdh,07dh,0f9h,0ffh,000h,0feh,0edh,077h,0d7h,0adh,0ech,0ffh,000h,0ffh,0ffh,0ffh,0afh,0efh,0b7h,0ffh,000h,0beh,0bbh,0ffh,07fh,0bdh,09dh,07fh,000h,0fbh,0f7h	; 9c4b  }.}.....w.......................
	defb 03fh,0ddh,07ch,06dh,0ffh,000h,0afh,0f7h,0afh,07ah,0d9h,015h,0ffh,020h,0ffh,0bfh,0efh,0a7h,0deh,074h,0ffh,000h,0ffh,077h,0ddh,00ah,09bh,0cbh,0ffh,000h,0e7h,0eeh	; 9c6b  ?.|m.....z... .....t...w........
	defb 0e7h,0fah,0fdh,00dh,0ffh,000h,0ffh,0efh,07fh,0b5h,0cah,070h,0ffh,000h,0ffh,06dh,06fh,0f9h,0ddh,092h,0ffh,000h,05fh,0afh,0bfh,0afh,05ah,087h,0ffh,000h,0efh,03eh	; 9c8b  ...........p...mo....._...Z....>
	defb 075h,0ceh,0beh,07bh,0ffh,000h,0bbh,07fh,0bdh,0c3h,0f5h,0edh,0ffh,000h,0ffh,0ffh,0ebh,0d7h,06eh,06eh,0ffh,000h,0dfh,07eh,07eh,0f6h,04fh,0d2h,07fh,000h,0e5h,0ffh	; 9cab  u..{..............nn...~~.O.....
	defb 0ffh,0bdh,07fh,073h,0ffh,000h,0ffh,0ffh,0dbh,07ch,0cdh,0e2h,07fh,000h,0ffh,0feh,07fh,0afh,0ffh,078h,07fh,000h,0ffh,0ffh,0edh,0fdh,05dh,0ach,0ffh,000h,0bfh,0fdh	; 9ccb  ...s.....|.........x......].....
	defb 0f7h,03bh,0bfh,07ch,07fh,000h,0bfh,0fdh,06fh,0deh,0cfh,0d5h,0ffh,000h,07fh,0ddh,07fh,0f4h,09bh,07fh,0ffh,0ffh,041h,002h,026h,084h,09bh,010h,0edh,0ffh,061h,05eh	; 9ceb  ...|....o.............A.&.....a^
	defb 012h,011h,06ah,0f0h,0ffh,0ffh,0c6h,091h,040h,030h,074h,080h,0f9h,0ffh,01bh,08dh,030h,010h,008h,080h,0ffh,0ffh,089h,087h,071h,00bh,040h,01dh,07ah,0ffh,031h,02dh	; 9d0b  ..j.....@0t.....0.......q.@.z.1-
	defb 001h,080h,011h,000h,0ffh,0ffh,0eah,0dfh,024h,005h,025h,091h,0dfh,0ffh,07bh,073h,010h,031h,008h,042h,07fh,0ffh,01eh,02ch,0a9h,014h,0a0h,09ch,0d0h,0ffh,085h,0beh	; 9d2b  ........$.%...{s.1.B...,........
	defb 040h,004h,06ch,0c4h,07fh,0ffh,085h,0ech,043h,003h,05ah,015h,0fdh,0ffh,04dh,0aeh,051h,090h,008h,006h,0ffh,0ffh,0f7h,0c1h,082h,000h,044h,050h,0e5h,0ffh,060h,0fah	; 9d4b  @.l.....C.Z...M.Q.........DP..`.
	defb 050h,000h,058h,0c0h,0feh,0ffh,0dfh,08bh,006h,0a0h,084h,001h,0ffh,0ffh,012h,06bh,00ah,026h,044h,0c0h,0ffh,0ffh,0cbh,02ah,052h,009h,002h,08ch,00ah,0ffh,010h,0f2h	; 9d6b  P.X............k.&D....*R.......
	defb 080h,020h,001h,051h,07eh,0ffh,01dh,0e4h,034h,020h,012h,0cbh,0fdh,0ffh,089h,003h,00ch,000h,090h,058h,0ffh,0ffh,0fbh,030h,014h,080h,034h,060h,0feh,0ffh,009h,0abh	; 9d8b  . .Q~...4 .........X...0..4`....
	defb 001h,000h,080h,000h,0dfh,0ffh,0ach,02fh,001h,018h,0e1h,014h,0dfh,0ffh,025h,070h,00dh,000h,000h,028h,0ffh,0ffh,02fh,004h,0e0h,0c0h,008h,064h,0fch,0ffh,0eah,03ah	; 9dab  ......./......%p...(../....d...:
	defb 022h,010h,000h,020h,07fh,0ffh,0d2h,03dh,0a0h,040h,082h,068h,0fdh,0ffh,01eh,0bdh,040h,084h,002h,000h,0ffh,0ffh,099h,085h,014h,022h,085h,000h,07eh,0ffh,01ah,09bh	; 9dcb  ".. ...=.@.h....@........"..~...
	defb 084h,096h,04eh,061h,0ffh,0ffh,050h,0cch,04bh,08ch,0c0h,060h,07eh,0ffh,009h,030h,080h,088h,000h,040h,0ffh,000h,0fah,0ffh,0afh,0ffh,0f8h,07dh,0ffh,000h,0cfh,0ffh	; 9deb  ..Na..P.K..`~..0...@.......}....
	defb 07ah,09dh,04fh,09eh,0ffh,000h,03fh,0dfh,07bh,05bh,0fbh,064h,0ffh,000h,0ffh,0dah,0c1h,00fh,0e7h,05eh,0ffh,000h,02fh,06dh,0bch,0f9h,0dfh,0ebh,0ffh,000h,0bfh,0b7h	; 9e0b  z.O...?.{[.d.......^../m........
	defb 0feh,0efh,055h,0b9h,0ffh,000h,0e7h,06fh,0feh,093h,0ebh,0f7h,07fh,000h,0f7h,04fh,0b0h,0f5h,01eh,0a6h,0ffh,000h,08fh,0e7h,07ah,06fh,0cfh,0ffh,0ffh,020h,0cfh,007h	; 9e2b  ..U....o.......O........zo... ..
	defb 07fh,0dah,0d3h,03eh,07fh,000h,017h,0eeh,09ch,077h,0f5h,073h,0ffh,004h,0bdh,09fh,05dh,07ah,0ffh,0fbh,0ffh,000h,07dh,0aah,0cfh,05dh,03fh,0aeh,0ffh,000h,03ah,0cdh	; 9e4b  ...>.....w.s....]z....}..]?...:.
	defb 077h,03fh,0fbh,0fch,0ffh,000h,09bh,0efh,0f9h,0beh,095h,03fh,0ffh,000h,0eeh,0ffh,07fh,07eh,0fdh,077h,0ffh,000h,089h,07fh,0fch,0ffh,07fh,0fbh,07fh,000h,09fh,06bh	; 9e6b  w?.........?.....~.w...........k
	defb 0b3h,06ah,0f9h,0beh,0ffh,000h,0bdh,0efh,05fh,0a4h,02ch,0ceh,0ffh,000h,0efh,064h,0bfh,076h,0e6h,0c2h,0ffh,000h,037h,0bfh,0bdh,0b7h,0ffh,07fh,0ffh,004h,0b5h,09fh	; 9e8b  .j......_.,....d.v....7.........
	defb 07bh,0ffh,0beh,0ffh,07fh,000h,0ffh,0bfh,07dh,0ffh,0ffh,0bbh,0ffh,000h,0d9h,02eh,07dh,0eeh,0ffh,0bfh,0ffh,000h,0fbh,06fh,07fh,038h,077h,06fh,07fh,000h,0bdh,04bh	; 9eab  {.......}.......}......o.8wo...K
	defb 0b9h,07fh,0dbh,067h,0ffh,000h,0aeh,0a7h,0fdh,069h,08bh,0bfh,07fh,000h,097h,03fh,07dh,093h,0afh,07eh,07fh,000h,0ffh,0ffh,05fh,07fh,0dbh,0f1h,0ffh,004h,097h,0fah	; 9ecb  ...g.....i.....?}..~...._.......
	defb 051h,00eh,0fdh,015h,0ffh,000h,079h,07fh,07dh,0f5h,0dfh,0edh,0ffh,000h,03dh,0fdh,06fh,0bbh,077h,03eh,07fh,0ffh,052h,004h,002h,000h,024h,008h,06fh,0ffh,008h,0c1h	; 9eeb  Q.....y.}.....=.o.w>..R...$.o...
	defb 000h,0d2h,044h,087h,0ffh,0ffh,0f4h,020h,000h,050h,098h,008h,0fdh,0ffh,08eh,0c2h,002h,000h,0fah,010h,0ffh,0ffh,082h,046h,064h,004h,090h,0a0h,0ffh,0ffh,014h,040h	; 9f0b  ..D.... .P.............Fd......@
	defb 00ah,090h,022h,040h,0ffh,0ffh,012h,0c1h,088h,006h,08bh,006h,0ffh,0ffh,008h,054h,008h,024h,0c1h,05ch,0ffh,0ffh,002h,021h,000h,080h,005h,062h,0feh,0ffh,055h,0a7h	; 9f2b  .."@...........T.$.\...!...b..U.
	defb 091h,00ch,036h,089h,0ffh,0ffh,09bh,044h,0c1h,0a0h,0ceh,002h,07fh,0ffh,029h,0c1h,080h,015h,0c7h,098h,0ffh,0ffh,0d3h,022h,029h,090h,023h,0b2h,0ffh,0ffh,080h,048h	; 9f4b  ..6....D......)........").#....H
	defb 040h,0a0h,0c8h,008h,0ffh,0ffh,00ah,042h,040h,072h,00eh,0c3h,0ffh,0ffh,026h,0b3h,0c0h,027h,00eh,080h,0ffh,0ffh,0a3h,0a4h,000h,0e2h,080h,0f1h,0feh,0ffh,088h,004h	; 9f6b  @......B@r....&..'..............
	defb 000h,017h,036h,0a0h,07fh,0ffh,053h,0c7h,020h,012h,04ch,0a0h,0ffh,0ffh,000h,084h,001h,080h,089h,0a4h,0ffh,0ffh,08fh,09ah,088h,000h,012h,000h,07fh,0ffh,082h,068h	; 9f8b  ..6...S. .L....................h
	defb 08ch,0e0h,01ch,0a6h,0ffh,0ffh,017h,0e3h,000h,033h,072h,050h,0ffh,0ffh,030h,011h,008h,0a0h,0b2h,06dh,07fh,0ffh,001h,063h,060h,016h,0a5h,018h,0ffh,0ffh,0f2h,0c9h	; 9fab  .........3rP..0....m...c`.......
	defb 020h,000h,0b6h,0d0h,0ffh,0ffh,05ch,000h,000h,00ah,04ah,008h,0fdh,0ffh,090h,029h,010h,043h,05bh,012h,0ffh,0ffh,0b5h,047h,000h,003h,000h,002h,07fh,0ffh,028h,061h	; 9fcb   .....\...J....).C[....G......(a
	defb 020h,032h,082h,080h,07fh,0ffh,0c9h,099h,086h,022h,0e4h,090h,07fh,0ffh,042h,022h,001h,040h,002h,000h,0ffh	; 9feb   2......."....B".@...

; ======================================================================
; CODIGO 0xa000..0xa1c4  (452 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL FINAL =====
; ----------------------------------------------------------------------
final:		; Los grises, el recuadro, la fotografia y su marco
	call grises		;a000   ; Ocho grises en los colores 0 a 7
	call recuadro_gracias		;a003   ; Borra la pagina y pone el recuadro rojo de la derecha
	call pinta_final		;a006   ; La fotografia, de 128 x 106, en
	call marco_final		;a009   ; El marco de la fotografia
	ret			;a00c
pinta_final:		; La fotografia, de 128 x 106, en (8, 8) de la pagina 1
	ld a,004h		;a00d
	ld (0c8f0h),a		;a00f   ; el sitio
	ld a,008h		;a012
	ld (0c8f1h),a		;a014   ; la linea
	in a,(098h)		;a017
	ld a,002h		;a019   ; R#14 = 2: la pagina 1
	out (099h),a		;a01b
	ld a,08eh		;a01d
	out (099h),a		;a01f   ; R#14 = 2
	ld hl,0a1c4h		;a021   ; 106 lineas
	ld e,06ah		;a024
L_A026:
	ld a,(0c8f1h)		;a026   ; la linea
	ld d,a			;a029
	srl d		;a02a   ; una linea son 128 bytes: segun sea par o impar
	jr nc,L_A036		;a02c
	ld a,(0c8f0h)		;a02e   ; el sitio
	add a,080h		;a031
	jp L_A039		;a033
L_A036:
	ld a,(0c8f0h)		;a036   ; el sitio
L_A039:
	out (099h),a		;a039
	ld a,d			;a03b
	add a,040h		;a03c
	out (099h),a		;a03e
	ld c,040h		;a040   ; 64 bytes por linea
L_A042:
	ld a,(hl)			;a042
	out (098h),a		;a043   ; a la VRAM
	inc hl			;a045
	dec c			;a046
	jp nz,L_A042		;a047
	ld a,(0c8f1h)		;a04a   ; la linea
	inc a			;a04d
	ld (0c8f1h),a		;a04e   ; la linea
	dec e			;a051
	jp nz,L_A026		;a052
	ret			;a055
grises:		; Ocho grises en los colores 0 a 7; los demas no los toca
	ld c,008h		;a056
	ld b,000h		;a058
L_A05A:
	ld a,b			;a05a   ; 0x00, 0x11... 0x77: rojo, verde y azul iguales; la mitad de abajo del numero es el color
	and 00fh		;a05b
	out (099h),a		;a05d
	ld a,090h		;a05f
	out (099h),a		;a061   ; R#16
	ld a,b			;a063
	out (09ah),a		;a064   ; un byte de la paleta
	ld a,b			;a066
	and 00fh		;a067
	out (09ah),a		;a069   ; un byte de la paleta
	ld a,b			;a06b
	add a,011h		;a06c
	ld b,a			;a06e
	dec c			;a06f
	jr nz,L_A05A		;a070
	ret			;a072
recuadro_gracias:		; Borra la pagina y pone el recuadro rojo de la derecha
	call espera_final		;a073   ; Espera a que acabe la orden del VDP
	ld a,020h		;a076   ; R#1 = 0x20: pantalla apagada mientras pinta
	out (099h),a		;a078
	ld a,081h		;a07a
	out (099h),a		;a07c   ; R#1 = 32
	ld a,03fh		;a07e   ; R#2 = 0x3F
	out (099h),a		;a080
	ld a,082h		;a082
	out (099h),a		;a084   ; R#2 = 63
	ld a,001h		;a086
	ld (0c8a4h),a		;a088   ; pagina de la VRAM
	call borra_final		;a08b   ; Rellena la pagina
	ld a,098h		;a08e
	ld (0c8a2h),a		;a090   ; X
	ld a,040h		;a093
	ld (0c8a3h),a		;a095   ; Y
	ld a,001h		;a098
	ld (0c8a4h),a		;a09a   ; pagina de la VRAM
	ld a,058h		;a09d
	ld (0c8a5h),a		;a09f   ; ancho
	ld a,018h		;a0a2
	ld (0c8a6h),a		;a0a4   ; alto
	ld a,088h		;a0a7
	ld (0c8a7h),a		;a0a9   ; color
	ld a,000h		;a0ac
	ld (0c8a8h),a		;a0ae   ; direccion
	call rectangulo_final		;a0b1   ; HMMV
	ld a,098h		;a0b4
	ld (0c8f3h),a		;a0b6   ; izquierda del recuadro
	ld a,040h		;a0b9
	ld (0c8f4h),a		;a0bb   ; arriba
	ld a,0f0h		;a0be
	ld (0c8f5h),a		;a0c0   ; derecha
	ld a,058h		;a0c3
	ld (0c8f6h),a		;a0c5   ; abajo
	call rayas_final		;a0c8   ; Las cuatro rayas de un recuadro
	call espera_final		;a0cb   ; Espera a que acabe la orden del VDP
	ld a,060h		;a0ce
	out (099h),a		;a0d0
	ld a,081h		;a0d2
	out (099h),a		;a0d4   ; R#1 = 96
	ret			;a0d6
marco_final:		; El marco de la fotografia
	ld a,008h		;a0d7
	ld (0c8f3h),a		;a0d9   ; izquierda del recuadro
	ld a,008h		;a0dc
	ld (0c8f4h),a		;a0de   ; arriba
	ld a,088h		;a0e1
	ld (0c8f5h),a		;a0e3   ; derecha
	ld a,072h		;a0e6
	ld (0c8f6h),a		;a0e8   ; abajo
	call rayas_final		;a0eb   ; Las cuatro rayas de un recuadro
	ret			;a0ee
borra_final:		; Rellena la pagina
	ld a,000h		;a0ef
	ld (0c8a2h),a		;a0f1   ; X
	ld (0c8a3h),a		;a0f4   ; Y
	ld a,000h		;a0f7
	ld (0c8a5h),a		;a0f9   ; ancho
	ld a,0d3h		;a0fc
	ld (0c8a6h),a		;a0fe   ; alto
	ld a,000h		;a101
	ld (0c8a7h),a		;a103   ; color
	ld a,000h		;a106
	ld (0c8a8h),a		;a108   ; direccion
	call rectangulo_final		;a10b   ; HMMV
	ret			;a10e
rayas_final:		; Las cuatro rayas de un recuadro
	ld a,(0c8f3h)		;a10f   ; izquierda del recuadro
	ld (0c8a2h),a		;a112   ; X
	ld b,a			;a115
	ld a,(0c8f5h)		;a116   ; derecha
	sub b			;a119
	ld (0c8a5h),a		;a11a   ; ancho
	ld a,(0c8f4h)		;a11d   ; arriba
	ld (0c8a3h),a		;a120   ; Y
	xor a			;a123
	ld (0c8a6h),a		;a124   ; alto
	ld (0c8a8h),a		;a127   ; direccion
	dec a			;a12a
	ld (0c8a7h),a		;a12b   ; color
	call linea_final		;a12e   ; LINE
	ld a,(0c8f6h)		;a131   ; abajo
	ld (0c8a3h),a		;a134   ; Y
	call linea_final		;a137   ; LINE
	ld a,(0c8f4h)		;a13a   ; arriba
	ld b,a			;a13d
	ld a,(0c8f6h)		;a13e   ; abajo
	sub b			;a141
	ld (0c8a5h),a		;a142   ; ancho
	ld a,(0c8f4h)		;a145   ; arriba
	ld (0c8a3h),a		;a148   ; Y
	ld a,001h		;a14b
	ld (0c8a8h),a		;a14d   ; direccion
	call linea_final		;a150   ; LINE
	ld a,(0c8f5h)		;a153   ; derecha
	ld (0c8a2h),a		;a156   ; X
	call linea_final		;a159   ; LINE
	ret			;a15c
espera_final:		; Espera a que acabe la orden del VDP
	ld a,002h		;a15d
	out (099h),a		;a15f
	ld a,08fh		;a161
	out (099h),a		;a163   ; R#15 = 2
	in a,(099h)		;a165   ; el registro de estado
	and 001h		;a167
	jp nz,espera_final		;a169   ; Espera a que acabe la orden del VDP
	xor a			;a16c
	out (099h),a		;a16d
	ld a,08fh		;a16f
	out (099h),a		;a171   ; R#15 = 0
	in a,(099h)		;a173   ; el registro de estado
	ret			;a175
linea_final:		; LINE
	call prepara_final		;a176   ; Los nueve registros comunes
	ld a,070h		;a179
	out (09bh),a		;a17b   ; R#46, la orden
	call espera_final		;a17d   ; Espera a que acabe la orden del VDP
	ret			;a180
rectangulo_final:		; HMMV
	call prepara_final		;a181   ; Los nueve registros comunes
	ld a,0c0h		;a184
	out (09bh),a		;a186   ; R#46, la orden
	call espera_final		;a188   ; Espera a que acabe la orden del VDP
	ret			;a18b
prepara_final:		; Los nueve registros comunes
	call espera_final		;a18c   ; Espera a que acabe la orden del VDP
	ld a,024h		;a18f
	out (099h),a		;a191
	ld a,091h		;a193
	out (099h),a		;a195   ; R#17 = 36
	ld a,(0c8a2h)		;a197   ; X
	out (09bh),a		;a19a   ; R#36, DX, baja
	xor a			;a19c
	out (09bh),a		;a19d   ; R#37, DX, alta
	ld a,(0c8a3h)		;a19f   ; Y
	out (09bh),a		;a1a2   ; R#38, DY, baja
	ld a,(0c8a4h)		;a1a4   ; pagina de la VRAM
	out (09bh),a		;a1a7   ; R#39, DY: la pagina
	ld a,(0c8a5h)		;a1a9   ; ancho
	out (09bh),a		;a1ac   ; R#40, NX, baja
	xor a			;a1ae
	out (09bh),a		;a1af   ; R#41, NX, alta
	ld a,(0c8a6h)		;a1b1   ; alto
	out (09bh),a		;a1b4   ; R#42, NY, baja
	xor a			;a1b6
	out (09bh),a		;a1b7   ; R#43, NY, alta
	ld a,(0c8a7h)		;a1b9   ; color
	out (09bh),a		;a1bc   ; R#44, el color
	ld a,(0c8a8h)		;a1be   ; direccion
	out (09bh),a		;a1c1   ; R#45, hacia donde
	ret			;a1c3

; ----------------------------------------------------------------------
; DATOS foto_final: 128 x 106 puntos de 4 bits
;   0xa1c4..0xbc44  (6784 bytes)
DATA_foto_final:
	defb 055h,055h,056h,055h,056h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,077h,076h,066h,044h,054h,044h,044h,044h,044h,045h,044h,044h,032h,011h,010h,000h	; a1c4  UUVUVfffffffffffwvfDTDDDDEDD2...
	defb 011h,011h,000h,001h,011h,001h,011h,000h,000h,000h,000h,001h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a1e4  ................................
	defb 055h,055h,055h,055h,056h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,067h,067h,066h,054h,044h,054h,044h,044h,044h,044h,054h,054h,043h,033h,021h,001h,001h	; a204  UUUUVffffffffffggfTDTDDDDTTC3!..
	defb 011h,010h,010h,001h,011h,000h,011h,000h,000h,000h,000h,011h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a224  ................................
	defb 055h,055h,055h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,067h,076h,066h,064h,044h,044h,044h,044h,044h,044h,044h,054h,044h,043h,023h,021h,011h,000h	; a244  UUUfffffffffffgvfdDDDDDDDTDC#!..
	defb 000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,011h,010h,011h,000h,001h,000h	; a264  ................................
	defb 055h,055h,055h,065h,055h,066h,066h,066h,066h,066h,066h,066h,066h,066h,067h,067h,066h,054h,044h,044h,044h,044h,044h,044h,044h,044h,044h,032h,024h,032h,011h,010h	; a284  UUUeUfffffffffggfTDDDDDDDDD2$2..
	defb 000h,011h,000h,000h,000h,000h,000h,000h,000h,000h,010h,000h,000h,001h,000h,001h,000h,000h,000h,000h,010h,000h,000h,000h,000h,011h,011h,010h,000h,000h,000h,000h	; a2a4  ................................
	defb 055h,055h,055h,055h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,065h,044h,044h,044h,044h,044h,044h,044h,044h,044h,054h,032h,013h,043h,021h,011h	; a2c4  UUUUffffffffffffeDDDDDDDDDT2.C!.
	defb 000h,011h,000h,010h,010h,000h,000h,000h,000h,000h,000h,001h,011h,011h,000h,001h,000h,010h,000h,000h,000h,000h,000h,000h,000h,012h,021h,011h,011h,000h,000h,010h	; a2e4  ..........................!.....
	defb 055h,055h,055h,055h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,067h,066h,055h,044h,044h,044h,044h,044h,044h,044h,044h,034h,055h,032h,012h,033h,021h,010h	; a304  UUUUffffffffffgfUDDDDDDDD4U2.3!.
	defb 000h,011h,010h,000h,000h,000h,000h,000h,000h,000h,001h,001h,012h,011h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,012h,021h,021h,011h,010h,010h,010h	; a324  ..........................!!....
	defb 055h,055h,056h,056h,056h,066h,066h,066h,066h,066h,066h,066h,066h,067h,076h,065h,055h,044h,044h,044h,044h,044h,044h,044h,044h,045h,054h,033h,022h,034h,031h,011h	; a344  UUVVVffffffffgveUDDDDDDDDET3"41.
	defb 001h,011h,010h,000h,000h,000h,000h,001h,000h,000h,000h,000h,022h,011h,011h,011h,011h,000h,000h,000h,001h,000h,001h,000h,001h,012h,021h,011h,011h,011h,011h,010h	; a364  ............".............!.....
	defb 055h,056h,056h,066h,066h,066h,066h,066h,066h,066h,066h,067h,067h,067h,065h,054h,044h,044h,044h,044h,044h,043h,044h,044h,044h,045h,054h,033h,022h,044h,032h,022h	; a384  UVVffffffffgggeTDDDDDCDDDET3"D2"
	defb 011h,011h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,012h,021h,021h,011h,021h,010h,001h,001h,001h,011h,011h,011h,011h,011h,021h,012h,012h,011h,011h,011h	; a3a4  .............!!.!.........!.....
	defb 055h,056h,065h,066h,066h,066h,066h,066h,066h,066h,066h,067h,067h,076h,064h,054h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,055h,043h,023h,043h,032h,021h	; a3c4  UVeffffffffggvdTDDDDDDDDDDUC#C2!
	defb 010h,010h,000h,000h,001h,000h,001h,000h,000h,000h,000h,000h,012h,032h,022h,022h,021h,011h,000h,010h,011h,011h,011h,011h,011h,011h,012h,012h,032h,021h,011h,011h	; a3e4  .............2""!...........2!..
	defb 055h,055h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,076h,065h,044h,055h,044h,044h,044h,044h,044h,044h,044h,044h,044h,054h,055h,043h,023h,043h,033h,011h	; a404  UUffffffffffveDUDDDDDDDDDTUC#C3.
	defb 011h,001h,000h,001h,000h,000h,010h,010h,010h,001h,000h,010h,002h,032h,032h,033h,022h,021h,011h,011h,011h,021h,022h,011h,011h,011h,001h,022h,022h,011h,011h,011h	; a424  .............223"!...!"....""...
	defb 055h,055h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,054h,045h,054h,044h,044h,044h,044h,044h,044h,044h,044h,044h,043h,045h,054h,034h,043h,033h,011h	; a444  UUfffffffffffTETDDDDDDDDDCET4C3.
	defb 010h,000h,010h,000h,000h,010h,000h,000h,000h,000h,011h,001h,012h,022h,023h,022h,032h,032h,022h,012h,022h,022h,022h,021h,011h,011h,011h,022h,022h,021h,012h,021h	; a464  ............."#"22"."""!...""!.!
	defb 055h,066h,066h,066h,066h,066h,066h,066h,066h,066h,076h,066h,065h,054h,055h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,035h,054h,044h,043h,032h,011h	; a484  UfffffffffvfeTUDDDDDDDDDDD5TDC2.
	defb 010h,010h,000h,000h,000h,000h,000h,000h,000h,000h,011h,011h,012h,022h,023h,032h,023h,032h,022h,022h,033h,022h,032h,021h,011h,011h,011h,023h,022h,021h,022h,011h	; a4a4  ............."#2#2""3"2!...#"!".
	defb 056h,056h,066h,066h,066h,066h,066h,066h,066h,066h,076h,065h,044h,055h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,045h,055h,055h,043h,022h,021h	; a4c4  VVffffffffveDUDDDDDDDDDDDDEUUC"!
	defb 000h,000h,000h,000h,000h,000h,000h,000h,010h,000h,011h,011h,012h,022h,024h,032h,023h,033h,022h,022h,033h,023h,032h,022h,021h,012h,011h,033h,032h,021h,022h,021h	; a4e4  ............."$2#3""3#2"!..32!"!
	defb 055h,065h,066h,066h,066h,066h,066h,066h,066h,066h,066h,055h,054h,045h,044h,044h,044h,044h,044h,044h,034h,044h,044h,044h,044h,044h,045h,065h,055h,043h,021h,021h	; a504  UefffffffffUTEDDDDDD4DDDDDEeUC!!
	defb 001h,011h,000h,000h,001h,010h,010h,011h,001h,010h,011h,011h,012h,022h,023h,032h,023h,033h,032h,022h,023h,022h,033h,022h,022h,022h,022h,023h,022h,022h,021h,011h	; a524  ............."#2#32"#"3""""#""!.
	defb 056h,066h,066h,066h,066h,066h,066h,066h,066h,066h,054h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,054h,045h,044h,055h,055h,054h,032h,011h,011h	; a544  VfffffffffTDDDDDDDDDDDDTEDUUT2..
	defb 011h,000h,000h,000h,000h,001h,010h,001h,010h,010h,011h,011h,012h,022h,033h,032h,033h,033h,032h,022h,023h,022h,022h,023h,022h,012h,022h,032h,022h,022h,011h,011h	; a564  ............."32332"#""#"."2""..
	defb 056h,066h,066h,066h,066h,066h,066h,066h,066h,065h,055h,054h,044h,034h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,054h,045h,055h,055h,054h,032h,011h,000h	; a584  VffffffffeUTD4DDDDDDDDDDTEUUT2..
	defb 000h,000h,000h,010h,000h,010h,001h,010h,010h,000h,021h,021h,012h,021h,043h,033h,033h,033h,033h,033h,033h,032h,022h,023h,022h,022h,034h,032h,022h,012h,011h,021h	; a5a4  ..........!!.!C3333332"#""42"..!
	defb 056h,066h,066h,066h,066h,066h,066h,066h,066h,054h,044h,044h,044h,044h,044h,044h,044h,045h,054h,045h,045h,044h,045h,055h,055h,045h,055h,055h,043h,032h,011h,010h	; a5c4  VffffffffTDDDDDDDETEEDEUUEUUC2..
	defb 010h,001h,001h,010h,010h,001h,000h,012h,011h,011h,011h,021h,012h,032h,043h,032h,033h,033h,033h,023h,032h,032h,022h,022h,032h,032h,032h,022h,021h,011h,012h,011h	; a5e4  ...........!.2C2333#22""222"!...
	defb 056h,066h,066h,066h,066h,066h,066h,066h,055h,054h,054h,044h,044h,044h,044h,034h,044h,044h,044h,045h,044h,045h,044h,055h,055h,044h,055h,045h,045h,043h,022h,011h	; a604  VfffffffUTTDDDD4DDDEDEDUUDUEEC".
	defb 011h,011h,010h,000h,000h,000h,010h,013h,022h,011h,022h,012h,022h,022h,033h,033h,032h,033h,033h,033h,023h,033h,034h,033h,023h,021h,022h,033h,022h,011h,012h,021h	; a624  ........".".""332333#343#!"3"..!
	defb 066h,066h,066h,066h,066h,066h,066h,065h,044h,044h,044h,044h,044h,034h,034h,034h,044h,054h,044h,044h,045h,055h,045h,045h,054h,044h,054h,055h,055h,044h,023h,011h	; a644  fffffffeDDDDD444DTDDEUEETDTUUD#.
	defb 011h,000h,001h,000h,001h,011h,000h,013h,033h,022h,032h,012h,033h,033h,033h,042h,023h,033h,033h,033h,033h,044h,033h,023h,022h,022h,012h,022h,021h,011h,011h,011h	; a664  ........3"2.333B#3333D3#""."!...
	defb 066h,066h,066h,066h,066h,066h,065h,054h,044h,054h,044h,045h,044h,044h,033h,044h,044h,044h,044h,054h,045h,045h,045h,045h,054h,045h,054h,055h,055h,043h,022h,021h	; a684  ffffffeTDTDEDD3DDDDTEEEETETUUC"!
	defb 000h,010h,010h,000h,011h,001h,011h,001h,044h,033h,032h,023h,033h,033h,045h,033h,033h,033h,032h,023h,034h,044h,033h,023h,033h,013h,021h,012h,012h,011h,012h,012h	; a6a4  ........D32#33E3332#4D3#3.!.....
	defb 056h,066h,066h,066h,066h,066h,054h,044h,045h,045h,044h,054h,044h,044h,044h,044h,045h,055h,044h,045h,044h,044h,054h,055h,054h,044h,054h,033h,044h,042h,021h,021h	; a6c4  VfffffTDEEDTDDDDEUDEDDTUTDT3DB!!
	defb 011h,011h,000h,001h,011h,012h,022h,010h,034h,043h,033h,034h,034h,033h,033h,033h,032h,033h,033h,033h,043h,043h,033h,032h,021h,013h,022h,021h,012h,022h,012h,012h	; a6e4  ......".4C3443332333CC32!."!."..
	defb 066h,066h,066h,066h,066h,065h,045h,055h,055h,055h,055h,044h,044h,044h,044h,045h,055h,054h,044h,044h,054h,044h,044h,054h,054h,054h,054h,043h,033h,022h,011h,011h	; a704  fffffeEUUUUDDDDEUTDDTDDTTTTC3"..
	defb 001h,011h,001h,011h,022h,022h,021h,011h,013h,033h,033h,033h,033h,043h,031h,033h,033h,033h,032h,023h,042h,013h,033h,023h,032h,022h,012h,001h,012h,022h,022h,012h	; a724  ....""!..3333C13332#B.3#2"..."".
	defb 056h,066h,066h,066h,066h,055h,045h,055h,055h,055h,044h,044h,044h,045h,044h,054h,044h,044h,044h,055h,044h,044h,054h,044h,054h,045h,054h,032h,021h,011h,011h,011h	; a744  VffffUEUUUDDDEDTDDDUDDTDTET2!...
	defb 011h,011h,011h,011h,022h,043h,021h,011h,023h,033h,043h,033h,034h,044h,032h,033h,033h,033h,033h,021h,032h,022h,033h,032h,023h,032h,012h,011h,021h,021h,021h,011h	; a764  ...."C!.#3C34D23333!2"32#2..!!!.
	defb 066h,066h,066h,066h,065h,054h,045h,045h,055h,055h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,045h,054h,055h,054h,021h,011h,010h,011h,011h	; a784  ffffeTEEUUDDDDDDDDDDDDDETUT!....
	defb 012h,011h,012h,032h,033h,044h,032h,033h,044h,044h,033h,032h,043h,034h,032h,024h,033h,033h,032h,032h,022h,012h,034h,022h,022h,032h,021h,031h,011h,022h,021h,011h	; a7a4  ...23D23DD32C42$3322".4""2!1."!.
	defb 066h,066h,066h,065h,055h,054h,055h,055h,055h,055h,044h,044h,054h,034h,044h,034h,044h,034h,044h,045h,044h,045h,044h,055h,054h,055h,054h,022h,011h,011h,011h,010h	; a7c4  fffeUTUUUUDDT4D4D4DEDEDUTUT"....
	defb 011h,022h,022h,033h,034h,044h,042h,033h,044h,044h,032h,031h,033h,033h,032h,033h,043h,033h,033h,012h,013h,011h,034h,011h,022h,023h,022h,031h,011h,011h,021h,011h	; a7e4  .""34DB3DD213323C33...4."#"1..!.
	defb 066h,066h,065h,055h,044h,044h,055h,055h,055h,055h,054h,044h,044h,043h,044h,044h,044h,044h,044h,045h,044h,045h,055h,055h,044h,045h,044h,032h,011h,011h,011h,000h	; a804  ffeUDDUUUUTDDCDDDDDEDEUUDED2....
	defb 001h,024h,034h,033h,043h,034h,042h,034h,034h,045h,032h,021h,034h,032h,033h,022h,043h,033h,033h,022h,022h,022h,052h,022h,012h,022h,032h,022h,021h,012h,021h,010h	; a824  .$43C4B44E2!423"C33"""R"."2"!.!.
	defb 066h,066h,054h,044h,044h,044h,055h,055h,055h,054h,044h,044h,044h,033h,044h,034h,044h,044h,044h,054h,044h,044h,055h,044h,044h,045h,043h,043h,011h,010h,011h,011h	; a844  ffTDDDUUUTDDD3D4DDDTDDUDDECC....
	defb 011h,014h,045h,043h,044h,034h,043h,034h,013h,035h,031h,024h,033h,022h,033h,023h,044h,034h,033h,011h,032h,030h,041h,021h,013h,032h,023h,021h,010h,012h,011h,011h	; a864  ..ECD4C4.51$3"3#D43.20A!.2#!....
	defb 066h,055h,044h,044h,044h,055h,055h,055h,055h,044h,044h,044h,044h,034h,044h,044h,044h,044h,045h,044h,044h,055h,054h,044h,044h,055h,042h,042h,020h,000h,011h,010h	; a884  fUDDDUUUUDDDD4DDDDEDDUTDDUBB ...
	defb 000h,023h,046h,044h,044h,045h,043h,033h,022h,023h,034h,034h,032h,031h,033h,044h,053h,042h,023h,033h,043h,011h,021h,011h,022h,022h,022h,021h,010h,003h,020h,021h	; a8a4  .#FDDEC3"#44213DSB#3C.!."""!.. !
	defb 055h,054h,044h,044h,045h,055h,055h,055h,054h,044h,044h,044h,044h,044h,044h,044h,044h,044h,045h,044h,045h,054h,055h,044h,054h,055h,033h,033h,021h,011h,011h,010h	; a8c4  UTDDEUUUTDDDDDDDDDEDETUDTU33!...
	defb 000h,024h,035h,045h,044h,044h,044h,033h,033h,033h,044h,043h,033h,031h,042h,054h,034h,033h,023h,033h,012h,012h,022h,021h,021h,012h,011h,032h,022h,011h,011h,010h	; a8e4  .$5EDDD333DC31BT43#3.."!!..2"...
	defb 044h,044h,044h,045h,055h,055h,055h,055h,055h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,055h,044h,054h,055h,055h,055h,053h,044h,034h,011h,011h,011h	; a904  DDDEUUUUUDDDDDDDDDDDUDTUUUSD4...
	defb 000h,033h,034h,044h,034h,045h,043h,042h,024h,023h,043h,044h,024h,032h,034h,044h,034h,032h,032h,032h,043h,023h,033h,032h,022h,012h,020h,022h,011h,021h,011h,000h	; a924  .34D4ECB$#CD$24D4222C#32". ".!..
	defb 044h,044h,045h,055h,055h,055h,055h,054h,044h,054h,044h,054h,044h,044h,044h,054h,044h,044h,044h,055h,055h,044h,044h,054h,054h,054h,054h,054h,033h,010h,011h,010h	; a944  DDEUUUUTDTDTDDDTDDDUUDDTTTTT3...
	defb 001h,033h,043h,044h,034h,044h,043h,033h,014h,034h,042h,043h,033h,032h,044h,043h,033h,033h,023h,032h,054h,013h,033h,032h,012h,013h,013h,031h,011h,011h,000h,000h	; a964  .3CD4DC3.4BC32DC33#2T.32...1....
	defb 044h,044h,044h,055h,055h,055h,045h,044h,044h,044h,044h,045h,054h,055h,044h,054h,044h,045h,045h,055h,054h,044h,044h,044h,055h,054h,045h,054h,032h,021h,001h,010h	; a984  DDDUUUEDDDDETUDTDEEUTDDDUTET2!..
	defb 002h,044h,044h,054h,043h,044h,033h,034h,034h,034h,022h,034h,031h,032h,043h,033h,022h,012h,042h,042h,043h,033h,033h,023h,012h,022h,012h,022h,020h,020h,001h,000h	; a9a4  .DDTCD3444"412C3".BBC33#."."  ..
	defb 044h,044h,045h,055h,055h,055h,055h,045h,055h,054h,055h,055h,055h,044h,044h,054h,045h,045h,055h,065h,044h,044h,034h,044h,045h,054h,044h,054h,022h,011h,011h,001h	; a9c4  DDEUUUUEUTUUUDDTEEUeDD4DETDT"...
	defb 013h,044h,054h,044h,033h,034h,041h,033h,045h,034h,033h,034h,032h,033h,044h,032h,033h,032h,032h,032h,034h,042h,011h,022h,012h,021h,003h,022h,010h,010h,000h,002h	; a9e4  .DTD34A3E43423D232224B.".!."....
	defb 044h,044h,055h,055h,055h,055h,045h,055h,055h,054h,045h,055h,055h,044h,044h,054h,045h,055h,055h,055h,044h,054h,044h,044h,044h,045h,054h,053h,022h,011h,010h,002h	; aa04  DDUUUUEUUTEUUDDTEUUUDTDDDETS"...
	defb 044h,044h,053h,034h,034h,044h,024h,023h,044h,034h,052h,034h,034h,052h,042h,022h,022h,033h,032h,002h,045h,031h,011h,051h,002h,011h,004h,020h,031h,010h,001h,011h	; aa24  DDS44D$#D4R44RB""32.E1.Q... 1...
	defb 044h,044h,055h,055h,055h,055h,045h,045h,055h,055h,055h,055h,055h,055h,055h,055h,054h,055h,045h,054h,045h,054h,044h,044h,054h,045h,045h,052h,021h,011h,010h,003h	; aa44  DDUUUUEEUUUUUUUUTUETETDDTEER!...
	defb 044h,045h,043h,034h,045h,024h,024h,024h,034h,032h,034h,032h,023h,041h,031h,012h,032h,032h,042h,011h,021h,031h,023h,041h,033h,043h,012h,031h,031h,000h,001h,021h	; aa64  DEC4E$$$4242#A1.22B.!1#A3C.11..!
	defb 034h,045h,044h,055h,044h,055h,044h,044h,055h,055h,055h,054h,055h,055h,054h,055h,055h,044h,044h,044h,044h,044h,045h,044h,044h,055h,045h,043h,021h,010h,011h,013h	; aa84  4EDUDUDDUUUTUUTUUDDDDDEDDUEC!...
	defb 044h,044h,033h,035h,044h,034h,024h,023h,014h,021h,034h,021h,021h,012h,031h,003h,052h,031h,032h,011h,011h,032h,035h,033h,062h,033h,023h,012h,011h,001h,003h,022h	; aaa4  DD35D4$#.!4!!.1.R12..253b3#...."
	defb 044h,044h,044h,054h,044h,044h,044h,055h,054h,054h,045h,054h,054h,055h,055h,055h,054h,044h,044h,044h,044h,044h,044h,044h,054h,054h,045h,043h,011h,011h,010h,044h	; aac4  DDDTDDDUTTETTUUUTDDDDDDDTTEC...D
	defb 055h,043h,023h,045h,034h,043h,023h,032h,024h,043h,013h,021h,042h,023h,014h,032h,042h,022h,042h,021h,003h,042h,043h,035h,032h,033h,034h,022h,031h,011h,004h,033h	; aae4  UC#E4C#2$C.!B#.2B"B!.BC5234"1..3
	defb 044h,044h,044h,044h,045h,055h,054h,045h,055h,054h,045h,055h,055h,055h,055h,055h,054h,044h,054h,054h,044h,044h,045h,044h,044h,054h,045h,032h,010h,001h,011h,045h	; ab04  DDDDEUTEUTEUUUUUTDTTDDEDDTE2...E
	defb 044h,033h,043h,034h,043h,043h,032h,043h,043h,042h,024h,013h,032h,045h,023h,034h,012h,012h,031h,021h,032h,033h,033h,051h,033h,033h,033h,013h,012h,030h,022h,042h	; ab24  D3C4CC2CCB$.2E#4..1!233Q333..0"B
	defb 044h,044h,044h,044h,054h,055h,054h,045h,054h,044h,045h,055h,054h,055h,055h,055h,045h,054h,044h,044h,044h,044h,045h,054h,045h,054h,055h,031h,011h,000h,022h,045h	; ab44  DDDDTUTETDEUTUUUETDDDDETETU1.."E
	defb 043h,033h,042h,045h,022h,044h,033h,023h,043h,042h,033h,023h,014h,043h,023h,004h,031h,021h,041h,013h,051h,022h,061h,031h,032h,004h,024h,032h,022h,012h,023h,032h	; ab64  C3BE"D3#CB3#.C#.1!A.Q"a12.$2".#2
	defb 044h,044h,044h,044h,044h,044h,055h,045h,055h,044h,045h,044h,044h,055h,055h,055h,044h,045h,044h,054h,044h,044h,045h,054h,055h,045h,055h,021h,011h,011h,013h,024h	; ab84  DDDDDDUEUDEDDUUUDEDTDDETUEU!...$
	defb 043h,034h,031h,045h,033h,043h,044h,054h,034h,032h,033h,024h,012h,033h,022h,011h,022h,010h,063h,023h,052h,033h,031h,020h,032h,005h,001h,011h,043h,023h,023h,051h	; aba4  C41E3CDT423$.3".".c#R31 2...C##Q
	defb 044h,044h,044h,044h,044h,044h,055h,044h,045h,054h,044h,054h,044h,055h,055h,054h,054h,044h,045h,044h,045h,055h,044h,054h,055h,054h,035h,031h,011h,010h,023h,023h	; abc4  DDDDDDUDETDTDUUTTDEDEUDTUT51..##
	defb 053h,024h,031h,044h,043h,043h,032h,054h,033h,034h,033h,032h,020h,032h,042h,012h,012h,015h,046h,045h,032h,042h,032h,033h,022h,004h,031h,011h,043h,002h,022h,043h	; abe4  S$1DCC2T3432 2B...FE2B23".1.C."C
	defb 044h,034h,044h,044h,044h,044h,044h,054h,044h,045h,055h,044h,045h,055h,055h,055h,054h,044h,054h,054h,044h,055h,044h,054h,054h,044h,035h,041h,001h,010h,053h,024h	; ac04  D4DDDDDTDEUDEUUUTDTTDUDTTD5A..S$
	defb 054h,024h,033h,033h,043h,033h,033h,033h,033h,022h,032h,042h,021h,045h,052h,045h,003h,026h,044h,055h,022h,042h,031h,004h,003h,001h,012h,012h,053h,031h,033h,054h	; ac24  T$33C3333"2B!ERE.&DU"B1.....S13T
	defb 044h,044h,044h,044h,044h,044h,044h,044h,055h,044h,044h,045h,055h,055h,055h,044h,044h,044h,044h,044h,045h,055h,045h,044h,054h,055h,034h,042h,001h,010h,042h,024h	; ac44  DDDDDDDDUDDEUUUDDDDDEUEDTU4B..B$
	defb 053h,034h,033h,033h,033h,033h,044h,033h,033h,023h,034h,044h,034h,077h,076h,076h,041h,054h,044h,044h,022h,044h,022h,013h,000h,011h,024h,023h,045h,034h,044h,045h	; ac64  S43333D33#4D4wvvATDD"D"...$#E4DE
	defb 043h,044h,044h,044h,044h,044h,044h,044h,054h,044h,044h,044h,055h,054h,055h,045h,045h,044h,044h,044h,045h,045h,044h,044h,054h,045h,053h,010h,001h,011h,001h,033h	; ac84  CDDDDDDDTDDDUTUEEDDDEEDDTES....3
	defb 043h,035h,043h,034h,043h,032h,033h,023h,023h,033h,067h,077h,077h,077h,066h,077h,073h,032h,034h,045h,012h,034h,032h,022h,021h,022h,035h,046h,055h,045h,054h,044h	; aca4  C5C4C23##3gwwwfws24E.42"!"5FUETD
	defb 044h,044h,044h,044h,044h,045h,044h,045h,044h,044h,045h,044h,055h,054h,044h,054h,044h,044h,044h,044h,044h,044h,044h,044h,054h,054h,052h,011h,011h,000h,031h,045h	; acc4  DDDDDEDEDDEDUTDTDDDDDDDDTTR...1E
	defb 055h,055h,034h,045h,053h,033h,043h,033h,044h,044h,077h,077h,077h,077h,067h,077h,075h,035h,034h,042h,021h,053h,022h,043h,054h,045h,065h,065h,055h,054h,045h,044h	; ace4  UU4ES3C3DDwwwwgwu54B!S"CTEeeUTED
	defb 033h,044h,044h,054h,044h,045h,054h,044h,044h,044h,045h,054h,055h,054h,044h,054h,044h,044h,044h,044h,044h,045h,044h,043h,025h,033h,024h,032h,000h,000h,043h,066h	; ad04  3DDTDETDDDETUTDTDDDDDEDC%3$2..Cf
	defb 052h,011h,000h,044h,055h,043h,033h,046h,075h,037h,077h,077h,076h,067h,067h,077h,075h,045h,055h,053h,051h,042h,046h,055h,055h,055h,044h,045h,045h,034h,044h,033h	; ad24  R..DUC3Fu7wwvggwuEUSQBFUUUDEE4D3
	defb 033h,044h,044h,044h,044h,045h,044h,044h,044h,044h,045h,055h,044h,044h,044h,044h,034h,044h,044h,044h,044h,045h,054h,043h,045h,065h,020h,032h,010h,010h,021h,000h	; ad44  3DDDDEDDDDEUDDDD4DDDDETCEe 2..!.
	defb 001h,000h,000h,006h,064h,021h,011h,077h,077h,073h,077h,077h,076h,067h,067h,077h,043h,065h,056h,054h,064h,056h,055h,065h,054h,054h,044h,054h,044h,054h,032h,033h	; ad64  ....d!.wwswwvggwCeVTdVUeTTDTDT23
	defb 034h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,054h,044h,044h,044h,044h,044h,044h,044h,045h,044h,044h,053h,043h,057h,077h,032h,002h,010h,010h,031h,001h	; ad84  4DDDDDDDDDDTDDDDDDDEDDSCWw2...1.
	defb 001h,000h,000h,007h,073h,010h,010h,077h,077h,071h,077h,077h,077h,076h,047h,077h,015h,046h,056h,056h,066h,066h,065h,044h,055h,035h,044h,055h,054h,044h,034h,043h	; ada4  ....s..wwqwwwvGw.FVVffeDU5DUTD4C
	defb 034h,044h,044h,043h,044h,044h,044h,044h,044h,044h,044h,043h,044h,044h,044h,044h,044h,045h,044h,045h,044h,044h,044h,032h,067h,077h,052h,002h,011h,010h,031h,001h	; adc4  4DDCDDDDDDDCDDDDDEDEDDD2gwR...1.
	defb 000h,000h,010h,004h,031h,000h,001h,057h,075h,001h,077h,077h,067h,067h,056h,037h,016h,056h,065h,045h,056h,056h,065h,045h,054h,054h,055h,045h,055h,044h,044h,054h	; ade4  ....1..Wu.wwggV7.VeEVVeETTUEUDDT
	defb 034h,044h,044h,044h,044h,044h,044h,045h,054h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,045h,044h,042h,066h,077h,052h,013h,010h,010h,031h,001h	; ae04  4DDDDDDETDDDDDDDDDDDDEDBfwR...1.
	defb 001h,000h,000h,001h,010h,000h,000h,002h,065h,001h,031h,022h,010h,025h,063h,005h,012h,046h,066h,066h,065h,055h,066h,045h,000h,035h,055h,054h,055h,044h,044h,043h	; ae24  ........e.1".%c..FffeUfE.5UTUDDC
	defb 034h,044h,044h,044h,054h,044h,054h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,054h,044h,044h,026h,077h,041h,036h,021h,000h,041h,012h	; ae44  4DDDTDTDDDDDDDDDDDDDDTDD&wA6!.A.
	defb 000h,000h,000h,001h,010h,000h,000h,004h,045h,010h,032h,044h,031h,000h,045h,042h,046h,066h,066h,055h,055h,055h,065h,034h,010h,000h,001h,032h,044h,035h,023h,031h	; ae64  ........E.2D1.EBFffUUUe4...2D5#1
	defb 044h,044h,044h,044h,044h,045h,044h,044h,043h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,055h,055h,044h,056h,066h,053h,055h,020h,066h,021h,010h,044h,043h	; ae84  DDDDDEDDCDDDDDDDDDDUUDVfSU f!.DC
	defb 010h,001h,010h,003h,040h,000h,000h,004h,012h,001h,031h,013h,040h,000h,000h,014h,053h,033h,044h,044h,044h,034h,043h,022h,032h,010h,000h,000h,001h,004h,022h,042h	; aea4  ....@.....1.@...S3DDD4C"2....."B
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,034h,044h,044h,055h,054h,045h,055h,055h,055h,065h,065h,065h,021h,011h,011h,011h,010h,006h,073h	; aec4  DDDDDDDDDDDDD4DDUTEUUUeee!.....s
	defb 011h,011h,011h,015h,031h,010h,000h,000h,031h,010h,032h,001h,000h,001h,020h,011h,000h,021h,002h,021h,021h,011h,010h,000h,000h,001h,001h,011h,010h,000h,003h,033h	; aee4  ....1...1.2... ..!.!!..........3
	defb 044h,044h,044h,044h,044h,044h,044h,044h,043h,044h,044h,044h,044h,044h,043h,035h,054h,043h,044h,055h,056h,065h,065h,066h,054h,052h,021h,010h,000h,011h,000h,000h	; af04  DDDDDDDDCDDDDDC5TCDUVeefTR!.....
	defb 021h,054h,034h,046h,064h,031h,000h,010h,014h,020h,032h,021h,042h,012h,032h,011h,001h,011h,010h,001h,021h,011h,010h,001h,000h,000h,001h,011h,012h,011h,011h,034h	; af24  !T4Fd1... 2!B.2.....!..........4
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,033h,045h,033h,021h,022h,044h,042h,024h,054h,043h,031h,034h,043h,021h,011h,000h,000h,000h	; af44  DDDDDDDDDDDDDD3E3!"DB$TC14C!....
	defb 000h,020h,000h,000h,000h,002h,010h,000h,000h,040h,011h,023h,000h,000h,002h,001h,012h,011h,011h,001h,032h,021h,000h,001h,000h,000h,001h,013h,032h,022h,021h,012h	; af64  . .......@.#........2!......2"!.
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,033h,033h,045h,051h,021h,000h,000h,000h,000h,013h,031h,023h,077h,077h,032h,011h,001h,000h,000h	; af84  DDDDDDDDDDDDD33EQ!.....1#ww2....
	defb 000h,040h,000h,000h,000h,012h,011h,001h,010h,011h,011h,001h,000h,000h,001h,001h,010h,010h,000h,000h,002h,022h,021h,011h,020h,000h,001h,013h,033h,033h,034h,022h	; afa4  .@..................."!. ...334"
	defb 044h,043h,033h,044h,034h,054h,054h,054h,044h,044h,044h,033h,044h,043h,034h,045h,041h,010h,010h,000h,000h,002h,004h,023h,034h,056h,064h,033h,021h,010h,000h,000h	; afc4  DC3D4TTTDDD3DC4EA......#4Vd3!...
	defb 000h,041h,010h,000h,001h,000h,010h,000h,010h,000h,001h,000h,000h,000h,001h,011h,010h,040h,000h,000h,004h,011h,011h,011h,010h,000h,002h,005h,044h,044h,043h,034h	; afe4  .A...............@..........DDC4
	defb 044h,033h,033h,044h,034h,054h,044h,054h,044h,044h,044h,033h,056h,054h,045h,066h,041h,010h,001h,000h,000h,000h,011h,026h,066h,067h,066h,065h,033h,011h,010h,000h	; b004  D33D4TDTDDD3VTEfA......&fgfe3...
	defb 000h,041h,000h,010h,000h,000h,010h,000h,020h,001h,000h,000h,000h,001h,001h,000h,000h,030h,010h,003h,002h,011h,011h,011h,011h,000h,002h,003h,034h,034h,044h,043h	; b024  .A...... ........0..........44DC
	defb 044h,033h,044h,033h,034h,044h,044h,055h,054h,044h,044h,024h,055h,054h,066h,066h,041h,011h,010h,010h,000h,010h,011h,034h,075h,057h,057h,054h,032h,011h,011h,000h	; b044  D3D34DDUTDD$UTffA......4uWWT2...
	defb 000h,041h,000h,000h,001h,000h,010h,000h,000h,000h,000h,000h,000h,000h,001h,001h,000h,053h,000h,010h,001h,011h,012h,011h,013h,000h,002h,004h,055h,055h,035h,043h	; b064  .A...............S..........UU5C
	defb 033h,033h,044h,055h,044h,044h,044h,044h,044h,034h,044h,033h,055h,056h,065h,066h,041h,000h,000h,000h,011h,001h,003h,044h,065h,066h,057h,065h,032h,020h,031h,010h	; b084  33DUDDDDD4D3UVefA......DefWe2 1.
	defb 001h,041h,010h,010h,000h,000h,010h,000h,000h,000h,000h,000h,000h,000h,000h,010h,000h,042h,001h,010h,001h,022h,012h,012h,022h,000h,003h,005h,055h,055h,034h,045h	; b0a4  .A...............B...".."...UU4E
	defb 034h,044h,045h,054h,033h,033h,033h,044h,044h,033h,033h,044h,055h,056h,055h,067h,041h,010h,010h,010h,010h,011h,004h,054h,063h,045h,035h,023h,021h,022h,020h,001h	; b0c4  4DET333DD33DUVUgA......TcE5#!" .
	defb 000h,041h,000h,000h,010h,000h,011h,001h,010h,000h,000h,010h,000h,000h,000h,010h,010h,041h,000h,010h,001h,032h,023h,023h,024h,000h,003h,005h,053h,055h,044h,036h	; b0e4  .A...............A...2##$...SUD6
	defb 034h,044h,045h,055h,033h,033h,033h,034h,043h,033h,033h,034h,044h,055h,055h,056h,031h,011h,000h,000h,011h,011h,013h,046h,056h,056h,055h,055h,021h,033h,011h,000h	; b104  4DEU3334C334DUUV1......FVVUU!3..
	defb 000h,041h,000h,000h,000h,000h,011h,000h,001h,000h,000h,000h,000h,000h,010h,011h,010h,031h,000h,010h,002h,032h,014h,023h,023h,000h,003h,001h,033h,044h,043h,036h	; b124  .A...............1...2.##...3DC6
	defb 045h,055h,055h,055h,033h,033h,033h,034h,044h,044h,055h,044h,055h,055h,055h,056h,031h,011h,011h,000h,000h,001h,013h,045h,033h,056h,043h,033h,021h,022h,010h,010h	; b144  EUUU3334DDUDUUUV1......E3VC3!"..
	defb 000h,041h,010h,011h,011h,011h,010h,010h,000h,000h,000h,000h,000h,000h,000h,000h,010h,042h,000h,010h,002h,032h,013h,023h,022h,000h,004h,011h,045h,045h,033h,026h	; b164  .A...............B...2.#"...EE3&
	defb 055h,055h,055h,055h,044h,055h,055h,055h,055h,065h,055h,055h,055h,044h,034h,056h,031h,011h,010h,000h,001h,011h,013h,024h,044h,042h,052h,032h,022h,022h,010h,010h	; b184  UUUUDUUUUeUUUD4V1......$DBR2""..
	defb 001h,041h,011h,011h,011h,024h,001h,000h,000h,000h,000h,000h,000h,000h,010h,000h,011h,010h,011h,010h,002h,022h,013h,022h,022h,000h,003h,032h,066h,055h,032h,025h	; b1a4  .A...$...............".""..2fU2%
	defb 045h,044h,044h,044h,055h,055h,055h,055h,055h,055h,056h,055h,055h,042h,003h,046h,031h,011h,011h,011h,012h,011h,002h,023h,044h,031h,042h,022h,022h,022h,010h,010h	; b1c4  EDDDUUUUUUVUUB.F1......#D1B"""..
	defb 012h,042h,022h,033h,045h,054h,011h,010h,000h,000h,000h,000h,000h,000h,000h,000h,001h,011h,021h,010h,002h,022h,012h,012h,011h,000h,011h,023h,043h,044h,054h,045h	; b1e4  .B"3ET............!..".....#CDTE
	defb 044h,044h,044h,044h,045h,055h,055h,055h,065h,066h,065h,055h,065h,033h,012h,045h,031h,012h,022h,012h,012h,031h,011h,023h,033h,054h,020h,012h,022h,021h,011h,000h	; b204  DDDDEUUUefeUe3.E1."..1.#3T ."!..
	defb 024h,016h,053h,010h,000h,000h,000h,010h,000h,000h,000h,000h,000h,000h,000h,000h,001h,021h,041h,020h,002h,032h,012h,011h,011h,010h,011h,033h,044h,033h,022h,034h	; b224  $.S..............!A .2.....3D3"4
	defb 044h,044h,044h,045h,045h,055h,055h,055h,056h,056h,055h,066h,065h,042h,021h,044h,032h,045h,063h,044h,045h,042h,011h,022h,033h,031h,010h,011h,011h,011h,011h,000h	; b244  DDDEEUUUVVUfeB!D2EcDEB."31......
	defb 047h,007h,050h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,041h,041h,030h,002h,022h,013h,021h,022h,001h,000h,002h,032h,032h,033h,044h	; b264  G.P..............AA0.".!"...223D
	defb 044h,045h,044h,044h,044h,045h,055h,055h,055h,054h,053h,056h,066h,042h,011h,024h,042h,055h,054h,034h,044h,053h,020h,022h,022h,032h,021h,002h,011h,010h,011h,001h	; b284  DEDDDEUUUTSVfB.$BUT4DS ""2!.....
	defb 002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,000h,000h,000h,000h,004h,053h,022h,050h,003h,034h,024h,043h,042h,010h,000h,001h,033h,022h,022h,034h	; b2a4  .................S"P.4$CB...3""4
	defb 055h,055h,055h,065h,055h,055h,055h,056h,055h,056h,042h,036h,054h,033h,022h,034h,053h,044h,045h,055h,066h,065h,021h,011h,022h,043h,021h,010h,011h,010h,011h,001h	; b2c4  UUUeUUUVUVB6T3"4SDEUfe!."C!.....
	defb 010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,000h,005h,053h,014h,040h,004h,035h,034h,054h,043h,010h,000h,001h,022h,022h,022h,023h	; b2e4  .................S.@.54TC..."""#
	defb 055h,055h,054h,055h,045h,055h,055h,056h,066h,064h,031h,034h,045h,055h,054h,055h,064h,044h,066h,065h,066h,066h,032h,011h,021h,013h,010h,000h,000h,010h,021h,012h	; b304  UUTUEUUVfd14EUTUdDfeff2.!.....!.
	defb 010h,001h,000h,000h,000h,000h,000h,010h,000h,000h,000h,000h,000h,000h,000h,000h,005h,042h,014h,040h,005h,044h,043h,054h,024h,000h,000h,001h,022h,022h,022h,022h	; b324  .................B.@.DCT$...""""
	defb 045h,044h,044h,055h,045h,055h,065h,055h,066h,053h,033h,033h,056h,066h,065h,055h,065h,066h,077h,077h,077h,077h,042h,011h,011h,002h,010h,010h,001h,002h,021h,007h	; b344  EDDUEUeUfS33VfeUefwwwwB.......!.
	defb 020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,002h,033h,023h,040h,004h,043h,042h,034h,012h,000h,000h,000h,021h,021h,011h,010h	; b364   ................3#@.CB4....!!..
	defb 055h,055h,021h,035h,055h,055h,055h,055h,054h,043h,044h,056h,066h,066h,056h,076h,077h,056h,077h,077h,077h,077h,053h,021h,010h,010h,010h,010h,001h,014h,011h,017h	; b384  UU!5UUUUTCDVffVvwVwwwwS!........
	defb 010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,011h,001h,011h,011h,023h,023h,023h,030h,004h,031h,041h,012h,011h,000h,000h,000h,011h,010h,000h,000h	; b3a4  ................###0.1A.........
	defb 034h,042h,011h,035h,055h,056h,066h,066h,054h,034h,066h,066h,066h,066h,066h,077h,077h,047h,077h,067h,077h,077h,036h,031h,011h,011h,001h,011h,011h,032h,000h,017h	; b3c4  4B.5UVffT4fffffwwGwgww61.....2..
	defb 021h,000h,000h,000h,000h,000h,000h,000h,000h,010h,010h,000h,012h,023h,034h,043h,032h,013h,024h,010h,004h,011h,021h,011h,011h,000h,000h,000h,000h,000h,000h,000h	; b3e4  !............#4C2.$...!.........
	defb 024h,043h,012h,045h,055h,055h,055h,055h,054h,045h,066h,066h,066h,065h,056h,077h,077h,057h,077h,077h,067h,077h,037h,052h,022h,011h,011h,011h,014h,030h,000h,017h	; b404  $C.EUUUUTEfffeVwwWwwgw7R"....0..
	defb 010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,044h,032h,010h,000h,000h,012h,013h,010h,003h,011h,011h,011h,011h,000h,000h,010h,000h,000h,000h,000h	; b424  ............D2..................
	defb 024h,054h,012h,045h,055h,055h,066h,066h,066h,056h,066h,065h,054h,045h,066h,077h,066h,066h,077h,077h,077h,077h,037h,062h,003h,032h,011h,023h,022h,001h,010h,017h	; b444  $T.EUUfffVfeTEfwffwwww7b.2.#"...
	defb 020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,000h,000h,000h,000h,022h,022h,010h,002h,011h,010h,011h,010h,000h,000h,000h,000h,000h,000h,000h	; b464   ........... ...."".............
	defb 022h,044h,034h,055h,056h,066h,066h,066h,066h,065h,066h,054h,066h,066h,066h,067h,077h,075h,067h,077h,077h,077h,027h,031h,001h,022h,022h,022h,000h,000h,000h,017h	; b484  "D4UVffffefTfffgwugwww'1."""....
	defb 021h,001h,000h,000h,000h,000h,000h,000h,010h,000h,000h,000h,010h,000h,000h,000h,000h,000h,011h,020h,001h,011h,011h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4a4  !.................. ............
	defb 023h,045h,045h,056h,066h,066h,066h,066h,066h,055h,066h,065h,066h,066h,076h,076h,076h,074h,076h,077h,077h,077h,033h,021h,000h,000h,000h,000h,000h,000h,000h,017h	; b4c4  #EEVfffffUfeffvvvtvwww3!........
	defb 021h,000h,000h,000h,001h,000h,000h,000h,000h,000h,001h,010h,010h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4e4  !...............................
	defb 044h,045h,055h,065h,066h,066h,065h,045h,065h,055h,056h,066h,066h,066h,066h,066h,076h,075h,067h,077h,077h,052h,010h,011h,010h,000h,000h,000h,000h,000h,000h,017h	; b504  DEUeffeEeUVfffffvugwwR..........
	defb 021h,001h,000h,000h,000h,000h,000h,000h,000h,011h,011h,021h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b524  !..........!....................
	defb 055h,055h,055h,055h,055h,055h,045h,056h,055h,055h,056h,066h,066h,056h,066h,066h,066h,076h,066h,067h,066h,021h,011h,011h,011h,011h,011h,011h,011h,010h,001h,017h	; b544  UUUUUUEVUUVffVfffvfgf!..........
	defb 021h,011h,000h,010h,000h,000h,000h,001h,011h,011h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b564  !...............................
	defb 055h,055h,055h,055h,043h,033h,055h,055h,055h,055h,065h,065h,066h,066h,066h,066h,066h,077h,043h,010h,000h,010h,000h,010h,000h,001h,000h,000h,011h,000h,000h,017h	; b584  UUUUC3UUUUeefffffwC.............
	defb 021h,011h,011h,010h,000h,000h,001h,011h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5a4  !...............................
	defb 055h,055h,055h,054h,033h,045h,054h,045h,055h,055h,055h,065h,065h,066h,066h,066h,066h,077h,041h,011h,011h,021h,010h,000h,000h,001h,010h,010h,000h,000h,001h,017h	; b5c4  UUUT3ETEUUUeeffffwA..!..........
	defb 022h,021h,013h,011h,010h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5e4  "!..............................
	defb 055h,055h,054h,043h,045h,044h,045h,055h,055h,055h,055h,056h,054h,054h,045h,043h,066h,067h,041h,011h,011h,031h,010h,000h,000h,004h,010h,010h,000h,010h,001h,027h	; b604  UUTCEDEUUUUVTTECfgA..1.........'
	defb 021h,022h,022h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b624  !"".............................
	defb 055h,055h,044h,035h,055h,054h,045h,055h,055h,055h,055h,055h,053h,053h,011h,011h,045h,067h,032h,011h,021h,021h,010h,010h,000h,003h,012h,000h,010h,011h,001h,027h	; b644  UUD5UTEUUUUUSS..Eg2.!!.........'
	defb 023h,023h,023h,010h,000h,000h,010h,000h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b664  ###.............................
	defb 044h,044h,055h,045h,054h,055h,055h,055h,055h,055h,055h,055h,044h,032h,012h,011h,044h,045h,032h,022h,031h,021h,010h,000h,001h,013h,023h,022h,021h,021h,022h,027h	; b684  DDUETUUUUUUUD2..DE2"1!....#"!!"'
	defb 023h,022h,023h,010h,000h,010h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6a4  #"#.............................
	defb 033h,033h,034h,044h,044h,045h,055h,055h,045h,055h,055h,055h,043h,022h,022h,011h,023h,011h,010h,010h,011h,011h,011h,001h,011h,000h,020h,000h,000h,000h,020h,017h	; b6c4  334DDEUUEUUUC"".#......... ... .
	defb 022h,022h,022h,000h,000h,000h,000h,000h,000h,000h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,001h	; b6e4  """.............................
	defb 055h,055h,055h,055h,056h,066h,055h,055h,055h,055h,054h,055h,043h,021h,011h,011h,033h,011h,011h,011h,033h,032h,021h,011h,011h,000h,031h,000h,000h,000h,021h,016h	; b704  UUUUVfUUUUTUC!..3...32!...1...!.
	defb 022h,021h,021h,000h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h	; b724  "!!.............................
	defb 055h,055h,055h,065h,066h,066h,055h,055h,055h,055h,055h,055h,054h,032h,021h,001h,042h,022h,023h,022h,011h,001h,011h,012h,021h,012h,011h,011h,011h,023h,024h,035h	; b744  UUUeffUUUUUUT2!.B"#"....!....#$5
	defb 032h,021h,010h,000h,000h,000h,001h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b764  2!..............................
	defb 055h,055h,055h,055h,056h,066h,055h,055h,055h,055h,055h,056h,056h,042h,022h,010h,012h,021h,011h,011h,011h,011h,012h,022h,011h,010h,032h,011h,012h,012h,023h,011h	; b784  UUUUVfUUUUUVVB"..!....."..2...#.
	defb 001h,011h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7a4  ................................
	defb 055h,055h,055h,056h,066h,066h,055h,055h,044h,055h,055h,055h,053h,033h,031h,010h,013h,011h,000h,001h,001h,022h,023h,023h,021h,012h,052h,010h,010h,000h,033h,010h	; b7c4  UUUVffUUDUUUS31......"##!.R...3.
	defb 000h,000h,000h,000h,000h,010h,000h,010h,010h,000h,000h,000h,000h,000h,000h,001h,001h,010h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7e4  ................................
	defb 055h,055h,055h,055h,056h,055h,055h,055h,045h,055h,055h,054h,042h,023h,021h,010h,045h,020h,001h,011h,012h,021h,012h,012h,002h,013h,041h,010h,011h,000h,023h,011h	; b804  UUUUVUUUEUUTB#!.E ...!....A...#.
	defb 000h,001h,000h,000h,000h,000h,000h,001h,000h,010h,000h,010h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,010h	; b824  ................................
	defb 055h,055h,055h,055h,055h,065h,055h,055h,054h,044h,043h,045h,043h,035h,042h,010h,010h,000h,000h,013h,021h,012h,021h,001h,011h,011h,010h,001h,010h,001h,003h,011h	; b844  UUUUUeUUTDCEC5B.....!.!.........
	defb 000h,000h,010h,000h,010h,000h,010h,010h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,000h,000h,000h,000h,000h,000h,000h,001h,000h,010h,002h	; b864  ................................
	defb 055h,055h,055h,055h,056h,055h,054h,055h,043h,034h,033h,045h,044h,046h,033h,021h,001h,010h,001h,002h,020h,002h,010h,000h,031h,010h,010h,000h,000h,000h,000h,010h	; b884  UUUUVUTUC43EDF3!.... ...1.......
	defb 000h,000h,000h,000h,001h,011h,000h,010h,000h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,021h,011h	; b8a4  ..............................!.
	defb 055h,055h,055h,055h,055h,055h,044h,045h,033h,023h,034h,054h,055h,045h,044h,042h,011h,011h,001h,012h,011h,001h,010h,001h,000h,001h,000h,000h,000h,000h,010h,000h	; b8c4  UUUUUUDE3#4TUEDB................
	defb 000h,000h,000h,000h,000h,011h,010h,010h,000h,000h,000h,001h,000h,000h,000h,000h,000h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,023h,024h	; b8e4  ..............................#$
	defb 055h,055h,055h,055h,055h,054h,044h,043h,033h,034h,044h,044h,044h,044h,055h,053h,032h,011h,011h,002h,010h,000h,000h,000h,000h,001h,010h,000h,000h,001h,000h,010h	; b904  UUUUUTDC34DDDDUS2...............
	defb 000h,000h,000h,001h,000h,001h,011h,011h,000h,000h,001h,021h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,011h,003h,022h	; b924  ...........!..................."
	defb 055h,055h,055h,055h,055h,054h,044h,044h,045h,055h,045h,055h,044h,045h,045h,054h,044h,032h,022h,022h,011h,010h,010h,000h,000h,001h,001h,000h,000h,000h,000h,000h	; b944  UUUUUTDDEUEUDEETD2""............
	defb 000h,010h,000h,000h,000h,001h,000h,001h,011h,000h,001h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,011h,012h,023h	; b964  ...............................#
	defb 044h,044h,034h,044h,044h,044h,044h,044h,044h,044h,045h,054h,054h,034h,045h,065h,026h,046h,046h,073h,011h,011h,000h,000h,000h,001h,000h,000h,000h,000h,010h,000h	; b984  DD4DDDDDDDETT4Ee&FFs............
	defb 000h,000h,001h,011h,010h,001h,011h,011h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,001h,000h,000h,012h,011h,013h,010h	; b9a4  ................................
	defb 023h,034h,044h,045h,044h,054h,044h,044h,043h,044h,044h,044h,033h,046h,066h,065h,064h,033h,034h,022h,012h,032h,010h,000h,000h,000h,000h,010h,010h,000h,001h,010h	; b9c4  #4DEDTDDCDDD3Ffed34".2..........
	defb 011h,021h,001h,000h,001h,001h,001h,021h,011h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,002h,054h,012h,001h	; b9e4  .!.....!.....................T..
	defb 044h,044h,055h,055h,055h,055h,055h,044h,044h,044h,043h,033h,046h,066h,066h,064h,055h,035h,065h,021h,010h,010h,000h,000h,000h,010h,001h,021h,010h,001h,000h,010h	; ba04  DDUUUUUDDDC3FffdU5e!.......!....
	defb 011h,030h,000h,010h,000h,010h,001h,010h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,002h,010h,002h,042h	; ba24  .0.............................B
	defb 055h,054h,045h,055h,055h,055h,055h,044h,044h,032h,033h,055h,066h,056h,066h,053h,022h,036h,065h,031h,011h,021h,010h,001h,011h,010h,000h,062h,000h,000h,000h,000h	; ba44  UTEUUUUDD23UfVfS"6e1.!.....b....
	defb 000h,001h,010h,000h,010h,001h,001h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,010h,001h,000h,011h,000h,011h,012h,011h,011h	; ba64  ................................
	defb 045h,045h,055h,055h,045h,054h,044h,032h,022h,024h,055h,055h,056h,055h,055h,066h,065h,055h,065h,031h,011h,010h,000h,002h,033h,021h,021h,010h,000h,000h,001h,010h	; ba84  EEUUETD2"$UUVUUfeUe1....3!!.....
	defb 011h,010h,000h,011h,000h,010h,011h,011h,000h,000h,000h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,002h,001h,010h,000h,010h,000h,011h,011h,010h,001h	; baa4  ................................
	defb 044h,044h,044h,044h,043h,032h,022h,022h,045h,056h,055h,055h,055h,055h,055h,054h,044h,045h,054h,031h,021h,011h,011h,013h,054h,033h,042h,010h,000h,000h,000h,000h	; bac4  DDDDC2""EVUUUUUTDET1!...T3B.....
	defb 011h,011h,021h,010h,001h,011h,001h,010h,000h,000h,000h,000h,001h,000h,000h,001h,000h,000h,000h,000h,000h,000h,003h,011h,010h,000h,011h,010h,011h,021h,010h,002h	; bae4  ..!..........................!..
	defb 044h,033h,032h,022h,022h,033h,044h,055h,055h,055h,054h,054h,045h,055h,044h,044h,044h,043h,044h,020h,031h,011h,010h,044h,043h,033h,063h,010h,010h,000h,000h,000h	; bb04  D32""3DUUUTTEUDDDCD 1..DC3c.....
	defb 011h,010h,000h,011h,010h,001h,000h,000h,000h,000h,000h,000h,000h,010h,010h,000h,000h,000h,011h,000h,000h,000h,000h,011h,010h,000h,022h,021h,022h,001h,002h,011h	; bb24  .........................."!"...
	defb 033h,022h,022h,023h,044h,055h,055h,055h,055h,044h,044h,044h,044h,034h,044h,043h,033h,033h,045h,021h,022h,013h,020h,032h,031h,022h,023h,010h,010h,000h,000h,000h	; bb44  3""#DUUUUDDDD4DC33E!". 21"#.....
	defb 012h,010h,001h,000h,000h,011h,001h,010h,000h,000h,000h,010h,000h,000h,000h,001h,000h,001h,010h,000h,001h,011h,002h,032h,001h,010h,021h,001h,031h,001h,003h,031h	; bb64  .......................2..!.1..1
	defb 012h,023h,044h,045h,055h,055h,055h,055h,044h,033h,043h,044h,044h,045h,044h,032h,042h,032h,035h,021h,002h,003h,011h,022h,023h,010h,004h,000h,010h,000h,001h,011h	; bb84  .#DEUUUUD3CDDED2B25!..."#.......
	defb 011h,001h,010h,000h,000h,000h,001h,010h,000h,000h,000h,000h,000h,000h,000h,010h,010h,011h,010h,021h,013h,011h,020h,011h,010h,010h,010h,000h,001h,000h,004h,011h	; bba4  ...................!.. .........
	defb 034h,044h,044h,045h,044h,055h,045h,054h,044h,034h,033h,033h,034h,044h,044h,033h,033h,034h,033h,031h,011h,011h,001h,022h,000h,000h,000h,000h,000h,000h,000h,000h	; bbc4  4DDEDUETD4334DD33431..."........
	defb 000h,001h,000h,000h,000h,011h,011h,001h,000h,000h,000h,000h,000h,000h,000h,011h,000h,010h,000h,030h,011h,011h,000h,001h,011h,021h,000h,001h,011h,000h,003h,012h	; bbe4  ...................0.....!......
	defb 044h,044h,044h,045h,045h,054h,044h,044h,043h,044h,043h,042h,022h,033h,034h,044h,033h,043h,033h,023h,011h,000h,000h,000h,000h,000h,001h,000h,010h,000h,000h,000h	; bc04  DDDEETDDCDCB"34D3C3#............
	defb 000h,000h,000h,001h,000h,001h,001h,001h,000h,001h,000h,000h,000h,010h,002h,012h,001h,022h,001h,031h,022h,001h,010h,011h,015h,032h,000h,022h,022h,011h,011h,023h	; bc24  .................".1"....2.""..#

; ----------------------------------------------------------------------
; DATOS relleno_final: Relleno: lo que habia en la memoria al grabar la ROM
;   0xbc44..0xc000  (956 bytes)
DATA_relleno_final:
	defb 03ah,07dh,0beh,0ffh,000h,0fbh,099h,0ffh,082h,0bdh,0bch,0ffh,000h,0ffh,0fbh,0ffh,07bh,0bfh,03ah,0ffh,000h,0beh,0ffh,0ffh,007h,0cbh,0ffh,07fh,000h,0f7h,0f7h,0ffh	; bc44  :}..............{.:.............
	defb 0aeh,0bfh,07ch,0ffh,000h,0ffh,0eeh,0aeh,0e3h,0ffh,09dh,0ffh,000h,0efh,0ffh,0ffh,0c2h,0f6h,01dh,0ffh,020h,0fbh,03fh,0ffh,0fdh,0bfh,014h,0ffh,000h,0deh,0d7h,0fdh	; bc64  ..|................. .?.........
	defb 08dh,0eeh,030h,0ffh,000h,0ffh,0bfh,0ddh,0d3h,0cfh,03eh,0ffh,000h,077h,0b1h,0dfh,0dbh,0deh,0b3h,0ffh,000h,0ffh,0fdh,0d7h,070h,0fdh,089h,0ffh,000h,0ffh,0bfh,0bbh	; bc84  ..0.......>..w..........p.......
	defb 0ffh,0bdh,0dbh,0ffh,000h,0bfh,0f7h,0ffh,053h,0f5h,0a6h,0ffh,000h,0ffh,0efh,0ffh,079h,0afh,07dh,0ffh,000h,0dfh,0ffh,0ffh,0bfh,0fbh,077h,0ffh,000h,0ffh,0ffh,0bdh	; bca4  ........S.......y.}.......w.....
	defb 0fdh,0beh,061h,0ffh,000h,0e6h,0cbh,0cfh,0fbh,0d2h,0ceh,0ffh,000h,0feh,0ceh,0ffh,0b9h,056h,064h,0ffh,000h,0ffh,0ffh,0fdh,0c4h,074h,0ddh,0ffh,000h,0f7h,0ffh,0fdh	; bcc4  ..a..............Vd......t......
	defb 02fh,00eh,0e9h,0ffh,000h,0f5h,07eh,0f8h,0efh,07dh,0bbh,0ffh,000h,0feh,0ffh,0ffh,074h,07bh,067h,07fh,000h,0d7h,0ffh,0ffh,0ffh,0ffh,0dfh,0ffh,0ffh,0bah,002h,003h	; bce4  /.....~..}......t{g.............
	defb 008h,001h,006h,0c8h,0ffh,0c7h,01ch,040h,0d0h,084h,000h,07eh,0ffh,007h,098h,019h,085h,020h,041h,0eeh,0ffh,04eh,05ch,000h,020h,000h,040h,0ffh,0ffh,092h,00eh,028h	; bd04  .......@...~..... A..N\. .@....(
	defb 042h,000h,010h,09eh,0ffh,022h,0f5h,001h,005h,001h,040h,0ffh,0ffh,045h,036h,008h,020h,0e1h,001h,07fh,0ffh,0f0h,041h,058h,068h,040h,091h,0ffh,0ffh,050h,01fh,006h	; bd24  B...."....@..E6. .....AXh@...P..
	defb 090h,0e8h,009h,09ah,0ffh,0ebh,083h,041h,050h,060h,004h,0ffh,0ffh,0cdh,015h,060h,082h,028h,001h,0deh,0ffh,0dch,088h,070h,000h,00ch,071h,0feh,0ffh,0ffh,083h,030h	; bd44  .......AP`.....`.(.....p..q....0
	defb 022h,063h,047h,0d8h,0ffh,0c5h,0e0h,065h,002h,085h,000h,07fh,0ffh,0f2h,0f4h,000h,010h,005h,005h,0ffh,0ffh,07fh,080h,020h,000h,039h,000h,0ffh,0ffh,084h,059h,058h	; bd64  "cG....e............... .9....YX
	defb 001h,0a8h,090h,0f0h,0ffh,0cch,0f7h,022h,089h,010h,028h,07fh,0ffh,03eh,063h,001h,008h,086h,044h,0ffh,0ffh,07dh,0cah,072h,001h,00dh,000h,0ffh,0ffh,0f2h,0ceh,021h	; bd84  ......."..(..>c...D..}.r.......!
	defb 021h,000h,000h,037h,0ffh,006h,07ch,089h,0c3h,048h,010h,0ffh,0ffh,045h,036h,040h,020h,081h,098h,0ffh,0ffh,0c4h,08bh,040h,041h,050h,080h,0efh,0ffh,0eeh,00bh,02eh	; bda4  !..7..|..H...E6@ ......@AP......
	defb 0e0h,01ch,010h,0c3h,0ffh,04dh,0c6h,022h,000h,0c4h,004h,07fh,0ffh,0bch,041h,0c4h,040h,000h,05ch,05fh,0ffh,047h,09dh,064h,004h,0a9h,061h,0ffh,0ffh,0bbh,080h,006h	; bdc4  .....M."......A.@.\_.G.d..a.....
	defb 0c4h,03ch,000h,0ffh,0ffh,0b3h,0e8h,003h,00ah,031h,088h,0ffh,0ffh,07dh,0a8h,050h,0c4h,0e3h,0dch,0ffh,0ffh,023h,0b9h,064h,033h,02ah,085h,0ffh,000h,01fh,066h,07fh	; bde4  .<.......1...}.P.....#.d3*....f.
	defb 0afh,0fbh,0bbh,07fh,000h,05bh,07eh,0dfh,06eh,0fdh,09fh,0ffh,000h,0feh,046h,06fh,0bfh,0ebh,06ch,07fh,000h,02fh,0feh,09fh,0d8h,0efh,058h,0ffh,000h,0bfh,04dh,0bfh	; be04  .....[~.n.....Fo..l../....X...M.
	defb 09bh,0afh,0ffh,0ffh,004h,06fh,0a9h,0ffh,0ddh,0e3h,0ffh,07fh,000h,0f7h,0dfh,0edh,0fbh,0bfh,0cfh,0ffh,000h,0bah,0a5h,06fh,0f5h,09fh,075h,0ffh,000h,0efh,073h,075h	; be24  .....o.................o..u...su
	defb 02ch,057h,0f5h,0ffh,000h,07fh,0dch,0ddh,0f7h,01eh,0f9h,0ffh,000h,007h,0f5h,0b9h,0f6h,089h,07fh,0ffh,000h,07ch,06fh,0eeh,0fbh,07fh,023h,07fh,000h,03ch,0ebh,05dh	; be44  ,W...................|o...#..<.]
	defb 03ah,0efh,030h,07fh,000h,03eh,02fh,0e6h,0e6h,0bfh,0efh,07fh,000h,06fh,05ah,0a9h,007h,0f7h,0aeh,07fh,000h,09eh,035h,0f9h,0f3h,0ffh,0efh,0ffh,000h,0dfh,0afh,07fh	; be64  :.0..>/......oZ.......5.........
	defb 0ebh,0ffh,04bh,07fh,000h,0bdh,0ffh,0f5h,06ah,0feh,0b7h,0ffh,000h,0dfh,02fh,0d2h,09bh,0dbh,0ffh,07fh,010h,0ffh,07dh,0fdh,0f3h,0fdh,091h,0ffh,000h,0ffh,0fdh,0fdh	; be84  ..K.....j...../.......}.........
	defb 03bh,053h,0aah,0ffh,000h,02fh,06dh,04dh,00fh,0f9h,045h,0ffh,000h,0beh,0d9h,0ebh,0d7h,0ffh,03fh,0ffh,000h,07ah,0dfh,050h,0cfh,07fh,07dh,0ffh,000h,02dh,0e5h,099h	; bea4  .S.../mM..E.......?..z.P..}..-..
	defb 0bfh,0ffh,0ddh,07fh,000h,0efh,05fh,07dh,0fbh,038h,06fh,07fh,000h,0efh,0feh,025h,0eah,0bdh,05eh,07fh,020h,0d2h,0ceh,04bh,0bfh,0dfh,0aah,0ffh,000h,091h,0a7h,03ah	; bec4  ......_}.8o....%..^. ..K.......:
	defb 07bh,0aeh,0b0h,0ffh,000h,096h,0dfh,09fh,033h,0e6h,08ah,07fh,000h,07ah,0fdh,07fh,0a4h,0dfh,0ffh,0ffh,000h,0bfh,0efh,0feh,03fh,0fbh,0ffh,0ffh,0ffh,04ch,020h,000h	; bee4  {.......3....z..........?....L .
	defb 008h,051h,011h,07ch,0ffh,02dh,03fh,011h,021h,002h,05dh,0ffh,0ffh,064h,043h,048h,010h,062h,088h,0efh,0ffh,000h,0a4h,024h,034h,0deh,06bh,0ffh,0ffh,001h,004h,001h	; bf04  .Q.|.-?.!.]..dCH.b.....$4.k.....
	defb 080h,026h,000h,07fh,0ffh,014h,00ch,000h,090h,090h,002h,0ffh,0ffh,016h,088h,009h,024h,019h,024h,0ffh,0ffh,059h,0e9h,000h,038h,085h,0f2h,0ffh,0ffh,080h,004h,040h	; bf24  .&..............$.$..Y..8......@
	defb 030h,0cah,008h,07fh,0ffh,053h,02ch,030h,000h,0c0h,006h,0ffh,0ffh,080h,0a2h,014h,09eh,088h,076h,0ffh,0ffh,0deh,0c2h,040h,0a2h,0c3h,0aeh,0ffh,0ffh,020h,025h,040h	; bf44  0....S,0..........v....@..... %@
	defb 09ch,010h,004h,0ffh,0ffh,021h,08bh,040h,0c8h,021h,085h,0ffh,0ffh,009h,003h,000h,056h,08fh,092h,0ffh,0ffh,006h,071h,000h,041h,0e0h,040h,07fh,0ffh,030h,024h,000h	; bf64  .....!.@.!......V.....q.A.@..0$.
	defb 0c4h,07ch,0c5h,0ffh,0ffh,002h,0cah,040h,072h,082h,060h,06fh,0ffh,0dch,092h,018h,030h,0c8h,012h,0ffh,0ffh,03ah,015h,040h,047h,068h,005h,0ffh,0ffh,0a0h,080h,004h	; bf84  .|.....@r.`o....0....:.@Gh......
	defb 040h,067h,008h,0fdh,0ffh,02ch,0f8h,010h,080h,0abh,083h,0dfh,0ffh,05ah,065h,010h,010h,084h,000h,07fh,0ffh,03eh,088h,0b1h,080h,085h,0feh,0ffh,0ffh,01ch,001h,008h	; bfa4  @g...,.......Ze......>..........
	defb 048h,0bbh,0e2h,07fh,0ffh,0e6h,0d3h,050h,0f4h,027h,004h,07fh,0ffh,000h,000h,000h,000h,082h,002h,0d1h,06bh,000h,004h,000h,000h,003h,002h,087h,0ffh,093h,01bh,008h	; bfc4  H......P.'..........k...........
	defb 000h,0a0h,001h,07eh,0ffh,0c7h,065h,040h,0c8h,0b5h,080h,0ffh,0ffh,0a0h,0b2h,00ah,0aah,0c8h,060h,0ffh,0bdh,008h,000h,000h,001h,004h,006h,0cah	; bfe4  ...~..e@..........`.........
