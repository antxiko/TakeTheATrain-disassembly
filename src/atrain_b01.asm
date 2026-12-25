; ==========================================================================
; Take the A Train - Artdink / Pony Canyon - MSX2 - MegaROM de 128 KB (ASCII 16 KB) con RAM con pila
; Banco 1
; ==========================================================================
; Los trozos de este banco, en el orden en que estan en la ROM. Cada uno se ensambla aparte, con su org:
;   b01       ROM 04000-07FFF, corre o se lee en 8000: el programa en BASIC

;#### TROZO b01

; El programa en BASIC, en la ventana 0x8000. Cada linea lleva encima lo que dice, tal como lo ensena LIST, y lo que hace.

	org 08000h

	defb 041h,042h	; 8000  AB: es un cartucho
	defw 00000h,00000h,00000h	; 8002  ni INIT, ni CALL, ni aparato
	defw 08020h	; 8008  TEXT: el programa en BASIC
	defs 22,000h	; 800a
	defb 000h	; 8020  un 0 antes de la primera linea

; ----------------------------------------------------------------------
; ARRANQUE
; ----------------------------------------------------------------------
; > Un comentario de los autores: 4/7, 11:00. AT23
; 1000 '4/7  11:00 AT23
LINEA_1000:
	defw 08038h,1000	; 8021  la linea siguiente y el numero de esta
	defb 03ah,08fh,0e6h,034h,02fh,037h,020h,020h,031h,031h,03ah,030h,030h,020h,041h,054h,032h,033h,000h	; 8025

; > 0xF6C2 es VARTAB: las variables del BASIC empezaran en 0xC000, donde el codigo maquina las espera
; 1010 POKE &HF6C2,&H0:POKE &HF6C3,&HC0
LINEA_1010:
	defw 08050h,1010	; 8038  la linea siguiente y el numero de esta
	defb 098h,020h,00ch,0c2h,0f6h,02ch,00ch,000h,000h,03ah,098h,020h,00ch,0c3h,0f6h,02ch,00ch,0c0h,000h,000h	; 803c

; > 300 bytes para textos, y la memoria del BASIC acaba en 0xC77F: detras va el codigo maquina
; 1040 CLEAR 300,&HC77F
LINEA_1040:
	defw 0805eh,1040	; 8050  la linea siguiente y el numero de esta
	defb 092h,020h,01ch,02ch,001h,02ch,00ch,07fh,0c7h,000h	; 8054

; > CTRL+STOP pasa por la linea 1110
; 1050 ON STOP GOSUB 1110:STOP ON
LINEA_1050:
	defw 08070h,1050	; 805e  la linea siguiente y el numero de esta
	defb 095h,020h,090h,020h,08dh,020h,00eh,056h,004h,03ah,090h,020h,095h,000h	; 8062

; > Si no es la primera partida, las teclas de funcion ya estan borradas
; 1055 IF PEEK(&HC8EF)<>0 THEN 1090
LINEA_1055:
	defw 08087h,1055	; 8070  la linea siguiente y el numero de esta
	defb 08bh,020h,0ffh,097h,028h,00ch,0efh,0c8h,029h,0f0h,0eeh,011h,020h,0dah,020h,00eh,042h,004h,000h	; 8074

; > Las teclas de funcion, vacias
; 1060 KEY 1,"":KEY 2,"":KEY 3,"":KEY 4,"":KEY 5,""
LINEA_1060:
	defw 080aeh,1060	; 8087  la linea siguiente y el numero de esta
	defb 0cch,020h,012h,02ch,022h,022h,03ah,0cch,020h,013h,02ch,022h,022h,03ah,0cch,020h,014h,02ch,022h,022h,03ah,0cch,020h,015h	; 808b
	defb 02ch,022h,022h,03ah,0cch,020h,016h,02ch,022h,022h,000h	; 80a3

; 1070 KEY 6,"":KEY 7,"":KEY 8,"":KEY 9,"":KEY 10,""
LINEA_1070:
	defw 080d6h,1070	; 80ae  la linea siguiente y el numero de esta
	defb 0cch,020h,017h,02ch,022h,022h,03ah,0cch,020h,018h,02ch,022h,022h,03ah,0cch,020h,019h,02ch,022h,022h,03ah,0cch,020h,01ah	; 80b2
	defb 02ch,022h,022h,03ah,0cch,020h,00fh,00ah,02ch,022h,022h,000h	; 80ca

; > Da de alta las variables, en un orden que no se puede cambiar
; 1090 GOSUB 10010
LINEA_1090:
	defw 080e0h,1090	; 80d6  la linea siguiente y el numero de esta
	defb 08dh,020h,00eh,01ah,027h,000h	; 80da

; > Al titulo
; 1105 GOTO 2010
LINEA_1105:
	defw 080eah,1105	; 80e0  la linea siguiente y el numero de esta
	defb 089h,020h,00eh,0dah,007h,000h	; 80e4

; > Al pulsar CTRL+STOP: pone la paleta y acaba
; 1110 DEF USR=&HC861:ZZ=USR(0):END
;     C861 usr_paleta_y_borra: Borra la pagina y pone la paleta del banco 5
LINEA_1110:
	defw 08100h,1110	; 80ea  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,061h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,081h,000h	; 80ee

; 2000 '@2000
LINEA_2000:
	defw 0810dh,2000	; 8100  la linea siguiente y el numero de esta
	defb 03ah,08fh,0e6h,040h,032h,030h,030h,030h,000h	; 8104

; ----------------------------------------------------------------------
; EL TITULO Y LAS DOS PREGUNTAS
; ----------------------------------------------------------------------
; > Apunta las ranuras, vuelve a copiar el codigo desde 0xCA00 y pinta la pantalla de juego
; 2010 DEF USR=&HC780:ZZ=USR(0):DEF USR=&HC8E0:ZZ=USR(0):DEF USR=&HC85E:ZZ=USR(0)
;     C780 usr_apunta_ranuras: Guarda en C877 y C878 las ranuras con las que corre el BASIC
;     C8E0 usr_rehace_codigo: Vuelve a copiar del banco 4 el codigo de 0xCA00 en adelante
;     C85E usr_pantalla_de_juego: SCREEN 5, los dibujos del banco 2 y la pagina de los recuadros
LINEA_2010:
	defw 08141h,2010	; 810d  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,080h,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,097h,020h,0ddh,0efh,00ch,0e0h,0c8h,03ah	; 8111
	defb 05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,097h,020h,0ddh,0efh,00ch,05eh,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; 8129

; > El rotulo, y nada mas
; 2020 DEF USR=&HC8E3:ZZ=USR(0):DEF USR=&HC8BF:ZZ=USR(0)
;     C8E3 usr_pinta_titulo: Borra y pinta el rotulo del banco 5
;     C8BF usr_nada_4_C8BF: Un `ret`
LINEA_2020:
	defw 08165h,2020	; 8141  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,0e3h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,097h,020h,0ddh,0efh,00ch,0bfh,0c8h,03ah	; 8145
	defb 05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; 815d

; > Espera el espacio
; 2030 IF INKEY$<>" "THEN 2030
LINEA_2030:
	defw 08177h,2030	; 8165  la linea siguiente y el numero de esta
	defb 08bh,020h,0ech,0f0h,0eeh,022h,020h,022h,0dah,020h,00eh,0eeh,007h,000h	; 8169

; > La fotografia de la locomotora
; 2031 DEF USR=&HC8E6:ZZ=USR(0)
;     C8E6 usr_pinta_fotografia: La fotografia de la locomotora, de los bancos 6 y 7
LINEA_2031:
	defw 0818bh,2031	; 8177  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,0e6h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; 817b

; > NEW GAME (Y/N) y despues THEME MUSIC (Y/N)
; 2032 GOSUB 15010:DEF USR=&HC8E9:ZZ=USR(0)
;     C8E9 usr_pregunta_musica: THEME MUSIC (Y/N)
LINEA_2032:
	defw 081a5h,2032	; 818b  la linea siguiente y el numero de esta
	defb 08dh,020h,00eh,0a2h,03ah,03ah,097h,020h,0ddh,0efh,00ch,0e9h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; 818f

; > Espera una tecla
; 2034 K$=INKEY$:IF K$="" THEN 2034
LINEA_2034:
	defw 081bch,2034	; 81a5  la linea siguiente y el numero de esta
	defb 04bh,024h,0efh,0ech,03ah,08bh,020h,04bh,024h,0efh,022h,022h,020h,0dah,020h,00eh,0f2h,007h,000h	; 81a9

; > Y: la musica entera
; 2036 IF K$="Y"OR K$="y"THEN GOTO 2040
LINEA_2036:
	defw 081d8h,2036	; 81bc  la linea siguiente y el numero de esta
	defb 08bh,020h,04bh,024h,0efh,022h,059h,022h,0f7h,020h,04bh,024h,0efh,022h,079h,022h,0dah,020h,089h,020h,00eh,0f8h,007h,000h	; 81c0

; > N: solo la primera orden de la musica, que no suena; otra tecla, pitido y otra vez
; 2038 IF K$="N"OR K$="n"THEN GOSUB 52140:GOTO 2045 ELSE GOSUB 51000:GOTO 2034
LINEA_2038:
	defw 08209h,2038	; 81d8  la linea siguiente y el numero de esta
	defb 08bh,020h,04bh,024h,0efh,022h,04eh,022h,0f7h,020h,04bh,024h,0efh,022h,06eh,022h,0dah,020h,08dh,020h,00eh,0ach,0cbh,03ah	; 81dc
	defb 089h,020h,00eh,0fdh,007h,020h,03ah,0a1h,020h,08dh,020h,00eh,038h,0c7h,03ah,089h,020h,00eh,0f2h,007h,000h	; 81f4

; > La musica
; 2040 GOSUB 50140
LINEA_2040:
	defw 08213h,2040	; 8209  la linea siguiente y el numero de esta
	defb 08dh,020h,00eh,0dch,0c3h,000h	; 820d

; > Espera a que se acabe
; 2045 IF PLAY(0) THEN 2045
LINEA_2045:
	defw 08224h,2045	; 8213  la linea siguiente y el numero de esta
	defb 08bh,020h,0c1h,028h,011h,029h,020h,0dah,020h,00eh,0fdh,007h,000h	; 8217

; > A la partida
; 2050 GOTO 21010
LINEA_2050:
	defw 0822eh,2050	; 8224  la linea siguiente y el numero de esta
	defb 089h,020h,00eh,012h,052h,000h	; 8228

; 10000 '@10000
LINEA_10000:
	defw 0823ch,10000	; 822e  la linea siguiente y el numero de esta
	defb 03ah,08fh,0e6h,040h,031h,030h,030h,030h,030h,000h	; 8232

; ----------------------------------------------------------------------
; LAS VARIABLES
; ----------------------------------------------------------------------
; > Todo enteros salvo las que empiezan por Z, de doble precision; S, las 25 casillas de alrededor del tren A
; 10010 DEFINT A-Y:DEFDBL Z:DIM S(24)
LINEA_10010:
	defw 08252h,10010	; 823c  la linea siguiente y el numero de esta
	defb 0ach,020h,041h,0f2h,059h,03ah,0aeh,020h,05ah,03ah,086h,020h,053h,028h,00fh,018h,029h,000h	; 8240

; > Aqui se dan de alta, y el orden decide su direccion: A0 queda en 0xC003, A1 en 0xC008 y asi de cinco en cinco
; 10020 A0=0:A1=0:A2=0:PF=0:PX=0:PY=0:PT=0:PD=0:A8=0:A9=0
LINEA_10020:
	defw 08288h,10020	; 8252  la linea siguiente y el numero de esta
	defb 041h,030h,0efh,011h,03ah,041h,031h,0efh,011h,03ah,041h,032h,0efh,011h,03ah,050h,046h,0efh,011h,03ah,050h,058h,0efh,011h	; 8256
	defb 03ah,050h,059h,0efh,011h,03ah,050h,054h,0efh,011h,03ah,050h,044h,0efh,011h,03ah,041h,038h,0efh,011h,03ah,041h,039h,0efh	; 826e
	defb 011h,000h	; 8286

; 10030 TN=0:TD=0:TX=0:TY=0:T1=0:T2=0:T3=0:T4=0:TF=0:TM=0
LINEA_10030:
	defw 082beh,10030	; 8288  la linea siguiente y el numero de esta
	defb 054h,04eh,0efh,011h,03ah,054h,044h,0efh,011h,03ah,054h,058h,0efh,011h,03ah,054h,059h,0efh,011h,03ah,054h,031h,0efh,011h	; 828c
	defb 03ah,054h,032h,0efh,011h,03ah,054h,033h,0efh,011h,03ah,054h,034h,0efh,011h,03ah,054h,046h,0efh,011h,03ah,054h,04dh,0efh	; 82a4
	defb 011h,000h	; 82bc

; 10040 T8=0:T9=0:TP=0:TC=0:TS=0:TR=0:TZ=0:MF=0:M1=0:M2=0
LINEA_10040:
	defw 082f4h,10040	; 82be  la linea siguiente y el numero de esta
	defb 054h,038h,0efh,011h,03ah,054h,039h,0efh,011h,03ah,054h,050h,0efh,011h,03ah,054h,043h,0efh,011h,03ah,054h,053h,0efh,011h	; 82c2
	defb 03ah,054h,052h,0efh,011h,03ah,054h,05ah,0efh,011h,03ah,04dh,046h,0efh,011h,03ah,04dh,031h,0efh,011h,03ah,04dh,032h,0efh	; 82da
	defb 011h,000h	; 82f2

; 10050 SF=0:ST=0:SS=0:SI=0:SH=0:SR=0
LINEA_10050:
	defw 08316h,10050	; 82f4  la linea siguiente y el numero de esta
	defb 053h,046h,0efh,011h,03ah,053h,054h,0efh,011h,03ah,053h,053h,0efh,011h,03ah,053h,049h,0efh,011h,03ah,053h,048h,0efh,011h	; 82f8
	defb 03ah,053h,052h,0efh,011h,000h	; 8310

; 10060 BM=0:BP=0:XM=0:YM=0:TE=0:W1=0:W2=0:DY=0
LINEA_10060:
	defw 08342h,10060	; 8316  la linea siguiente y el numero de esta
	defb 042h,04dh,0efh,011h,03ah,042h,050h,0efh,011h,03ah,058h,04dh,0efh,011h,03ah,059h,04dh,0efh,011h,03ah,054h,045h,0efh,011h	; 831a
	defb 03ah,057h,031h,0efh,011h,03ah,057h,032h,0efh,011h,03ah,044h,059h,0efh,011h,000h	; 8332

; 10070 TI=0:CM=0:QM=0:QP=0:RN=0:WF=0:AC=0:DN=0
LINEA_10070:
	defw 0836eh,10070	; 8342  la linea siguiente y el numero de esta
	defb 054h,049h,0efh,011h,03ah,043h,04dh,0efh,011h,03ah,051h,04dh,0efh,011h,03ah,051h,050h,0efh,011h,03ah,052h,04eh,0efh,011h	; 8346
	defb 03ah,057h,046h,0efh,011h,03ah,041h,043h,0efh,011h,03ah,044h,04eh,0efh,011h,000h	; 835e

; 10080 MS=0:RM=0:KB=0:RP=0:WN=0:TT=0:RJ=0:YR=0
LINEA_10080:
	defw 0839ah,10080	; 836e  la linea siguiente y el numero de esta
	defb 04dh,053h,0efh,011h,03ah,052h,04dh,0efh,011h,03ah,04bh,042h,0efh,011h,03ah,052h,050h,0efh,011h,03ah,057h,04eh,0efh,011h	; 8372
	defb 03ah,054h,054h,0efh,011h,03ah,052h,04ah,0efh,011h,03ah,059h,052h,0efh,011h,000h	; 838a

; 10090 NP=0:NS=0:MT=0:OT=0:R1=0:CS=0:V1=0:V2=0
LINEA_10090:
	defw 083c6h,10090	; 839a  la linea siguiente y el numero de esta
	defb 04eh,050h,0efh,011h,03ah,04eh,053h,0efh,011h,03ah,04dh,054h,0efh,011h,03ah,04fh,054h,0efh,011h,03ah,052h,031h,0efh,011h	; 839e
	defb 03ah,043h,053h,0efh,011h,03ah,056h,031h,0efh,011h,03ah,056h,032h,0efh,011h,000h	; 83b6

; 10100 VF=0:RD=0:MV=0:Q0=0:Q1=0:Q2=0:Q3=0:Q4=0
LINEA_10100:
	defw 083f2h,10100	; 83c6  la linea siguiente y el numero de esta
	defb 056h,046h,0efh,011h,03ah,052h,044h,0efh,011h,03ah,04dh,056h,0efh,011h,03ah,051h,030h,0efh,011h,03ah,051h,031h,0efh,011h	; 83ca
	defb 03ah,051h,032h,0efh,011h,03ah,051h,033h,0efh,011h,03ah,051h,034h,0efh,011h,000h	; 83e2

; 10110 B0=0:B1=0:B2=0:YX=0
LINEA_10110:
	defw 0840ah,10110	; 83f2  la linea siguiente y el numero de esta
	defb 042h,030h,0efh,011h,03ah,042h,031h,0efh,011h,03ah,042h,032h,0efh,011h,03ah,059h,058h,0efh,011h,000h	; 83f6

; 10330 RETURN
LINEA_10330:
	defw 08410h,10330	; 840a  la linea siguiente y el numero de esta
	defb 08eh,000h	; 840e

; 15000 '@15000
LINEA_15000:
	defw 0841eh,15000	; 8410  la linea siguiente y el numero de esta
	defb 03ah,08fh,0e6h,040h,031h,035h,030h,030h,030h,000h	; 8414

; ----------------------------------------------------------------------
; PARTIDA NUEVA O GUARDADA
; ----------------------------------------------------------------------
; > La pantalla de juego
; 15010 DEF USR=&HC85E:ZZ=USR(0)
;     C85E usr_pantalla_de_juego: SCREEN 5, los dibujos del banco 2 y la pagina de los recuadros
LINEA_15010:
	defw 08432h,15010	; 841e  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,05eh,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; 8422

; 15020 '
LINEA_15020:
	defw 0843ah,15020	; 8432  la linea siguiente y el numero de esta
	defb 03ah,08fh,0e6h,000h	; 8436

; > NEW GAME (Y/N)
; 15040 DEF USR=&HC8BC:ZZ=USR(0)
;     C8BC usr_pregunta_nueva: NEW GAME (Y/N)
LINEA_15040:
	defw 0844eh,15040	; 843a  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,0bch,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; 843e

; > Espera una tecla
; 15050 K$=INKEY$:IF K$="" THEN 15050
LINEA_15050:
	defw 08465h,15050	; 844e  la linea siguiente y el numero de esta
	defb 04bh,024h,0efh,0ech,03ah,08bh,020h,04bh,024h,0efh,022h,022h,020h,0dah,020h,00eh,0cah,03ah,000h	; 8452

; > Y: el mapa y las fichas, de la ROM
; 15060 IF K$="Y"OR K$="y"THEN DEF USR=&HC89B:ZZ=USR(0):RETURN
;     C89B usr_partida_nueva: El mapa y las fichas, de la ROM
LINEA_15060:
	defw 0848dh,15060	; 8465  la linea siguiente y el numero de esta
	defb 08bh,020h,04bh,024h,0efh,022h,059h,022h,0f7h,020h,04bh,024h,0efh,022h,079h,022h,0dah,020h,097h,020h,0ddh,0efh,00ch,09bh	; 8469
	defb 0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08eh,000h	; 8481

; > N: mira si hay una partida en la RAM con pila; otra tecla, pitido y otra vez
; 15070 IF K$="N"OR K$="n"THEN DEF USR=&HC892:ZZ=USR(0) ELSE GOSUB 51000:GOTO 15020
;     C892 usr_hay_partida: C8B8 = 255 si en la RAM con pila estan 55 y AA
LINEA_15070:
	defw 084c2h,15070	; 848d  la linea siguiente y el numero de esta
	defb 08bh,020h,04bh,024h,0efh,022h,04eh,022h,0f7h,020h,04bh,024h,0efh,022h,06eh,022h,0dah,020h,097h,020h,0ddh,0efh,00ch,092h	; 8491
	defb 0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,020h,03ah,0a1h,020h,08dh,020h,00eh,038h,0c7h,03ah,089h,020h,00eh,0ach,03ah	; 84a9
	defb 000h	; 84c1

; > No la hay: NOT SAVE !, pitido, y vuelve a preguntar
; 15072 IF PEEK(&HC8B8)=0 THEN DEF USR=&HC8CE:ZZ=USR(0):GOSUB 51000:FOR ZZ=0 TO 300:NEXT ZZ:GOTO 15020
;     C8CE usr_rotulo_sin_grabar: NOT SAVE !
LINEA_15072:
	defw 08502h,15072	; 84c2  la linea siguiente y el numero de esta
	defb 08bh,020h,0ffh,097h,028h,00ch,0b8h,0c8h,029h,0efh,011h,020h,0dah,020h,097h,020h,0ddh,0efh,00ch,0ceh,0c8h,03ah,05ah,05ah	; 84c6
	defb 0efh,0ddh,028h,011h,029h,03ah,08dh,020h,00eh,038h,0c7h,03ah,082h,020h,05ah,05ah,0efh,011h,020h,0d9h,020h,01ch,02ch,001h	; 84de
	defb 03ah,083h,020h,05ah,05ah,03ah,089h,020h,00eh,0ach,03ah,000h	; 84f6

; > La hay: la recupera
; 15074 DEF USR=&HC898:ZZ=USR(0):RETURN
;     C898 usr_recupera: Al reves
LINEA_15074:
	defw 08518h,15074	; 8502  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,098h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08eh,000h	; 8506

; 21000 'main.BAS No.200586
LINEA_21000:
	defw 08532h,21000	; 8518  la linea siguiente y el numero de esta
	defb 03ah,08fh,0e6h,06dh,061h,069h,06eh,02eh,042h,041h,053h,020h,04eh,06fh,02eh,032h,030h,030h,035h,038h,036h,000h	; 851c

; ----------------------------------------------------------------------
; LA PARTIDA
; ----------------------------------------------------------------------
; > La paleta, el informe, las variables guardadas, el dinero (ZS = W1 x 256 + W2), el color de la hora y el mapa
; 21010 DEF USR=&HC861:ZZ=USR(0):DEF USR=&HC780:ZZ=USR(0):DEF USR=&HC85E:ZZ=USR(0):DEF USR=&H156:ZZ=USR(0):DEF USR=&HC834:ZZ=USR(0):DEF USR=&HC7E3:ZZ=USR(0):ZS=W1*256+W2:DEF USR=&HC7A1:ZZ=USR(0):A2=BP:DEF USR=&HC7F5:ZZ=USR(0):WF=1
;     C861 usr_paleta_y_borra: Borra la pagina y pone la paleta del banco 5
;     C780 usr_apunta_ranuras: Guarda en C877 y C878 las ranuras con las que corre el BASIC
;     C85E usr_pantalla_de_juego: SCREEN 5, los dibujos del banco 2 y la pagina de los recuadros
;     0156 BIOS KILBUF: olvida las teclas que esten esperando
;     C834 usr_borra_pantalla: Rellena la pagina 1 entera del color 1
;     C7E3 usr_recupera_variables: Al reves: de 0x7A80 a las variables del BASIC
;     C7A1 usr_color_de_ahora: Pone el color del suelo que toca a la hora que es
;     C7F5 usr_pinta_mapa: Pinta las 25 filas de la ventana y los trenes que se vean
LINEA_21010:
	defw 085ceh,21010	; 8532  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,061h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,097h,020h,0ddh,0efh,00ch,080h,0c7h,03ah	; 8536
	defb 05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,097h,020h,0ddh,0efh,00ch,05eh,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah	; 854e
	defb 097h,020h,0ddh,0efh,00ch,056h,001h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,097h,020h,0ddh,0efh,00ch,034h,0c8h,03ah	; 8566
	defb 05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,097h,020h,0ddh,0efh,00ch,0e3h,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah	; 857e
	defb 05ah,053h,0efh,057h,031h,0f3h,01ch,000h,001h,0f1h,057h,032h,03ah,097h,020h,0ddh,0efh,00ch,0a1h,0c7h,03ah,05ah,05ah,0efh	; 8596
	defb 0ddh,028h,011h,029h,03ah,041h,032h,0efh,042h,050h,03ah,097h,020h,0ddh,0efh,00ch,0f5h,0c7h,03ah,05ah,05ah,0efh,0ddh,028h	; 85ae
	defb 011h,029h,03ah,057h,046h,0efh,012h,000h	; 85c6

; > El panel que toque: el informe, el de siempre o el de los ajustes
; 21020 IF RP=1 THEN GOSUB 21550 ELSE IF CM=0 THEN DEF USR=&HC7C2:ZZ=USR(0) ELSE IF DN=1 THEN DEF USR=&HC7D7:ZZ=USR(0)
;     C7C2 usr_panel_con_pitido: Pita, borra y pinta el panel de siempre
;     C7D7 usr_panel_ajustes: El panel de los puntos y las estaciones
LINEA_21020:
	defw 08619h,21020	; 85ce  la linea siguiente y el numero de esta
	defb 08bh,020h,052h,050h,0efh,012h,020h,0dah,020h,08dh,020h,00eh,02eh,054h,020h,03ah,0a1h,020h,08bh,020h,043h,04dh,0efh,011h	; 85d2
	defb 020h,0dah,020h,097h,020h,0ddh,0efh,00ch,0c2h,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,020h,03ah,0a1h,020h,08bh,020h	; 85ea
	defb 044h,04eh,0efh,012h,020h,0dah,020h,097h,020h,0ddh,0efh,00ch,0d7h,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; 8602

; > TN = 10: empieza por el final de una vuelta. CH dira como se ha perdido
; 21030 TN=10:KB=0:WN=0:CH=0
LINEA_21030:
	defw 08632h,21030	; 8619  la linea siguiente y el numero de esta
	defb 054h,04eh,0efh,00fh,00ah,03ah,04bh,042h,0efh,011h,03ah,057h,04eh,0efh,011h,03ah,043h,048h,0efh,011h,000h	; 861d

; > Una vuelta son los trenes 0 a 7; detras, media hora mas
; 21040 IF TN>TE THEN GOTO 21110
LINEA_21040:
	defw 08646h,21040	; 8632  la linea siguiente y el numero de esta
	defb 08bh,020h,054h,04eh,0eeh,054h,045h,020h,0dah,020h,089h,020h,00eh,076h,052h,000h	; 8636

; > Carga el tren TN. Con el informe abierto: lee el teclado, refresca el informe, y el tren A sigue en marcha
; 21050 DEF USR=&HC81F:ZZ=USR(0):IF RP<>0 THEN DEF USR=&HC7F2:ZZ=USR(0):GOSUB 21630:GOSUB 21850:GOTO 21080
;     C81F usr_carga_tren: Las 16 variables del tren, desde su ficha
;     C7F2 usr_lee_teclado: La tecla pulsada, a KB, con las letras traducidas a cifras y ordenes
LINEA_21050:
	defw 08686h,21050	; 8646  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,01fh,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08bh,020h,052h,050h,0f0h,0eeh,011h,020h	; 864a
	defb 0dah,020h,097h,020h,0ddh,0efh,00ch,0f2h,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08dh,020h,00eh,07eh,054h,03ah	; 8662
	defb 08dh,020h,00eh,05ah,055h,03ah,089h,020h,00eh,058h,052h,000h	; 867a

; > De noche y en los ajustes: lee el teclado, atiende los ajustes, y el tren A sigue en marcha
; 21060 IF CM<>0 AND DN<>0 THEN DEF USR=&HC7F2:ZZ=USR(0):DEF USR=&HC7DD:ZZ=USR(0):GOSUB 21850:GOTO 21080
;     C7F2 usr_lee_teclado: La tecla pulsada, a KB, con las letras traducidas a cifras y ordenes
;     C7DD usr_turno_de_ajustes: Una tecla del modo de ajustes
LINEA_21060:
	defw 086c8h,21060	; 8686  la linea siguiente y el numero de esta
	defb 08bh,020h,043h,04dh,0f0h,0eeh,011h,020h,0f6h,020h,044h,04eh,0f0h,0eeh,011h,020h,0dah,020h,097h,020h,0ddh,0efh,00ch,0f2h	; 868a
	defb 0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,097h,020h,0ddh,0efh,00ch,0ddh,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h	; 86a2
	defb 029h,03ah,08dh,020h,00eh,05ah,055h,03ah,089h,020h,00eh,058h,052h,000h	; 86ba

; > Si no, el teclado se lee dos veces por vuelta, con los trenes 0 y 4, y el tren A obedece
; 21070 IF TN MOD 4=0 THEN DEF USR=&HC7F2:ZZ=USR(0):GOSUB 21890
;     C7F2 usr_lee_teclado: La tecla pulsada, a KB, con las letras traducidas a cifras y ordenes
LINEA_21070:
	defw 086efh,21070	; 86c8  la linea siguiente y el numero de esta
	defb 08bh,020h,054h,04eh,020h,0fbh,020h,015h,0efh,011h,020h,0dah,020h,097h,020h,0ddh,0efh,00ch,0f2h,0c7h,03ah,05ah,05ah,0efh	; 86cc
	defb 0ddh,028h,011h,029h,03ah,08dh,020h,00eh,082h,055h,000h	; 86e4

; > Mueve el tren TN, lo guarda y mira si choca
; 21080 GOSUB 21390:DEF USR=&HC81C:ZZ=USR(0):GOSUB 21160
;     C81C usr_guarda_tren: Las 16 variables del tren, a su ficha
LINEA_21080:
	defw 0870fh,21080	; 86ef  la linea siguiente y el numero de esta
	defb 08dh,020h,00eh,08eh,053h,03ah,097h,020h,0ddh,0efh,00ch,01ch,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08dh,020h	; 86f3
	defb 00eh,0a8h,052h,000h	; 870b

; > La tecla / abre y cierra el informe
; 21090 IF KB=&H2F THEN IF RP=0 THEN GOSUB 21550 ELSE DEF USR=&HC883:ZZ=USR(0):DEF USR=&HC7B6:ZZ=USR(0):DEF USR=&HC7B0:ZZ=USR(0)
;     C883 usr_ensena_mapa: Pone a la vista la pagina 1, el mapa
;     C7B6 usr_cierra_informe: Quita el informe y repinta el mapa
;     C7B0 usr_pinta_panel: El panel que toque: ajustes de noche, o el de siempre
LINEA_21090:
	defw 08760h,21090	; 870f  la linea siguiente y el numero de esta
	defb 08bh,020h,04bh,042h,0efh,00ch,02fh,000h,020h,0dah,020h,08bh,020h,052h,050h,0efh,011h,020h,0dah,020h,08dh,020h,00eh,02eh	; 8713
	defb 054h,020h,03ah,0a1h,020h,097h,020h,0ddh,0efh,00ch,083h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,097h,020h,0ddh	; 872b
	defb 0efh,00ch,0b6h,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,097h,020h,0ddh,0efh,00ch,0b0h,0c7h,03ah,05ah,05ah,0efh	; 8743
	defb 0ddh,028h,011h,029h,000h	; 875b

; > Las teclas generales y el tren siguiente
; 21100 DEF USR=&HC79B:ZZ=USR(0):GOTO 21040
;     C79B usr_teclas_generales: Las teclas que valen siempre, el fin del plazo y el paso al tren siguiente
LINEA_21100:
	defw 0877ah,21100	; 8760  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,09bh,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,089h,020h,00eh,030h,052h,000h	; 8764

; > Fin de la vuelta: a medianoche, las cuentas
; 21110 IF TI<>0 OR TT<>0 THEN 21140
LINEA_21110:
	defw 08794h,21110	; 877a  la linea siguiente y el numero de esta
	defb 08bh,020h,054h,049h,0f0h,0eeh,011h,020h,0f7h,020h,054h,054h,0f0h,0eeh,011h,020h,0dah,020h,00eh,094h,052h,000h	; 877e

; > GASTOS DEL DIA: lo gastado (QM), mas (256 - fila mas al norte) elevado a 1,2 entre 4, mas 30; y los ingresos (QP)
; 21120 Q0=QM+((256-YR)^1.2)/4+30:ZS=ZS-Q0+QP
LINEA_21120:
	defw 087c0h,21120	; 8794  la linea siguiente y el numero de esta
	defb 051h,030h,0efh,051h,04dh,0f1h,028h,028h,01ch,000h,001h,0f2h,059h,052h,029h,0f5h,01dh,041h,012h,000h,000h,029h,0f4h,015h	; 8798
	defb 0f1h,00fh,01eh,03ah,05ah,053h,0efh,05ah,053h,0f2h,051h,030h,0f1h,051h,050h,000h	; 87b0

; > Con menos de 2000 avisa una vez de que el dinero peligra; con menos de 0 se acaba la partida
; 21130 IF ZS>2000 THEN KN=0 ELSE IF ZS<0 THEN CH=3:GOTO 22810 ELSE IF KN=0 THEN KN=1:MS=16
LINEA_21130:
	defw 08802h,21130	; 87c0  la linea siguiente y el numero de esta
	defb 08bh,020h,05ah,053h,0eeh,01ch,0d0h,007h,020h,0dah,020h,04bh,04eh,0efh,011h,020h,03ah,0a1h,020h,08bh,020h,05ah,053h,0f0h	; 87c4
	defb 011h,020h,0dah,020h,043h,048h,0efh,014h,03ah,089h,020h,00eh,01ah,059h,020h,03ah,0a1h,020h,08bh,020h,04bh,04eh,0efh,011h	; 87dc
	defb 020h,0dah,020h,04bh,04eh,0efh,012h,03ah,04dh,053h,0efh,00fh,010h,000h	; 87f4

; > Media hora mas. Si hay un suceso, lo atiende
; 21140 DEF USR=&HC79E:ZZ=USR(0):IF WN<>0 THEN GOTO 22780
;     C79E usr_avanza_reloj: Media hora mas; a medianoche cierra las cuentas del dia
LINEA_21140:
	defw 08826h,21140	; 8802  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,09eh,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08bh,020h,057h,04eh,0f0h,0eeh,011h,020h	; 8806
	defb 0dah,020h,089h,020h,00eh,0fch,058h,000h	; 881e

; 21150 GOTO 21050
LINEA_21150:
	defw 08830h,21150	; 8826  la linea siguiente y el numero de esta
	defb 089h,020h,00eh,03ah,052h,000h	; 882a

; ----------------------------------------------------------------------
; LOS CHOQUES
; ----------------------------------------------------------------------
; > Choca este tren con alguno?
; 21160 DEF USR=&HC822:ZZ=USR(0):IF TZ=0 THEN RETURN
;     C822 usr_busca_choque: TZ = 1 + el tren con el que choca, o 0
LINEA_21160:
	defw 0884fh,21160	; 8830  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,022h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08bh,020h,054h,05ah,0efh,011h,020h,0dah	; 8834
	defb 020h,08eh,000h	; 884c

; 21170 HX=TX:HY=TY
LINEA_21170:
	defw 0885fh,21170	; 884f  la linea siguiente y el numero de esta
	defb 048h,058h,0efh,054h,058h,03ah,048h,059h,0efh,054h,059h,000h	; 8853

; > Si es el del presidente el que choca o con el que chocan, se acaba: final 1
; 21180 TA=TN:DEF USR=&HC81C:ZZ=USR(0):IF TN=7 OR TZ=8 THEN GOSUB 21210:CH=1:GOTO 22810
;     C81C usr_guarda_tren: Las 16 variables del tren, a su ficha
LINEA_21180:
	defw 0889ah,21180	; 885f  la linea siguiente y el numero de esta
	defb 054h,041h,0efh,054h,04eh,03ah,097h,020h,0ddh,0efh,00ch,01ch,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08bh,020h	; 8863
	defb 054h,04eh,0efh,018h,020h,0f7h,020h,054h,05ah,0efh,019h,020h,0dah,020h,08dh,020h,00eh,0dah,052h,03ah,043h,048h,0efh,012h	; 887b
	defb 03ah,089h,020h,00eh,01ah,059h,000h	; 8893

; > Si es el tren A: puede ser un tren accidentado, y entonces lo retira
; 21190 IF TN=0 THEN GOSUB 21320:RETURN
LINEA_21190:
	defw 088afh,21190	; 889a  la linea siguiente y el numero de esta
	defb 08bh,020h,054h,04eh,0efh,011h,020h,0dah,020h,08dh,020h,00eh,048h,053h,03ah,08eh,000h	; 889e

; > Si es otro el que choca con el tren A, se acaba: final 2
; 21200 IF TZ=1 THEN GOSUB 21210:CH=2:GOTO 22810
LINEA_21200:
	defw 088cdh,21200	; 88af  la linea siguiente y el numero de esta
	defb 08bh,020h,054h,05ah,0efh,012h,020h,0dah,020h,08dh,020h,00eh,0dah,052h,03ah,043h,048h,0efh,013h,03ah,089h,020h,00eh,01ah	; 88b3
	defb 059h,000h	; 88cb

; > El otro tren tambien se accidenta
; 21210 TN=TZ-1:DEF USR=&HC81F:ZZ=USR(0)
;     C81F usr_carga_tren: Las 16 variables del tren, desde su ficha
LINEA_21210:
	defw 088e9h,21210	; 88cd  la linea siguiente y el numero de esta
	defb 054h,04eh,0efh,054h,05ah,0f2h,012h,03ah,097h,020h,0ddh,0efh,00ch,01fh,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; 88d1

; > Y este
; 21220 GOSUB 21230:TN=TA:DEF USR=&HC81F:ZZ=USR(0):GOSUB 21230:RETURN
;     C81F usr_carga_tren: Las 16 variables del tren, desde su ficha
LINEA_21220:
	defw 08911h,21220	; 88e9  la linea siguiente y el numero de esta
	defb 08dh,020h,00eh,0eeh,052h,03ah,054h,04eh,0efh,054h,041h,03ah,097h,020h,0ddh,0efh,00ch,01fh,0c8h,03ah,05ah,05ah,0efh,0ddh	; 88ed
	defb 028h,011h,029h,03ah,08dh,020h,00eh,0eeh,052h,03ah,08eh,000h	; 8905

; > Accidentado: TD = 0
; 21230 OT=0:IF TD=0 THEN RETURN ELSE TD=0:DEF USR=&HC81C:ZZ=USR(0)
;     C81C usr_guarda_tren: Las 16 variables del tren, a su ficha
LINEA_21230:
	defw 0893dh,21230	; 8911  la linea siguiente y el numero de esta
	defb 04fh,054h,0efh,011h,03ah,08bh,020h,054h,044h,0efh,011h,020h,0dah,020h,08eh,020h,03ah,0a1h,020h,054h,044h,0efh,011h,03ah	; 8915
	defb 097h,020h,0ddh,0efh,00ch,01ch,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; 892d

; > Las explosiones: donde han chocado y en la cola del tren
; 21240 IF HX=TX AND HY=TY THEN GOSUB 21280:GOSUB 21260 ELSE GOSUB 21260:GOSUB 21280
LINEA_21240:
	defw 0896eh,21240	; 893d  la linea siguiente y el numero de esta
	defb 08bh,020h,048h,058h,0efh,054h,058h,020h,0f6h,020h,048h,059h,0efh,054h,059h,020h,0dah,020h,08dh,020h,00eh,020h,053h,03ah	; 8941
	defb 08dh,020h,00eh,00ch,053h,020h,03ah,0a1h,020h,08dh,020h,00eh,00ch,053h,03ah,08dh,020h,00eh,020h,053h,000h	; 8959

; > La indemnizacion: 1800 mas 51 por pasajero
; 21250 DEF USR=&HC870:ZZ=USR(0):RETURN
;     C870 usr_gasto_accidente: 1800 mas 51 por pasajero
LINEA_21250:
	defw 08984h,21250	; 896e  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,070h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08eh,000h	; 8972

; > La cola; el tren A no tiene. Se paga lo que habia en la casilla
; 21260 IF TN<>0 THEN A1=T1:A2=T2:DEF USR=&HC801:ZZ=USR(0):A2=A2-BP:GOSUB 21290
;     C801 usr_danos: Lo que cuesta lo que habia en la casilla del accidente, y lo que queda
LINEA_21260:
	defw 089bdh,21260	; 8984  la linea siguiente y el numero de esta
	defb 08bh,020h,054h,04eh,0f0h,0eeh,011h,020h,0dah,020h,041h,031h,0efh,054h,031h,03ah,041h,032h,0efh,054h,032h,03ah,097h,020h	; 8988
	defb 0ddh,0efh,00ch,001h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,041h,032h,0efh,041h,032h,0f2h,042h,050h,03ah,08dh	; 89a0
	defb 020h,00eh,02ah,053h,000h	; 89b8

; 21270 RETURN
LINEA_21270:
	defw 089c3h,21270	; 89bd  la linea siguiente y el numero de esta
	defb 08eh,000h	; 89c1

; > La cabeza. Se paga lo que habia en la casilla
; 21280 A1=TX:A2=TY:DEF USR=&HC801:ZZ=USR(0):A2=A2-BP
;     C801 usr_danos: Lo que cuesta lo que habia en la casilla del accidente, y lo que queda
LINEA_21280:
	defw 089ech,21280	; 89c3  la linea siguiente y el numero de esta
	defb 041h,031h,0efh,054h,058h,03ah,041h,032h,0efh,054h,059h,03ah,097h,020h,0ddh,0efh,00ch,001h,0c8h,03ah,05ah,05ah,0efh,0ddh	; 89c7
	defb 028h,011h,029h,03ah,041h,032h,0efh,041h,032h,0f2h,042h,050h,000h	; 89df

; > Cinco veces los tres dibujos de la explosion, 205 a 207
; 21290 FOR L1=1 TO 5:A0=205:GOSUB 21300:A0=206:GOSUB 21300:A0=207:GOSUB 21300:NEXT:RETURN
LINEA_21290:
	defw 08a23h,21290	; 89ec  la linea siguiente y el numero de esta
	defb 082h,020h,04ch,031h,0efh,012h,020h,0d9h,020h,016h,03ah,041h,030h,0efh,00fh,0cdh,03ah,08dh,020h,00eh,034h,053h,03ah,041h	; 89f0
	defb 030h,0efh,00fh,0ceh,03ah,08dh,020h,00eh,034h,053h,03ah,041h,030h,0efh,00fh,0cfh,03ah,08dh,020h,00eh,034h,053h,03ah,083h	; 8a08
	defb 03ah,08eh,000h	; 8a20

; > Si se ve
; 21300 IF A2>=0 AND A2<=YM THEN DEF USR=&HC82E:ZZ=USR(0)
;     C82E usr_pinta_celda_calada: Como pinta_celda, pero el color 0 no tapa
LINEA_21300:
	defw 08a4ah,21300	; 8a23  la linea siguiente y el numero de esta
	defb 08bh,020h,041h,032h,0eeh,0efh,011h,020h,0f6h,020h,041h,032h,0f0h,0efh,059h,04dh,020h,0dah,020h,097h,020h,0ddh,0efh,00ch	; 8a27
	defb 02eh,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; 8a3f

; > El ruido
; 21310 B0=2:B1=7:B2=7:DEF USR=&HC795:ZZ=USR(0):RETURN
;     C795 usr_pitido: B0 ondas en el altavoz del teclado: B1 y B2, lo que duran la mitad de arriba y la de abajo
LINEA_21310:
	defw 08a6fh,21310	; 8a4a  la linea siguiente y el numero de esta
	defb 042h,030h,0efh,013h,03ah,042h,031h,0efh,018h,03ah,042h,032h,0efh,018h,03ah,097h,020h,0ddh,0efh,00ch,095h,0c7h,03ah,05ah	; 8a4e
	defb 05ah,0efh,0ddh,028h,011h,029h,03ah,08eh,000h	; 8a66

; > EL TREN A LLEGA A UNO ACCIDENTADO
; 21320 TN=TZ-1:DEF USR=&HC81F:ZZ=USR(0):L1=TX:L2=TY:L3=T1:L4=T2
;     C81F usr_carga_tren: Las 16 variables del tren, desde su ficha
LINEA_21320:
	defw 08aa3h,21320	; 8a6f  la linea siguiente y el numero de esta
	defb 054h,04eh,0efh,054h,05ah,0f2h,012h,03ah,097h,020h,0ddh,0efh,00ch,01fh,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah	; 8a73
	defb 04ch,031h,0efh,054h,058h,03ah,04ch,032h,0efh,054h,059h,03ah,04ch,033h,0efh,054h,031h,03ah,04ch,034h,0efh,054h,032h,000h	; 8a8b

; > Si no esta accidentado, chocan los dos y se acaba
; 21330 IF TD<>0 THEN GOSUB 21220:CH=2:GOTO 22810
LINEA_21330:
	defw 08ac2h,21330	; 8aa3  la linea siguiente y el numero de esta
	defb 08bh,020h,054h,044h,0f0h,0eeh,011h,020h,0dah,020h,08dh,020h,00eh,0e4h,052h,03ah,043h,048h,0efh,013h,03ah,089h,020h,00eh	; 8aa7
	defb 01ah,059h,000h	; 8abf

; > Lo retira: fila 255 y TM = 2, sin comprar
; 21340 TY=255:T2=255:T4=255:TM=2
LINEA_21340:
	defw 08addh,21340	; 8ac2  la linea siguiente y el numero de esta
	defb 054h,059h,0efh,00fh,0ffh,03ah,054h,032h,0efh,00fh,0ffh,03ah,054h,034h,0efh,00fh,0ffh,03ah,054h,04dh,0efh,013h,000h	; 8ac6

; > Repinta lo que habia debajo
; 21350 A1=L1:A2=L2:DEF USR=&HC80D:ZZ=USR(0):DEF USR=&HC7A7:ZZ=USR(0):A1=L3:A2=L4:DEF USR=&HC80D:ZZ=USR(0):DEF USR=&HC7A7:ZZ=USR(0)
;     C80D usr_lee_mapa: A0 = mapa(A1, A2)
;     C7A7 usr_pinta_si_se_ve: Pinta A0 en la casilla (A1, A2) del mapa si cae en la ventana
LINEA_21350:
	defw 08b39h,21350	; 8add  la linea siguiente y el numero de esta
	defb 041h,031h,0efh,04ch,031h,03ah,041h,032h,0efh,04ch,032h,03ah,097h,020h,0ddh,0efh,00ch,00dh,0c8h,03ah,05ah,05ah,0efh,0ddh	; 8ae1
	defb 028h,011h,029h,03ah,097h,020h,0ddh,0efh,00ch,0a7h,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,041h,031h,0efh,04ch	; 8af9
	defb 033h,03ah,041h,032h,0efh,04ch,034h,03ah,097h,020h,0ddh,0efh,00ch,00dh,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah	; 8b11
	defb 097h,020h,0ddh,0efh,00ch,0a7h,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; 8b29

; > Y los trenes que haya alli
; 21360 DEF USR=&HC81C:ZZ=USR(0):A1=L3:A2=L4:DEF USR=&HC7FE:ZZ=USR(0):A1=L1:A2=L2:DEF USR=&HC7FE:ZZ=USR(0)
;     C81C usr_guarda_tren: Las 16 variables del tren, a su ficha
;     C7FE usr_trenes_en: MF = cuantos trenes tocan la casilla (A1, A2), y los repinta
LINEA_21360:
	defw 08b85h,21360	; 8b39  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,01ch,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,041h,031h,0efh,04ch,033h,03ah,041h,032h	; 8b3d
	defb 0efh,04ch,034h,03ah,097h,020h,0ddh,0efh,00ch,0feh,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,041h,031h,0efh,04ch	; 8b55
	defb 031h,03ah,041h,032h,0efh,04ch,032h,03ah,097h,020h,0ddh,0efh,00ch,0feh,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; 8b6d

; > Cuesta 100. Si hay otro accidentado en el mismo sitio, tambien
; 21370 TN=TA:DEF USR=&HC81F:ZZ=USR(0):DEF USR=&HC867:ZZ=USR(0):DEF USR=&HC822:ZZ=USR(0):IF TZ<>0 THEN 21320
;     C81F usr_carga_tren: Las 16 variables del tren, desde su ficha
;     C867 usr_gasto_grua: 100: retirar un tren accidentado
;     C822 usr_busca_choque: TZ = 1 + el tren con el que choca, o 0
LINEA_21370:
	defw 08bcdh,21370	; 8b85  la linea siguiente y el numero de esta
	defb 054h,04eh,0efh,054h,041h,03ah,097h,020h,0ddh,0efh,00ch,01fh,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,097h,020h	; 8b89
	defb 0ddh,0efh,00ch,067h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,097h,020h,0ddh,0efh,00ch,022h,0c8h,03ah,05ah,05ah	; 8ba1
	defb 0efh,0ddh,028h,011h,029h,03ah,08bh,020h,054h,05ah,0f0h,0eeh,011h,020h,0dah,020h,00eh,048h,053h,000h	; 8bb9

; 21380 RETURN
LINEA_21380:
	defw 08bd3h,21380	; 8bcd  la linea siguiente y el numero de esta
	defb 08eh,000h	; 8bd1

; ----------------------------------------------------------------------
; EL MOVIMIENTO DE UN TREN
; ----------------------------------------------------------------------
; > Un paso; MF = 1 si ha llegado a una estacion
; 21390 DEF USR=&HC7A4:ZZ=USR(0):IF MF=0 THEN RETURN
;     C7A4 usr_mueve_tren: Un paso de un tren: la salida, la via, los puntos y la estacion
LINEA_21390:
	defw 08bf2h,21390	; 8bd3  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,0a4h,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08bh,020h,04dh,046h,0efh,011h,020h,0dah	; 8bd7
	defb 020h,08eh,000h	; 8bef

; > MF = 2: descarrilado. Si es el del presidente, se acaba
; 21400 IF MF=2 THEN DEF USR=&HC81C:ZZ=USR(0):DEF USR=&HC822:ZZ=USR(0):IF TZ<>0 THEN GOSUB 21170:RETURN ELSE HX=TX:HY=TY:GOSUB 21230:IF TN=7 THEN CH=1:GOTO 22810 ELSE RETURN
;     C81C usr_guarda_tren: Las 16 variables del tren, a su ficha
;     C822 usr_busca_choque: TZ = 1 + el tren con el que choca, o 0
LINEA_21400:
	defw 08c5fh,21400	; 8bf2  la linea siguiente y el numero de esta
	defb 08bh,020h,04dh,046h,0efh,013h,020h,0dah,020h,097h,020h,0ddh,0efh,00ch,01ch,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h	; 8bf6
	defb 03ah,097h,020h,0ddh,0efh,00ch,022h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08bh,020h,054h,05ah,0f0h,0eeh,011h	; 8c0e
	defb 020h,0dah,020h,08dh,020h,00eh,0b2h,052h,03ah,08eh,020h,03ah,0a1h,020h,048h,058h,0efh,054h,058h,03ah,048h,059h,0efh,054h	; 8c26
	defb 059h,03ah,08dh,020h,00eh,0eeh,052h,03ah,08bh,020h,054h,04eh,0efh,018h,020h,0dah,020h,043h,048h,0efh,012h,03ah,089h,020h	; 8c3e
	defb 00eh,01ah,059h,020h,03ah,0a1h,020h,08eh,000h	; 8c56

; > Un tren de pasajeros en una estacion
; 21410 IF TF=1 THEN GOSUB 21450:RETURN
LINEA_21410:
	defw 08c74h,21410	; 8c5f  la linea siguiente y el numero de esta
	defb 08bh,020h,054h,046h,0efh,012h,020h,0dah,020h,08dh,020h,00eh,0cah,053h,03ah,08eh,000h	; 8c63

; > Uno de mercancias: si va cargado descarga, y si no, carga
; 21420 IF TC>0 THEN DEF USR=&HC7AD:ZZ=USR(0) ELSE DEF USR=&HC7AA:ZZ=USR(0)
;     C7AD usr_descarga_material: Deja 25 railes en la estacion
;     C7AA usr_carga_material: Coge un monton de 25 railes de la estacion
LINEA_21420:
	defw 08ca4h,21420	; 8c74  la linea siguiente y el numero de esta
	defb 08bh,020h,054h,043h,0eeh,011h,020h,0dah,020h,097h,020h,0ddh,0efh,00ch,0adh,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h	; 8c78
	defb 020h,03ah,0a1h,020h,097h,020h,0ddh,0efh,00ch,0aah,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; 8c90

; > La campanilla
; 21430 ON CS GOSUB 22860,22870
LINEA_21430:
	defw 08cb7h,21430	; 8ca4  la linea siguiente y el numero de esta
	defb 095h,020h,043h,053h,020h,08dh,020h,00eh,04ch,059h,02ch,00eh,056h,059h,000h	; 8ca8

; 21440 RETURN
LINEA_21440:
	defw 08cbdh,21440	; 8cb7  la linea siguiente y el numero de esta
	defb 08eh,000h	; 8cbb

; ----------------------------------------------------------------------
; LOS PASAJEROS
; ----------------------------------------------------------------------
; > INGRESO: pasajeros por la distancia desde la ultima estacion elevada a 1,2, entre 22. La distancia es la suma de columnas y filas
; 21450 PL=ABS(T8-TX)+ABS(T9-TY):QP=QP+TP*(PL^1.2)/22
LINEA_21450:
	defw 08cefh,21450	; 8cbd  la linea siguiente y el numero de esta
	defb 050h,04ch,0efh,0ffh,086h,028h,054h,038h,0f2h,054h,058h,029h,0f1h,0ffh,086h,028h,054h,039h,0f2h,054h,059h,029h,03ah,051h	; 8cc1
	defb 050h,0efh,051h,050h,0f1h,054h,050h,0f3h,028h,050h,04ch,0f5h,01dh,041h,012h,000h,000h,029h,0f4h,00fh,016h,000h	; 8cd9

; > Lo mismo se suma al progreso de la estacion. Suben tantos como casas haya alrededor (SH), y esta pasa a ser la ultima estacion
; 21460 SI=SI+TP*(PL^1.2)/22:TP=SH:T8=TX:T9=TY:DEF USR=&HC81C:ZZ=USR(0)
;     C81C usr_guarda_tren: Las 16 variables del tren, a su ficha
LINEA_21460:
	defw 08d2ch,21460	; 8cef  la linea siguiente y el numero de esta
	defb 053h,049h,0efh,053h,049h,0f1h,054h,050h,0f3h,028h,050h,04ch,0f5h,01dh,041h,012h,000h,000h,029h,0f4h,00fh,016h,03ah,054h	; 8cf3
	defb 050h,0efh,053h,048h,03ah,054h,038h,0efh,054h,058h,03ah,054h,039h,0efh,054h,059h,03ah,097h,020h,0ddh,0efh,00ch,01ch,0c8h	; 8d0b
	defb 03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; 8d23

; > Con 80 o mas de progreso crecen casas; no se guarda mas de 1200
; 21470 IF SI<80 THEN 21540 ELSE IF SI>1200 THEN SI=1200
LINEA_21470:
	defw 08d53h,21470	; 8d2c  la linea siguiente y el numero de esta
	defb 08bh,020h,053h,049h,0f0h,00fh,050h,020h,0dah,020h,00eh,024h,054h,020h,03ah,0a1h,020h,08bh,020h,053h,049h,0eeh,01ch,0b0h	; 8d30
	defb 004h,020h,0dah,020h,053h,049h,0efh,01ch,0b0h,004h,000h	; 8d48

; > Desde donde buscar sitio: cuatro columnas a la izquierda de una estacion vertical, o cuatro filas por encima de una horizontal
; 21480 L=-1:A1=TX:A2=TY:DEF USR=&HC807:ZZ=USR(0):IF S(7)=49 THEN L3=0:L4=4 ELSE L3=4:L4=0
;     C807 usr_copia_vecinas: Las 25 casillas de alrededor, a la matriz S del BASIC
LINEA_21480:
	defw 08d9bh,21480	; 8d53  la linea siguiente y el numero de esta
	defb 04ch,0efh,0f2h,012h,03ah,041h,031h,0efh,054h,058h,03ah,041h,032h,0efh,054h,059h,03ah,097h,020h,0ddh,0efh,00ch,007h,0c8h	; 8d57
	defb 03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08bh,020h,053h,028h,018h,029h,0efh,00fh,031h,020h,0dah,020h,04ch,033h,0efh	; 8d6f
	defb 011h,03ah,04ch,034h,0efh,015h,020h,03ah,0a1h,020h,04ch,033h,0efh,015h,03ah,04ch,034h,0efh,011h,000h	; 8d87

; > El primer solar, en espiral
; 21490 L=L+1:A1=TX-L3:A2=TY-L4:DEF USR=&HC804:ZZ=USR(0):L0=A0:L1=A1:L2=A2:IF MF>0 THEN 21540
;     C804 usr_busca_solar: En espiral, la primera casilla vacia o con un campo; MF = 1 si no hay
LINEA_21490:
	defw 08de6h,21490	; 8d9b  la linea siguiente y el numero de esta
	defb 04ch,0efh,04ch,0f1h,012h,03ah,041h,031h,0efh,054h,058h,0f2h,04ch,033h,03ah,041h,032h,0efh,054h,059h,0f2h,04ch,034h,03ah	; 8d9f
	defb 097h,020h,0ddh,0efh,00ch,004h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,04ch,030h,0efh,041h,030h,03ah,04ch,031h	; 8db7
	defb 0efh,041h,031h,03ah,04ch,032h,0efh,041h,032h,03ah,08bh,020h,04dh,046h,0eeh,011h,020h,0dah,020h,00eh,024h,054h,000h	; 8dcf

; > Si hay un tren encima, no se construye
; 21500 DEF USR=&HC7FE:ZZ=USR(0):IF MF>0 THEN A0=1:A1=L1:A2=L2:GOTO 21530
;     C7FE usr_trenes_en: MF = cuantos trenes tocan la casilla (A1, A2), y los repinta
LINEA_21500:
	defw 08e1ah,21500	; 8de6  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,0feh,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08bh,020h,04dh,046h,0eeh,011h,020h,0dah	; 8dea
	defb 020h,041h,030h,0efh,012h,03ah,041h,031h,0efh,04ch,031h,03ah,041h,032h,0efh,04ch,032h,03ah,089h,020h,00eh,01ah,054h,000h	; 8e02

; > En un campo de cultivo (168 a 175) queda hierba; si no, una casa, de los 16 dibujos por turno
; 21510 A0=L0:IF A0>167 THEN A0=1 ELSE A0=128+HT MOD 16:HT=HT+1:IF HT>15 THEN HT=0
LINEA_21510:
	defw 08e5bh,21510	; 8e1a  la linea siguiente y el numero de esta
	defb 041h,030h,0efh,04ch,030h,03ah,08bh,020h,041h,030h,0eeh,00fh,0a7h,020h,0dah,020h,041h,030h,0efh,012h,020h,03ah,0a1h,020h	; 8e1e
	defb 041h,030h,0efh,00fh,080h,0f1h,048h,054h,020h,0fbh,020h,00fh,010h,03ah,048h,054h,0efh,048h,054h,0f1h,012h,03ah,08bh,020h	; 8e36
	defb 048h,054h,0eeh,00fh,00fh,020h,0dah,020h,048h,054h,0efh,011h,000h	; 8e4e

; > La pone en el mapa y la pinta
; 21520 A1=L1:A2=L2:DEF USR=&HC80A:ZZ=USR(0):DEF USR=&HC7A7:ZZ=USR(0)
;     C80A usr_escribe_mapa: Mapa(A1, A2) = A0
;     C7A7 usr_pinta_si_se_ve: Pinta A0 en la casilla (A1, A2) del mapa si cae en la ventana
LINEA_21520:
	defw 08e8bh,21520	; 8e5b  la linea siguiente y el numero de esta
	defb 041h,031h,0efh,04ch,031h,03ah,041h,032h,0efh,04ch,032h,03ah,097h,020h,0ddh,0efh,00ch,00ah,0c8h,03ah,05ah,05ah,0efh,0ddh	; 8e5f
	defb 028h,011h,029h,03ah,097h,020h,0ddh,0efh,00ch,0a7h,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; 8e77

; > Cada casa gasta 80 de progreso
; 21530 SI=SI-80:IF SI>79 THEN 21490
LINEA_21530:
	defw 08ea6h,21530	; 8e8b  la linea siguiente y el numero de esta
	defb 053h,049h,0efh,053h,049h,0f2h,00fh,050h,03ah,08bh,020h,053h,049h,0eeh,00fh,04fh,020h,0dah,020h,00eh,0f2h,053h,000h	; 8e8f

; > Guarda el progreso en la ficha de la estacion
; 21540 A1=TX:A2=TY:SF=1:ST=10:DEF USR=&HC816:ZZ=USR(0):RETURN
;     C816 usr_escribe_estacion: Alta (SF 0), cambio (SF 1) o baja (SF 255) de una ficha de estacion
LINEA_21540:
	defw 08ed3h,21540	; 8ea6  la linea siguiente y el numero de esta
	defb 041h,031h,0efh,054h,058h,03ah,041h,032h,0efh,054h,059h,03ah,053h,046h,0efh,012h,03ah,053h,054h,0efh,00fh,00ah,03ah,097h	; 8eaa
	defb 020h,0ddh,0efh,00ch,016h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08eh,000h	; 8ec2

; ----------------------------------------------------------------------
; EL INFORME
; ----------------------------------------------------------------------
; > Pitido, y la pagina del informe a la vista
; 21550 GOSUB 51010:DEF USR=&HC886:ZZ=USR(0)
;     C886 usr_ensena_informe: Pone a la vista la pagina 2, el informe
LINEA_21550:
	defw 08eedh,21550	; 8ed3  la linea siguiente y el numero de esta
	defb 08dh,020h,00eh,042h,0c7h,03ah,097h,020h,0ddh,0efh,00ch,086h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; 8ed7

; > Cuenta puntos y estaciones. PROGRESO: 100 menos la fila mas al norte entre 22,5, de diez en diez
; 21600 DEF USR=&HC825:ZZ=USR(0):YX=100-INT((YR/225)*10)*10
;     C825 usr_cuenta_fichas: NP y NS: puntos y estaciones que hay
LINEA_21600:
	defw 08f19h,21600	; 8eed  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,025h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,059h,058h,0efh,00fh,064h,0f2h,0ffh,085h	; 8ef1
	defb 028h,028h,059h,052h,0f4h,00fh,0e1h,029h,0f3h,00fh,00ah,029h,0f3h,00fh,00ah,000h	; 8f09

; > Railes, puntos, estaciones y progreso
; 21610 DEF USR=&HC8A9:ZZ=USR(0)
;     C8A9 usr_informe_empresa: Railes, puntos, estaciones y progreso
LINEA_21610:
	defw 08f2dh,21610	; 8f19  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,0a9h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; 8f1d

; > El dinero y los trenes
; 21620 GOSUB 21660:GOSUB 21670:DEF USR=&HC7B9:ZZ=USR(0):GOSUB 21790:RETURN
;     C7B9 usr_abre_informe: Pone en el informe los trenes y sus cargas
LINEA_21620:
	defw 08f55h,21620	; 8f2d  la linea siguiente y el numero de esta
	defb 08dh,020h,00eh,09ch,054h,03ah,08dh,020h,00eh,0a6h,054h,03ah,097h,020h,0ddh,0efh,00ch,0b9h,0c7h,03ah,05ah,05ah,0efh,0ddh	; 8f31
	defb 028h,011h,029h,03ah,08dh,020h,00eh,01eh,055h,03ah,08eh,000h	; 8f49

; > Con cada tren 0, los gastos de hoy; a las 0 horas, las cuentas
; 21630 IF TN=0 THEN GOSUB 21660:IF TI=0 THEN GOSUB 21670
LINEA_21630:
	defw 08f77h,21630	; 8f55  la linea siguiente y el numero de esta
	defb 08bh,020h,054h,04eh,0efh,011h,020h,0dah,020h,08dh,020h,00eh,09ch,054h,03ah,08bh,020h,054h,049h,0efh,011h,020h,0dah,020h	; 8f59
	defb 08dh,020h,00eh,0a6h,054h,000h	; 8f71

; > Refresca el tren de turno; con una cifra, comprar
; 21640 DEF USR=&HC7BC:ZZ=USR(0):IF KB>&H2F THEN GOSUB 21680
;     C7BC usr_refresca_informe: Repinta el tren que toca
LINEA_21640:
	defw 08f9ch,21640	; 8f77  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,0bch,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08bh,020h,04bh,042h,0eeh,00ch,02fh,000h	; 8f7b
	defb 020h,0dah,020h,08dh,020h,00eh,0b0h,054h,000h	; 8f93

; 21650 RETURN
LINEA_21650:
	defw 08fa2h,21650	; 8f9c  la linea siguiente y el numero de esta
	defb 08eh,000h	; 8fa0

; > Los gastos de hoy tal como estan ahora
; 21660 Q0=QM+((256-YR)^1.2)/4+30:DEF USR=&HC846:ZZ=USR(0):RETURN
;     C846 usr_informe_dinero: Los gastos y los ingresos de hoy
LINEA_21660:
	defw 08fd4h,21660	; 8fa2  la linea siguiente y el numero de esta
	defb 051h,030h,0efh,051h,04dh,0f1h,028h,028h,01ch,000h,001h,0f2h,059h,052h,029h,0f5h,01dh,041h,012h,000h,000h,029h,0f4h,015h	; 8fa6
	defb 0f1h,00fh,01eh,03ah,097h,020h,0ddh,0efh,00ch,046h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08eh,000h	; 8fbe

; > El dinero y las cuentas de los dos ultimos dias
; 21670 DEF USR=&HC8AC:ZZ=USR(0):RETURN
;     C8AC usr_informe_cuentas: El dinero, y los gastos y los ingresos de ayer y de antes de ayer
LINEA_21670:
	defw 08feah,21670	; 8fd4  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,0ach,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08eh,000h	; 8fd8

; > COMPRAR UN TREN: las teclas 0 a 5
; 21680 IF KB>&H35 THEN RETURN
LINEA_21680:
	defw 08ffbh,21680	; 8fea  la linea siguiente y el numero de esta
	defb 08bh,020h,04bh,042h,0eeh,00ch,035h,000h,020h,0dah,020h,08eh,000h	; 8fee

; > TM = 2: solo se puede si no se tiene; si se tiene, mensaje 15
; 21690 RB=TN:DEF USR=&HC81C:ZZ=USR(0):TN=KB-&H2F:DEF USR=&HC81F:ZZ=USR(0):IF TM<>2 THEN MS=15:GOTO 21840
;     C81C usr_guarda_tren: Las 16 variables del tren, a su ficha
;     C81F usr_carga_tren: Las 16 variables del tren, desde su ficha
LINEA_21690:
	defw 09045h,21690	; 8ffb  la linea siguiente y el numero de esta
	defb 052h,042h,0efh,054h,04eh,03ah,097h,020h,0ddh,0efh,00ch,01ch,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,054h,04eh	; 8fff
	defb 0efh,04bh,042h,0f2h,00ch,02fh,000h,03ah,097h,020h,0ddh,0efh,00ch,01fh,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah	; 9017
	defb 08bh,020h,054h,04dh,0f0h,0eeh,013h,020h,0dah,020h,04dh,053h,0efh,00fh,00fh,03ah,089h,020h,00eh,050h,055h,000h	; 902f

; > Las casillas (16, 249) y (16, 250) han de estar libres; si no, mensaje 14
; 21700 A=249:A1=16:DEF USR=&HC7FE:ZZ=USR(0):IF MF>0 THEN MS=14:GOTO 21840
;     C7FE usr_trenes_en: MF = cuantos trenes tocan la casilla (A1, A2), y los repinta
LINEA_21700:
	defw 09079h,21700	; 9045  la linea siguiente y el numero de esta
	defb 041h,0efh,00fh,0f9h,03ah,041h,031h,0efh,00fh,010h,03ah,097h,020h,0ddh,0efh,00ch,0feh,0c7h,03ah,05ah,05ah,0efh,0ddh,028h	; 9049
	defb 011h,029h,03ah,08bh,020h,04dh,046h,0eeh,011h,020h,0dah,020h,04dh,053h,0efh,00fh,00eh,03ah,089h,020h,00eh,050h,055h,000h	; 9061

; 21710 A=250:A1=16:DEF USR=&HC7FE:ZZ=USR(0):IF MF>0 THEN MS=14:GOTO 21840
;     C7FE usr_trenes_en: MF = cuantos trenes tocan la casilla (A1, A2), y los repinta
LINEA_21710:
	defw 090adh,21710	; 9079  la linea siguiente y el numero de esta
	defb 041h,0efh,00fh,0fah,03ah,041h,031h,0efh,00fh,010h,03ah,097h,020h,0ddh,0efh,00ch,0feh,0c7h,03ah,05ah,05ah,0efh,0ddh,028h	; 907d
	defb 011h,029h,03ah,08bh,020h,04dh,046h,0eeh,011h,020h,0dah,020h,04dh,053h,0efh,00fh,00eh,03ah,089h,020h,00eh,050h,055h,000h	; 9095

; > Los pasajeros que suben en la estacion de salida
; 21730 IF TN<5 THEN A1=16:A2=249:ST=1:DEF USR=&HC819:ZZ=USR(0):TP=SH
;     C819 usr_lee_estacion: SI, SH y SS de la estacion que hay ahi; SF = 1 si no hay
LINEA_21730:
	defw 090e1h,21730	; 90ad  la linea siguiente y el numero de esta
	defb 08bh,020h,054h,04eh,0f0h,016h,020h,0dah,020h,041h,031h,0efh,00fh,010h,03ah,041h,032h,0efh,00fh,0f9h,03ah,053h,054h,0efh	; 90b1
	defb 012h,03ah,097h,020h,0ddh,0efh,00ch,019h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,054h,050h,0efh,053h,048h,000h	; 90c9

; > Sale hacia arriba, y saldra a la siguiente vuelta
; 21740 TD=8:TX=16:TY=249:T1=16:T2=250:T3=T1:T4=T2:T8=TX:T9=TY:TM=0:TC=0:TS=48+TT
LINEA_21740:
	defw 0912dh,21740	; 90e1  la linea siguiente y el numero de esta
	defb 054h,044h,0efh,019h,03ah,054h,058h,0efh,00fh,010h,03ah,054h,059h,0efh,00fh,0f9h,03ah,054h,031h,0efh,00fh,010h,03ah,054h	; 90e5
	defb 032h,0efh,00fh,0fah,03ah,054h,033h,0efh,054h,031h,03ah,054h,034h,0efh,054h,032h,03ah,054h,038h,0efh,054h,058h,03ah,054h	; 90fd
	defb 039h,0efh,054h,059h,03ah,054h,04dh,0efh,011h,03ah,054h,043h,0efh,011h,03ah,054h,053h,0efh,00fh,030h,0f1h,054h,054h,000h	; 9115

; > Los de mercancias cargan alli mismo si hay un monton
; 21750 DEF USR=&HC81C:ZZ=USR(0):IF TN>4 THEN DEF USR=&HC7AA:ZZ=USR(0)
;     C81C usr_guarda_tren: Las 16 variables del tren, a su ficha
;     C7AA usr_carga_material: Coge un monton de 25 railes de la estacion
LINEA_21750:
	defw 0915ah,21750	; 912d  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,01ch,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08bh,020h,054h,04eh,0eeh,015h,020h,0dah	; 9131
	defb 020h,097h,020h,0ddh,0efh,00ch,0aah,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; 9149

; > Cuesta 200
; 21760 DEF USR=&HC7FB:ZZ=USR(0):DEF USR=&HC864:ZZ=USR(0):DEF USR=&HC7BC:ZZ=USR(0)
;     C7FB usr_pinta_tren: Borra la casilla que deja el tren y pinta sus dos coches
;     C864 usr_gasto_tren: 200: comprar un tren
;     C7BC usr_refresca_informe: Repinta el tren que toca
LINEA_21760:
	defw 0918eh,21760	; 915a  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,0fbh,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,097h,020h,0ddh,0efh,00ch,064h,0c8h,03ah	; 915e
	defb 05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,097h,020h,0ddh,0efh,00ch,0bch,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; 9176

; 21780 TN=RB:DEF USR=&HC81F:ZZ=USR(0):GOSUB 21790:GOSUB 22410:RETURN
;     C81F usr_carga_tren: Las 16 variables del tren, desde su ficha
LINEA_21780:
	defw 091b6h,21780	; 918e  la linea siguiente y el numero de esta
	defb 054h,04eh,0efh,052h,042h,03ah,097h,020h,0ddh,0efh,00ch,01fh,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08dh,020h	; 9192
	defb 00eh,01eh,055h,03ah,08dh,020h,00eh,08ah,057h,03ah,08eh,000h	; 91aa

; > Los trenes que se pueden comprar: los de pasajeros
; 21790 RB=TN:DEF USR=&HC81C:ZZ=USR(0):L1=6:A0=0:FOR TN=1 TO 4:DEF USR=&HC81F:ZZ=USR(0):IF TM<>2 THEN 21810
;     C81C usr_guarda_tren: Las 16 variables del tren, a su ficha
;     C81F usr_carga_tren: Las 16 variables del tren, desde su ficha
LINEA_21790:
	defw 09203h,21790	; 91b6  la linea siguiente y el numero de esta
	defb 052h,042h,0efh,054h,04eh,03ah,097h,020h,0ddh,0efh,00ch,01ch,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,04ch,031h	; 91ba
	defb 0efh,017h,03ah,041h,030h,0efh,011h,03ah,082h,020h,054h,04eh,0efh,012h,020h,0d9h,020h,015h,03ah,097h,020h,0ddh,0efh,00ch	; 91d2
	defb 01fh,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08bh,020h,054h,04dh,0f0h,0eeh,013h,020h,0dah,020h,00eh,032h,055h	; 91ea
	defb 000h	; 9202

; 21800 A0=224+TN:A1=38:A2=L1*2+18:DEF USR=&HC828:ZZ=USR(0):A0=220:A1=40:DEF USR=&HC828:ZZ=USR(0):L1=L1+1
;     C828 usr_pinta_fina: Copia el dibujo A0 al punto (A1 x 4, A2 x 4) de la pagina C8A4
LINEA_21800:
	defw 09255h,21800	; 9203  la linea siguiente y el numero de esta
	defb 041h,030h,0efh,00fh,0e0h,0f1h,054h,04eh,03ah,041h,031h,0efh,00fh,026h,03ah,041h,032h,0efh,04ch,031h,0f3h,013h,0f1h,00fh	; 9207
	defb 012h,03ah,097h,020h,0ddh,0efh,00ch,028h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,041h,030h,0efh,00fh,0dch,03ah	; 921f
	defb 041h,031h,0efh,00fh,028h,03ah,097h,020h,0ddh,0efh,00ch,028h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,04ch,031h	; 9237
	defb 0efh,04ch,031h,0f1h,012h,000h	; 924f

; 21810 NEXT:L2=6:FOR TN=5 TO 6:DEF USR=&HC81F:ZZ=USR(0):IF TM<>2 THEN 21830
;     C81F usr_carga_tren: Las 16 variables del tren, desde su ficha
LINEA_21810:
	defw 09289h,21810	; 9255  la linea siguiente y el numero de esta
	defb 083h,03ah,04ch,032h,0efh,017h,03ah,082h,020h,054h,04eh,0efh,016h,020h,0d9h,020h,017h,03ah,097h,020h,0ddh,0efh,00ch,01fh	; 9259
	defb 0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08bh,020h,054h,04dh,0f0h,0eeh,013h,020h,0dah,020h,00eh,046h,055h,000h	; 9271

; > Los de mercancias
; 21820 A0=224+TN:A1=48:A2=L2*2+18:DEF USR=&HC828:ZZ=USR(0):A0=221:A1=50:DEF USR=&HC828:ZZ=USR(0):L2=L2+1
;     C828 usr_pinta_fina: Copia el dibujo A0 al punto (A1 x 4, A2 x 4) de la pagina C8A4
LINEA_21820:
	defw 092dbh,21820	; 9289  la linea siguiente y el numero de esta
	defb 041h,030h,0efh,00fh,0e0h,0f1h,054h,04eh,03ah,041h,031h,0efh,00fh,030h,03ah,041h,032h,0efh,04ch,032h,0f3h,013h,0f1h,00fh	; 928d
	defb 012h,03ah,097h,020h,0ddh,0efh,00ch,028h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,041h,030h,0efh,00fh,0ddh,03ah	; 92a5
	defb 041h,031h,0efh,00fh,032h,03ah,097h,020h,0ddh,0efh,00ch,028h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,04ch,032h	; 92bd
	defb 0efh,04ch,032h,0f1h,012h,000h	; 92d5

; > Y el rotulo: (0-5)キー, o que no se puede
; 21830 NEXT:IF A0<>0 THEN DEF USR=&HC8AF:ZZ=USR(0)  ELSE DEF USR=&HC8B2:ZZ=USR(0)
;     C8AF usr_se_puede_comprar: El rotulo de las teclas 0 a 5
;     C8B2 usr_no_se_puede_comprar: El rotulo de que no se puede comprar
LINEA_21830:
	defw 0930fh,21830	; 92db  la linea siguiente y el numero de esta
	defb 083h,03ah,08bh,020h,041h,030h,0f0h,0eeh,011h,020h,0dah,020h,097h,020h,0ddh,0efh,00ch,0afh,0c8h,03ah,05ah,05ah,0efh,0ddh	; 92df
	defb 028h,011h,029h,020h,020h,03ah,0a1h,020h,097h,020h,0ddh,0efh,00ch,0b2h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; 92f7

; 21840 TN=RB:DEF USR=&HC81F:ZZ=USR(0):RETURN
;     C81F usr_carga_tren: Las 16 variables del tren, desde su ficha
LINEA_21840:
	defw 0932bh,21840	; 930f  la linea siguiente y el numero de esta
	defb 054h,04eh,0efh,052h,042h,03ah,097h,020h,0ddh,0efh,00ch,01fh,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08eh,000h	; 9313

; ----------------------------------------------------------------------
; LOS AJUSTES
; ----------------------------------------------------------------------
; > De noche o con el informe, el tren A se mueve una vez de cada cuatro
; 21850 DEF USR=&HC7D4:ZZ=USR(0):IF MF=0 THEN RETURN
;     C7D4 usr_turno_de_noche: Con el informe abierto o de noche: mueve el tren A una vez de cada cuatro
LINEA_21850:
	defw 0934ah,21850	; 932b  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,0d4h,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08bh,020h,04dh,046h,0efh,011h,020h,0dah	; 932f
	defb 020h,08eh,000h	; 9347

; > Si se ha movido algun tren, el ruido
; 21860 IF OT<>0 THEN B0=8:B1=7:B2=7:DEF USR=&HC795:ZZ=USR(0):OT=0
;     C795 usr_pitido: B0 ondas en el altavoz del teclado: B1 y B2, lo que duran la mitad de arriba y la de abajo
LINEA_21860:
	defw 0937ch,21860	; 934a  la linea siguiente y el numero de esta
	defb 08bh,020h,04fh,054h,0f0h,0eeh,011h,020h,0dah,020h,042h,030h,0efh,019h,03ah,042h,031h,0efh,018h,03ah,042h,032h,0efh,018h	; 934e
	defb 03ah,097h,020h,0ddh,0efh,00ch,095h,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,04fh,054h,0efh,011h,000h	; 9366

; 21870 ON CS GOSUB 22860,22870
LINEA_21870:
	defw 0938fh,21870	; 937c  la linea siguiente y el numero de esta
	defb 095h,020h,043h,053h,020h,08dh,020h,00eh,04ch,059h,02ch,00eh,056h,059h,000h	; 9380

; > Tambien puede chocar
; 21880 GOSUB 21160:TN=R1:DEF USR=&HC81F:ZZ=USR(0):RETURN
;     C81F usr_carga_tren: Las 16 variables del tren, desde su ficha
LINEA_21880:
	defw 093b1h,21880	; 938f  la linea siguiente y el numero de esta
	defb 08dh,020h,00eh,0a8h,052h,03ah,054h,04eh,0efh,052h,031h,03ah,097h,020h,0ddh,0efh,00ch,01fh,0c8h,03ah,05ah,05ah,0efh,0ddh	; 9393
	defb 028h,011h,029h,03ah,08eh,000h	; 93ab

; ----------------------------------------------------------------------
; EL TREN A
; ----------------------------------------------------------------------
; > Con el tren A; si esta accidentado, nada
; 21890 DEF USR=&HC849:ZZ=USR(0):IF TD=0 THEN 21960
;     C849 usr_coge_el_A: Guarda el tren de turno y carga el tren A
LINEA_21890:
	defw 093d2h,21890	; 93b1  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,049h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08bh,020h,054h,044h,0efh,011h,020h,0dah	; 93b5
	defb 020h,00eh,0c8h,055h,000h	; 93cd

; > De noche solo sigue por la via
; 21900 IF DN=1 THEN DEF USR=&HC7BF:ZZ=USR(0):GOSUB 21970:GOTO 21930
;     C7BF usr_marcha_de_noche: De noche el tren A sigue por la via en la direccion RJ
LINEA_21900:
	defw 093fbh,21900	; 93d2  la linea siguiente y el numero de esta
	defb 08bh,020h,044h,04eh,0efh,012h,020h,0dah,020h,097h,020h,0ddh,0efh,00ch,0bfh,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h	; 93d6
	defb 03ah,08dh,020h,00eh,0d2h,055h,03ah,089h,020h,00eh,0aah,055h,000h	; 93ee

; 21910 IF KB=0 THEN TN=R1:DEF USR=&HC81F:ZZ=USR(0):RETURN
;     C81F usr_carga_tren: Las 16 variables del tren, desde su ficha
LINEA_21910:
	defw 09420h,21910	; 93fb  la linea siguiente y el numero de esta
	defb 08bh,020h,04bh,042h,0efh,011h,020h,0dah,020h,054h,04eh,0efh,052h,031h,03ah,097h,020h,0ddh,0efh,00ch,01fh,0c8h,03ah,05ah	; 93ff
	defb 05ah,0efh,0ddh,028h,011h,029h,03ah,08eh,000h	; 9417

; > Las teclas 1 a 9, moverlo; las demas, INS, DEL y construir
; 21920 IF KB>=&H31 AND KB=<&H39 THEN GOSUB 22010 ELSE GOSUB 21970
LINEA_21920:
	defw 09449h,21920	; 9420  la linea siguiente y el numero de esta
	defb 08bh,020h,04bh,042h,0eeh,0efh,00ch,031h,000h,020h,0f6h,020h,04bh,042h,0efh,0f0h,00ch,039h,000h,020h,0dah,020h,08dh,020h	; 9424
	defb 00eh,0fah,055h,020h,03ah,0a1h,020h,08dh,020h,00eh,0d2h,055h,000h	; 943c

; 21930 DEF USR=&HC81C:ZZ=USR(0):IF OT<>0 THEN B0=8:B1=7:B2=7:DEF USR=&HC795:ZZ=USR(0):OT=0
;     C81C usr_guarda_tren: Las 16 variables del tren, a su ficha
;     C795 usr_pitido: B0 ondas en el altavoz del teclado: B1 y B2, lo que duran la mitad de arriba y la de abajo
LINEA_21930:
	defw 0948bh,21930	; 9449  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,01ch,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08bh,020h,04fh,054h,0f0h,0eeh,011h,020h	; 944d
	defb 0dah,020h,042h,030h,0efh,019h,03ah,042h,031h,0efh,018h,03ah,042h,032h,0efh,018h,03ah,097h,020h,0ddh,0efh,00ch,095h,0c7h	; 9465
	defb 03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,04fh,054h,0efh,011h,000h	; 947d

; 21940 ON CS GOSUB 22860,22870
LINEA_21940:
	defw 0949eh,21940	; 948b  la linea siguiente y el numero de esta
	defb 095h,020h,043h,053h,020h,08dh,020h,00eh,04ch,059h,02ch,00eh,056h,059h,000h	; 948f

; 21950 GOSUB 21160
LINEA_21950:
	defw 094a8h,21950	; 949e  la linea siguiente y el numero de esta
	defb 08dh,020h,00eh,0a8h,052h,000h	; 94a2

; 21960 TN=R1:DEF USR=&HC81F:ZZ=USR(0):RETURN
;     C81F usr_carga_tren: Las 16 variables del tren, desde su ficha
LINEA_21960:
	defw 094c4h,21960	; 94a8  la linea siguiente y el numero de esta
	defb 054h,04eh,0efh,052h,031h,03ah,097h,020h,0ddh,0efh,00ch,01fh,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08eh,000h	; 94ac

; 21970 DEF USR=&HC84C:ZZ=USR(0):IF MF=0 THEN RETURN
;     C84C usr_tecla_ins_del: INS y DEL eligen; el espacio cambia de uno a otro. MF = 1 si la tecla es de construir
LINEA_21970:
	defw 094e3h,21970	; 94c4  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,04ch,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08bh,020h,04dh,046h,0efh,011h,020h,0dah	; 94c8
	defb 020h,08eh,000h	; 94e0

; > La coma y la R: una estacion
; 21980 IF KB=&H2B THEN GOSUB 22420:RETURN
LINEA_21980:
	defw 094fah,21980	; 94e3  la linea siguiente y el numero de esta
	defb 08bh,020h,04bh,042h,0efh,00ch,02bh,000h,020h,0dah,020h,08dh,020h,00eh,094h,057h,03ah,08eh,000h	; 94e7

; > La M y la V: quitarla
; 21990 IF KB=&H2D THEN GOSUB 22640
LINEA_21990:
	defw 0950fh,21990	; 94fa  la linea siguiente y el numero de esta
	defb 08bh,020h,04bh,042h,0efh,00ch,02dh,000h,020h,0dah,020h,08dh,020h,00eh,070h,058h,000h	; 94fe

; 22000 RETURN
LINEA_22000:
	defw 09515h,22000	; 950f  la linea siguiente y el numero de esta
	defb 08eh,000h	; 9513

; > El 5 no hace nada
; 22010 IF KB=&H35 THEN RETURN
LINEA_22010:
	defw 09526h,22010	; 9515  la linea siguiente y el numero de esta
	defb 08bh,020h,04bh,042h,0efh,00ch,035h,000h,020h,0dah,020h,08eh,000h	; 9519

; > INS tiende via; DEL la quita
; 22020 IF RM=0 THEN 22140 ELSE 22030
LINEA_22020:
	defw 0953eh,22020	; 9526  la linea siguiente y el numero de esta
	defb 08bh,020h,052h,04dh,0efh,011h,020h,0dah,020h,00eh,07ch,056h,020h,03ah,0a1h,020h,00eh,00eh,056h,000h	; 952a

; ----------------------------------------------------------------------
; DEL: QUITAR VIA
; ----------------------------------------------------------------------
; > Donde va tiene que haber via; si no, mensaje 5
; 22030 DEF USR=&HC84F:ZZ=USR(0):IF MF<8 OR MF>47 THEN MS=5:RETURN
;     C84F usr_direccion_pedida: RD = la cifra de la tecla; MF = lo que hay alli
LINEA_22030:
	defw 0956ah,22030	; 953e  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,04fh,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08bh,020h,04dh,046h,0f0h,019h,020h,0f7h	; 9542
	defb 020h,04dh,046h,0eeh,00fh,02fh,020h,0dah,020h,04dh,053h,0efh,016h,03ah,08eh,000h	; 955a

; > Donde esta: sin via, solo pasa si puede entrar en la de delante; si no, mensaje 7
; 22040 A1=TX:A2=TY:DEF USR=&HC80D:ZZ=USR(0):R0=A0:IF A0>7 THEN 22060
;     C80D usr_lee_mapa: A0 = mapa(A1, A2)
LINEA_22040:
	defw 0959dh,22040	; 956a  la linea siguiente y el numero de esta
	defb 041h,031h,0efh,054h,058h,03ah,041h,032h,0efh,054h,059h,03ah,097h,020h,0ddh,0efh,00ch,00dh,0c8h,03ah,05ah,05ah,0efh,0ddh	; 956e
	defb 028h,011h,029h,03ah,052h,030h,0efh,041h,030h,03ah,08bh,020h,041h,030h,0eeh,018h,020h,0dah,020h,00eh,02ch,056h,000h	; 9586

; 22050 A0=MF:A8=RD:DEF USR=&HC7E6:ZZ=USR(0):IF A8>0 THEN 22130 ELSE MS=7:RETURN
;     C7E6 usr_sigue_la_via: Por la via A0 viniendo en la direccion A8: A8 = la salida; en un punto, A9 = la otra
LINEA_22050:
	defw 095d4h,22050	; 959d  la linea siguiente y el numero de esta
	defb 041h,030h,0efh,04dh,046h,03ah,041h,038h,0efh,052h,044h,03ah,097h,020h,0ddh,0efh,00ch,0e6h,0c7h,03ah,05ah,05ah,0efh,0ddh	; 95a1
	defb 028h,011h,029h,03ah,08bh,020h,041h,038h,0eeh,011h,020h,0dah,020h,00eh,072h,056h,020h,03ah,0a1h,020h,04dh,053h,0efh,018h	; 95b9
	defb 03ah,08eh,000h	; 95d1

; > Hacia delante ha de haber salida
; 22060 A8=RD:DEF USR=&HC7E9:ZZ=USR(0):IF A0<8 THEN MS=5:RETURN
;     C7E9 usr_via_con_ramal: A0 = la via que resulta de salir de la via A0 en la direccion A8; 0 si no puede ser
LINEA_22060:
	defw 095feh,22060	; 95d4  la linea siguiente y el numero de esta
	defb 041h,038h,0efh,052h,044h,03ah,097h,020h,0ddh,0efh,00ch,0e9h,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08bh,020h	; 95d8
	defb 041h,030h,0f0h,019h,020h,0dah,020h,04dh,053h,0efh,016h,03ah,08eh,000h	; 95f0

; > Y no puede ser por un ramal nuevo. En las filas 249 y siguientes no se toca nada
; 22070 IF A0<>R0 THEN IF TY>248 THEN MS=6:RETURN ELSE MS=5:RETURN
LINEA_22070:
	defw 09628h,22070	; 95fe  la linea siguiente y el numero de esta
	defb 08bh,020h,041h,030h,0f0h,0eeh,052h,030h,020h,0dah,020h,08bh,020h,054h,059h,0eeh,00fh,0f8h,020h,0dah,020h,04dh,053h,0efh	; 9602
	defb 017h,03ah,08eh,020h,03ah,0a1h,020h,04dh,053h,0efh,016h,03ah,08eh,000h	; 961a

; > Alli solo anda
; 22080 IF TY>248 THEN M1=RD:DEF USR=&HC7CB:ZZ=USR(0):RETURN
;     C7CB usr_avanza_el_A: El tren A da un paso en la direccion M1; si llega a una estacion, carga o descarga
LINEA_22080:
	defw 0964eh,22080	; 9628  la linea siguiente y el numero de esta
	defb 08bh,020h,054h,059h,0eeh,00fh,0f8h,020h,0dah,020h,04dh,031h,0efh,052h,044h,03ah,097h,020h,0ddh,0efh,00ch,0cbh,0c7h,03ah	; 962c
	defb 05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08eh,000h	; 9644

; > En una estacion no se quita la via: mensaje 4
; 22090 ST=1:DEF USR=&HC819:ZZ=USR(0):IF SF=0 THEN MS=4:RETURN
;     C819 usr_lee_estacion: SI, SH y SS de la estacion que hay ahi; SF = 1 si no hay
LINEA_22090:
	defw 09677h,22090	; 964e  la linea siguiente y el numero de esta
	defb 053h,054h,0efh,012h,03ah,097h,020h,0ddh,0efh,00ch,019h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08bh,020h,053h	; 9652
	defb 046h,0efh,011h,020h,0dah,020h,04dh,053h,0efh,015h,03ah,08eh,000h	; 966a

; > Con 49 railes no caben mas: mensaje 2
; 22100 IF TC>48 THEN MS=2:RETURN
LINEA_22100:
	defw 0968ch,22100	; 9677  la linea siguiente y el numero de esta
	defb 08bh,020h,054h,043h,0eeh,00fh,030h,020h,0dah,020h,04dh,053h,0efh,013h,03ah,08eh,000h	; 967b

; > Tiene que poder entrar en la via de delante
; 22110 A0=MF:A8=RD:DEF USR=&HC7E6:ZZ=USR(0):IF A8=0 THEN MS=5:RETURN
;     C7E6 usr_sigue_la_via: Por la via A0 viniendo en la direccion A8: A8 = la salida; en un punto, A9 = la otra
LINEA_22110:
	defw 096bch,22110	; 968c  la linea siguiente y el numero de esta
	defb 041h,030h,0efh,04dh,046h,03ah,041h,038h,0efh,052h,044h,03ah,097h,020h,0ddh,0efh,00ch,0e6h,0c7h,03ah,05ah,05ah,0efh,0ddh	; 9690
	defb 028h,011h,029h,03ah,08bh,020h,041h,038h,0efh,011h,020h,0dah,020h,04dh,053h,0efh,016h,03ah,08eh,000h	; 96a8

; > Quita la via donde esta: 1 rail mas a bordo, y cuesta 2
; 22120 DEF USR=&HC852:ZZ=USR(0)
;     C852 usr_levanta_via: Quita la via donde esta el tren y la carga
LINEA_22120:
	defw 096d0h,22120	; 96bc  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,052h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; 96c0

; > Y avanza
; 22130 M1=RD:DEF USR=&HC7CB:ZZ=USR(0):RETURN
;     C7CB usr_avanza_el_A: El tren A da un paso en la direccion M1; si llega a una estacion, carga o descarga
LINEA_22130:
	defw 096ech,22130	; 96d0  la linea siguiente y el numero de esta
	defb 04dh,031h,0efh,052h,044h,03ah,097h,020h,0ddh,0efh,00ch,0cbh,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08eh,000h	; 96d4

; ----------------------------------------------------------------------
; INS: TENDER VIA
; ----------------------------------------------------------------------
; > Donde va: vacio, hierba o via; si no, mensaje 5
; 22140 DEF USR=&HC84F:ZZ=USR(0):IF MF>47 THEN MS=5:RETURN
;     C84F usr_direccion_pedida: RD = la cifra de la tecla; MF = lo que hay alli
LINEA_22140:
	defw 09711h,22140	; 96ec  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,04fh,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08bh,020h,04dh,046h,0eeh,00fh,02fh,020h	; 96f0
	defb 0dah,020h,04dh,053h,0efh,016h,03ah,08eh,000h	; 9708

; > Lo que hay donde esta
; 22150 A1=TX:A2=TY:DEF USR=&HC80D:ZZ=USR(0):R0=A0:IF A0>7 THEN 22180
;     C80D usr_lee_mapa: A0 = mapa(A1, A2)
LINEA_22150:
	defw 09744h,22150	; 9711  la linea siguiente y el numero de esta
	defb 041h,031h,0efh,054h,058h,03ah,041h,032h,0efh,054h,059h,03ah,097h,020h,0ddh,0efh,00ch,00dh,0c8h,03ah,05ah,05ah,0efh,0ddh	; 9715
	defb 028h,011h,029h,03ah,052h,030h,0efh,041h,030h,03ah,08bh,020h,041h,030h,0eeh,018h,020h,0dah,020h,00eh,0a4h,056h,000h	; 972d

; > No hay via: la que une por donde vino con adonde va. Si el giro es de mas de 45 grados, mensaje 7
; 22160 A8=TD:A9=RD:DEF USR=&HC7EC:ZZ=USR(0):IF A0>47 THEN MS=7:RETURN
;     C7EC usr_via_entre: A0 = la via que entra en la direccion A9 y sale en la A8; 99 si no puede ser
LINEA_22160:
	defw 09775h,22160	; 9744  la linea siguiente y el numero de esta
	defb 041h,038h,0efh,054h,044h,03ah,041h,039h,0efh,052h,044h,03ah,097h,020h,0ddh,0efh,00ch,0ech,0c7h,03ah,05ah,05ah,0efh,0ddh	; 9748
	defb 028h,011h,029h,03ah,08bh,020h,041h,030h,0eeh,00fh,02fh,020h,0dah,020h,04dh,053h,0efh,018h,03ah,08eh,000h	; 9760

; 22170 GOTO 22210
LINEA_22170:
	defw 0977fh,22170	; 9775  la linea siguiente y el numero de esta
	defb 089h,020h,00eh,0c2h,056h,000h	; 9779

; > Hay via: la que resulta de anadir esa salida; si no puede ser, mensaje 7
; 22180 A8=RD:DEF USR=&HC7E9:ZZ=USR(0):IF A0<8 THEN MS=7:RETURN
;     C7E9 usr_via_con_ramal: A0 = la via que resulta de salir de la via A0 en la direccion A8; 0 si no puede ser
LINEA_22180:
	defw 097a9h,22180	; 977f  la linea siguiente y el numero de esta
	defb 041h,038h,0efh,052h,044h,03ah,097h,020h,0ddh,0efh,00ch,0e9h,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08bh,020h	; 9783
	defb 041h,030h,0f0h,019h,020h,0dah,020h,04dh,053h,0efh,018h,03ah,08eh,000h	; 979b

; 22190 ST=1:DEF USR=&HC819:ZZ=USR(0)
;     C819 usr_lee_estacion: SI, SH y SS de la estacion que hay ahi; SF = 1 si no hay
LINEA_22190:
	defw 097c2h,22190	; 97a9  la linea siguiente y el numero de esta
	defb 053h,054h,0efh,012h,03ah,097h,020h,0ddh,0efh,00ch,019h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; 97ad

; > En una estacion no se puede hacer un ramal: mensaje 4
; 22200 IF SF=0 THEN IF A0<8 OR A0>9 THEN MS=4:RETURN
LINEA_22200:
	defw 097e6h,22200	; 97c2  la linea siguiente y el numero de esta
	defb 08bh,020h,053h,046h,0efh,011h,020h,0dah,020h,08bh,020h,041h,030h,0f0h,019h,020h,0f7h,020h,041h,030h,0eeh,01ah,020h,0dah	; 97c6
	defb 020h,04dh,053h,0efh,015h,03ah,08eh,000h	; 97de

; > No cambia nada: solo anda
; 22210 IF A0=R0 THEN GOTO 22280
LINEA_22210:
	defw 097fah,22210	; 97e6  la linea siguiente y el numero de esta
	defb 08bh,020h,041h,030h,0efh,052h,030h,020h,0dah,020h,089h,020h,00eh,008h,057h,000h	; 97ea

; > En las filas 249 y siguientes no se toca nada: mensaje 6
; 22220 IF TY>248 THEN A0=MF:A8=RD:DEF USR=&HC7E6:ZZ=USR(0):IF A8=0 THEN MS=6:RETURN ELSE A0=R0:GOTO 22280
;     C7E6 usr_sigue_la_via: Por la via A0 viniendo en la direccion A8: A8 = la salida; en un punto, A9 = la otra
LINEA_22220:
	defw 09843h,22220	; 97fa  la linea siguiente y el numero de esta
	defb 08bh,020h,054h,059h,0eeh,00fh,0f8h,020h,0dah,020h,041h,030h,0efh,04dh,046h,03ah,041h,038h,0efh,052h,044h,03ah,097h,020h	; 97fe
	defb 0ddh,0efh,00ch,0e6h,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08bh,020h,041h,038h,0efh,011h,020h,0dah,020h,04dh	; 9816
	defb 053h,0efh,017h,03ah,08eh,020h,03ah,0a1h,020h,041h,030h,0efh,052h,030h,03ah,089h,020h,00eh,008h,057h,000h	; 982e

; > Sin railes a bordo no se tiende
; 22230 IF TC<1 THEN 22260
LINEA_22230:
	defw 09854h,22230	; 9843  la linea siguiente y el numero de esta
	defb 08bh,020h,054h,043h,0f0h,012h,020h,0dah,020h,00eh,0f4h,056h,000h	; 9847

; > Cambiar una via por otra: primero se recoge la que habia
; 22240 IF R0>7 THEN TC=TC+1:RN=RN-1
LINEA_22240:
	defw 09871h,22240	; 9854  la linea siguiente y el numero de esta
	defb 08bh,020h,052h,030h,0eeh,018h,020h,0dah,020h,054h,043h,0efh,054h,043h,0f1h,012h,03ah,052h,04eh,0efh,052h,04eh,0f2h,012h	; 9858
	defb 000h	; 9870

; 22250 GOTO 22270
LINEA_22250:
	defw 0987bh,22250	; 9871  la linea siguiente y el numero de esta
	defb 089h,020h,00eh,0feh,056h,000h	; 9875

; > Sin railes: solo anda si puede entrar en la via de delante; si no, mensaje 1
; 22260 A0=MF:A8=RD:DEF USR=&HC7E6:ZZ=USR(0):IF A8>0 THEN 22280 ELSE MS=1:RETURN
;     C7E6 usr_sigue_la_via: Por la via A0 viniendo en la direccion A8: A8 = la salida; en un punto, A9 = la otra
LINEA_22260:
	defw 098b2h,22260	; 987b  la linea siguiente y el numero de esta
	defb 041h,030h,0efh,04dh,046h,03ah,041h,038h,0efh,052h,044h,03ah,097h,020h,0ddh,0efh,00ch,0e6h,0c7h,03ah,05ah,05ah,0efh,0ddh	; 987f
	defb 028h,011h,029h,03ah,08bh,020h,041h,038h,0eeh,011h,020h,0dah,020h,00eh,008h,057h,020h,03ah,0a1h,020h,04dh,053h,0efh,012h	; 9897
	defb 03ah,08eh,000h	; 98af

; > Si la nueva es un punto lo da de alta; si no caben mas, mensaje 8. La tiende: 1 rail menos, y cuesta 1
; 22270 DEF USR=&HC855:ZZ=USR(0):IF PT<>0 THEN DEF USR=&HC858:ZZ=USR(0) ELSE MS=8:RETURN
;     C855 usr_alta_o_baja_punto: Segun el dibujo que va a quedar, da de alta o de baja el punto
;     C858 usr_tiende_via: Pone la via A0 donde esta el tren y la descuenta de la carga
LINEA_22270:
	defw 098eah,22270	; 98b2  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,055h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08bh,020h,050h,054h,0f0h,0eeh,011h,020h	; 98b6
	defb 0dah,020h,097h,020h,0ddh,0efh,00ch,058h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,020h,03ah,0a1h,020h,04dh,053h,0efh	; 98ce
	defb 019h,03ah,08eh,000h	; 98e6

; > Avanza y lo guarda
; 22280 M1=RD:DEF USR=&HC7CB:ZZ=USR(0):DEF USR=&HC81C:ZZ=USR(0)
;     C7CB usr_avanza_el_A: El tren A da un paso en la direccion M1; si llega a una estacion, carga o descarga
;     C81C usr_guarda_tren: Las 16 variables del tren, a su ficha
LINEA_22280:
	defw 09914h,22280	; 98ea  la linea siguiente y el numero de esta
	defb 04dh,031h,0efh,052h,044h,03ah,097h,020h,0ddh,0efh,00ch,0cbh,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,097h,020h	; 98ee
	defb 0ddh,0efh,00ch,01ch,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; 9906

; > En la fila 248 arrancan los trenes parados
; 22290 IF TY=248 THEN GOSUB 22370
LINEA_22290:
	defw 09928h,22290	; 9914  la linea siguiente y el numero de esta
	defb 08bh,020h,054h,059h,0efh,00fh,0f8h,020h,0dah,020h,08dh,020h,00eh,062h,057h,000h	; 9918

; > En la fila 11, el del presidente
; 22300 IF TY=11 THEN GOSUB 22320
LINEA_22300:
	defw 0993ch,22300	; 9928  la linea siguiente y el numero de esta
	defb 08bh,020h,054h,059h,0efh,00fh,00bh,020h,0dah,020h,08dh,020h,00eh,030h,057h,000h	; 992c

; > Une la via con la que hubiera en la casilla de llegada
; 22310 A1=TX:A2=TY:DEF USR=&HC85B:ZZ=USR(0):RETURN
;     C85B usr_empalma: Une la via a la que ya habia en la casilla de llegada
LINEA_22310:
	defw 0995eh,22310	; 993c  la linea siguiente y el numero de esta
	defb 041h,031h,0efh,054h,058h,03ah,041h,032h,0efh,054h,059h,03ah,097h,020h,0ddh,0efh,00ch,05bh,0c8h,03ah,05ah,05ah,0efh,0ddh	; 9940
	defb 028h,011h,029h,03ah,08eh,000h	; 9958

; ----------------------------------------------------------------------
; SALE EL TREN DEL PRESIDENTE
; ----------------------------------------------------------------------
; > Solo en la columna 18
; 22320 IF TX<>18 THEN RETURN
LINEA_22320:
	defw 0996fh,22320	; 995e  la linea siguiente y el numero de esta
	defb 08bh,020h,054h,058h,0f0h,0eeh,00fh,012h,020h,0dah,020h,08eh,000h	; 9962

; > Si estaba parado, TD = 6: hacia la derecha
; 22330 TA=TN:TN=7:DEF USR=&HC81F:ZZ=USR(0):IF TD=5 THEN TD=6:TS=48+TT:DEF USR=&HC81C:ZZ=USR(0) ELSE 22400
;     C81F usr_carga_tren: Las 16 variables del tren, desde su ficha
;     C81C usr_guarda_tren: Las 16 variables del tren, a su ficha
LINEA_22330:
	defw 099bch,22330	; 996f  la linea siguiente y el numero de esta
	defb 054h,041h,0efh,054h,04eh,03ah,054h,04eh,0efh,018h,03ah,097h,020h,0ddh,0efh,00ch,01fh,0c8h,03ah,05ah,05ah,0efh,0ddh,028h	; 9973
	defb 011h,029h,03ah,08bh,020h,054h,044h,0efh,016h,020h,0dah,020h,054h,044h,0efh,017h,03ah,054h,053h,0efh,00fh,030h,0f1h,054h	; 998b
	defb 054h,03ah,097h,020h,0ddh,0efh,00ch,01ch,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,020h,03ah,0a1h,020h,00eh,080h,057h	; 99a3
	defb 000h	; 99bb

; > Le completa la via de salida: las casillas (11, 252) y (12, 252)
; 22340 A0=8:A1=11:A2=252:DEF USR=&HC80A:ZZ=USR(0):DEF USR=&HC7A7:ZZ=USR(0):A1=12:A2=252:DEF USR=&HC80A:ZZ=USR(0):DEF USR=&HC7A7:ZZ=USR(0)
;     C80A usr_escribe_mapa: Mapa(A1, A2) = A0
;     C7A7 usr_pinta_si_se_ve: Pinta A0 en la casilla (A1, A2) del mapa si cae en la ventana
LINEA_22340:
	defw 09a1dh,22340	; 99bc  la linea siguiente y el numero de esta
	defb 041h,030h,0efh,019h,03ah,041h,031h,0efh,00fh,00bh,03ah,041h,032h,0efh,00fh,0fch,03ah,097h,020h,0ddh,0efh,00ch,00ah,0c8h	; 99c0
	defb 03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,097h,020h,0ddh,0efh,00ch,0a7h,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h	; 99d8
	defb 03ah,041h,031h,0efh,00fh,00ch,03ah,041h,032h,0efh,00fh,0fch,03ah,097h,020h,0ddh,0efh,00ch,00ah,0c8h,03ah,05ah,05ah,0efh	; 99f0
	defb 0ddh,028h,011h,029h,03ah,097h,020h,0ddh,0efh,00ch,0a7h,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; 9a08

; > Su dibujo en el informe
; 22350 A0=231:A1=52:A2=38:DEF USR=&HC828:ZZ=USR(0):A0=223:A1=54:DEF USR=&HC828:ZZ=USR(0)
;     C828 usr_pinta_fina: Copia el dibujo A0 al punto (A1 x 4, A2 x 4) de la pagina C8A4
LINEA_22350:
	defw 09a5fh,22350	; 9a1d  la linea siguiente y el numero de esta
	defb 041h,030h,0efh,00fh,0e7h,03ah,041h,031h,0efh,00fh,034h,03ah,041h,032h,0efh,00fh,026h,03ah,097h,020h,0ddh,0efh,00ch,028h	; 9a21
	defb 0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,041h,030h,0efh,00fh,0dfh,03ah,041h,031h,0efh,00fh,036h,03ah,097h,020h	; 9a39
	defb 0ddh,0efh,00ch,028h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; 9a51

; > El rotulo de que esta en marcha y las tres notas
; 22360 DEF USR=&HC8B9:ZZ=USR(0):GOSUB 22410:GOTO 22400
;     C8B9 usr_rotulo_sale: La palabra de que el tren del presidente anda
LINEA_22360:
	defw 09a7fh,22360	; 9a5f  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,0b9h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08dh,020h,00eh,08ah,057h,03ah,089h,020h	; 9a63
	defb 00eh,080h,057h,000h	; 9a7b

; ----------------------------------------------------------------------
; ARRANCAN LOS TRENES PARADOS
; ----------------------------------------------------------------------
; > Columnas 17 a 20, los de pasajeros 1 a 4; 22 y 23, los de mercancias 5 y 6
; 22370 IF TX<17 OR TX=21 OR TX>23 THEN RETURN
LINEA_22370:
	defw 09a9fh,22370	; 9a7f  la linea siguiente y el numero de esta
	defb 08bh,020h,054h,058h,0f0h,00fh,011h,020h,0f7h,020h,054h,058h,0efh,00fh,015h,020h,0f7h,020h,054h,058h,0eeh,00fh,017h,020h	; 9a83
	defb 0dah,020h,08eh,000h	; 9a9b

; 22380 TA=TN:IF TX<21 THEN TN=TX-16 ELSE TN=TX-17
LINEA_22380:
	defw 09ac8h,22380	; 9a9f  la linea siguiente y el numero de esta
	defb 054h,041h,0efh,054h,04eh,03ah,08bh,020h,054h,058h,0f0h,00fh,015h,020h,0dah,020h,054h,04eh,0efh,054h,058h,0f2h,00fh,010h	; 9aa3
	defb 020h,03ah,0a1h,020h,054h,04eh,0efh,054h,058h,0f2h,00fh,011h,000h	; 9abb

; > Salen hacia arriba, con las tres notas
; 22390 DEF USR=&HC81F:ZZ=USR(0):IF TD=5 THEN TD=8:TS=48+TT:DEF USR=&HC81C:ZZ=USR(0):GOSUB 22410
;     C81F usr_carga_tren: Las 16 variables del tren, desde su ficha
;     C81C usr_guarda_tren: Las 16 variables del tren, a su ficha
LINEA_22390:
	defw 09b09h,22390	; 9ac8  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,01fh,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08bh,020h,054h,044h,0efh,016h,020h,0dah	; 9acc
	defb 020h,054h,044h,0efh,019h,03ah,054h,053h,0efh,00fh,030h,0f1h,054h,054h,03ah,097h,020h,0ddh,0efh,00ch,01ch,0c8h,03ah,05ah	; 9ae4
	defb 05ah,0efh,0ddh,028h,011h,029h,03ah,08dh,020h,00eh,08ah,057h,000h	; 9afc

; 22400 TN=TA:DEF USR=&HC81F:ZZ=USR(0):RETURN
;     C81F usr_carga_tren: Las 16 variables del tren, desde su ficha
LINEA_22400:
	defw 09b25h,22400	; 9b09  la linea siguiente y el numero de esta
	defb 054h,04eh,0efh,054h,041h,03ah,097h,020h,0ddh,0efh,00ch,01fh,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08eh,000h	; 9b0d

; > El mensaje de salida: la hora
; 22410 GOSUB 22850:DEF USR=&HC88C:ZZ=USR(0):MS=0:MT=7:RETURN
;     C88C usr_mensaje_de_salida: La hora y la palabra de que un tren sale
LINEA_22410:
	defw 09b4bh,22410	; 9b25  la linea siguiente y el numero de esta
	defb 08dh,020h,00eh,042h,059h,03ah,097h,020h,0ddh,0efh,00ch,08ch,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,04dh,053h	; 9b29
	defb 0efh,011h,03ah,04dh,054h,0efh,018h,03ah,08eh,000h	; 9b41

; ----------------------------------------------------------------------
; CONSTRUIR UNA ESTACION
; ----------------------------------------------------------------------
; > En la salida no: mensaje 6
; 22420 IF TX=16 AND TY=249 THEN MS=6:RETURN
LINEA_22420:
	defw 09b68h,22420	; 9b4b  la linea siguiente y el numero de esta
	defb 08bh,020h,054h,058h,0efh,00fh,010h,020h,0f6h,020h,054h,059h,0efh,00fh,0f9h,020h,0dah,020h,04dh,053h,0efh,017h,03ah,08eh	; 9b4f
	defb 000h	; 9b67

; > Ni donde ya la hay: mensaje 9
; 22430 A1=TX:A2=TY:ST=1:DEF USR=&HC819:ZZ=USR(0):DEF USR=&HC807:ZZ=USR(0):IF SF=0 THEN MS=9:RETURN
;     C819 usr_lee_estacion: SI, SH y SS de la estacion que hay ahi; SF = 1 si no hay
;     C807 usr_copia_vecinas: Las 25 casillas de alrededor, a la matriz S del BASIC
LINEA_22430:
	defw 09badh,22430	; 9b68  la linea siguiente y el numero de esta
	defb 041h,031h,0efh,054h,058h,03ah,041h,032h,0efh,054h,059h,03ah,053h,054h,0efh,012h,03ah,097h,020h,0ddh,0efh,00ch,019h,0c8h	; 9b6c
	defb 03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,097h,020h,0ddh,0efh,00ch,007h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h	; 9b84
	defb 03ah,08bh,020h,053h,046h,0efh,011h,020h,0dah,020h,04dh,053h,0efh,01ah,03ah,08eh,000h	; 9b9c

; > Sobre via vertical (9), una vertical; sobre horizontal (8), una horizontal; si no, mensaje 13
; 22440 IF S(12)=9 THEN 22530
LINEA_22440:
	defw 09bc1h,22440	; 9bad  la linea siguiente y el numero de esta
	defb 08bh,020h,053h,028h,00fh,00ch,029h,0efh,01ah,020h,0dah,020h,00eh,002h,058h,000h	; 9bb1

; 22450 IF S(12)<>8 THEN MS=13:RETURN
LINEA_22450:
	defw 09bdah,22450	; 9bc1  la linea siguiente y el numero de esta
	defb 08bh,020h,053h,028h,00fh,00ch,029h,0f0h,0eeh,019h,020h,0dah,020h,04dh,053h,0efh,00fh,00dh,03ah,08eh,000h	; 9bc5

; > Las tres casillas de encima han de estar vacias o con hierba: mensaje 11
; 22460 IF S(6)>1 OR S(7)>1 OR S(8)>1 THEN MS=11:RETURN
LINEA_22460:
	defw 09c03h,22460	; 9bda  la linea siguiente y el numero de esta
	defb 08bh,020h,053h,028h,017h,029h,0eeh,012h,020h,0f7h,020h,053h,028h,018h,029h,0eeh,012h,020h,0f7h,020h,053h,028h,019h,029h	; 9bde
	defb 0eeh,012h,020h,0dah,020h,04dh,053h,0efh,00fh,00bh,03ah,08eh,000h	; 9bf6

; > Los dibujos 48, 49 y 50 encima
; 22470 GOSUB 22830:A0=48:A1=TX-1:A2=TY-1:DEF USR=&HC7A7:ZZ=USR(0)
;     C7A7 usr_pinta_si_se_ve: Pinta A0 en la casilla (A1, A2) del mapa si cae en la ventana
LINEA_22470:
	defw 09c33h,22470	; 9c03  la linea siguiente y el numero de esta
	defb 08dh,020h,00eh,02eh,059h,03ah,041h,030h,0efh,00fh,030h,03ah,041h,031h,0efh,054h,058h,0f2h,012h,03ah,041h,032h,0efh,054h	; 9c07
	defb 059h,0f2h,012h,03ah,097h,020h,0ddh,0efh,00ch,0a7h,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; 9c1f

; 22480 A0=49:A1=TX:A2=TY-1:DEF USR=&HC7A7:ZZ=USR(0):A0=50:A1=TX+1:A2=TY-1:DEF USR=&HC7A7:ZZ=USR(0)
;     C7A7 usr_pinta_si_se_ve: Pinta A0 en la casilla (A1, A2) del mapa si cae en la ventana
LINEA_22480:
	defw 09c81h,22480	; 9c33  la linea siguiente y el numero de esta
	defb 041h,030h,0efh,00fh,031h,03ah,041h,031h,0efh,054h,058h,03ah,041h,032h,0efh,054h,059h,0f2h,012h,03ah,097h,020h,0ddh,0efh	; 9c37
	defb 00ch,0a7h,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,041h,030h,0efh,00fh,032h,03ah,041h,031h,0efh,054h,058h,0f1h	; 9c4f
	defb 012h,03ah,041h,032h,0efh,054h,059h,0f2h,012h,03ah,097h,020h,0ddh,0efh,00ch,0a7h,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h	; 9c67
	defb 029h,000h	; 9c7f

; 22490 A1=TX-1:A2=TY-1:A0=48:DEF USR=&HC80A:ZZ=USR(0)
;     C80A usr_escribe_mapa: Mapa(A1, A2) = A0
LINEA_22490:
	defw 09cabh,22490	; 9c81  la linea siguiente y el numero de esta
	defb 041h,031h,0efh,054h,058h,0f2h,012h,03ah,041h,032h,0efh,054h,059h,0f2h,012h,03ah,041h,030h,0efh,00fh,030h,03ah,097h,020h	; 9c85
	defb 0ddh,0efh,00ch,00ah,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; 9c9d

; 22500 A1=TX:A0=49:DEF USR=&HC80A:ZZ=USR(0):A1=TX+1:A0=50:DEF USR=&HC80A:ZZ=USR(0)
;     C80A usr_escribe_mapa: Mapa(A1, A2) = A0
LINEA_22500:
	defw 09ce9h,22500	; 9cab  la linea siguiente y el numero de esta
	defb 041h,031h,0efh,054h,058h,03ah,041h,030h,0efh,00fh,031h,03ah,097h,020h,0ddh,0efh,00ch,00ah,0c8h,03ah,05ah,05ah,0efh,0ddh	; 9caf
	defb 028h,011h,029h,03ah,041h,031h,0efh,054h,058h,0f1h,012h,03ah,041h,030h,0efh,00fh,032h,03ah,097h,020h,0ddh,0efh,00ch,00ah	; 9cc7
	defb 0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; 9cdf

; > Y hierba donde iran los montones
; 22510 A1=TX-1:A2=TY-2:GOSUB 22620:A1=TX:GOSUB 22620:A1=TX+1:GOSUB 22620
LINEA_22510:
	defw 09d1dh,22510	; 9ce9  la linea siguiente y el numero de esta
	defb 041h,031h,0efh,054h,058h,0f2h,012h,03ah,041h,032h,0efh,054h,059h,0f2h,013h,03ah,08dh,020h,00eh,05ch,058h,03ah,041h,031h	; 9ced
	defb 0efh,054h,058h,03ah,08dh,020h,00eh,05ch,058h,03ah,041h,031h,0efh,054h,058h,0f1h,012h,03ah,08dh,020h,00eh,05ch,058h,000h	; 9d05

; 22520 GOTO 22590
LINEA_22520:
	defw 09d27h,22520	; 9d1d  la linea siguiente y el numero de esta
	defb 089h,020h,00eh,03eh,058h,000h	; 9d21

; > Las tres casillas de la izquierda: mensaje 11
; 22530 IF S(6)>1 OR S(11)>1 OR S(16)>1 THEN MS=11:RETURN
LINEA_22530:
	defw 09d52h,22530	; 9d27  la linea siguiente y el numero de esta
	defb 08bh,020h,053h,028h,017h,029h,0eeh,012h,020h,0f7h,020h,053h,028h,00fh,00bh,029h,0eeh,012h,020h,0f7h,020h,053h,028h,00fh	; 9d2b
	defb 010h,029h,0eeh,012h,020h,0dah,020h,04dh,053h,0efh,00fh,00bh,03ah,08eh,000h	; 9d43

; > Los dibujos 51, 52 y 53 a la izquierda
; 22540 GOSUB 22830:A0=51:A1=TX-1:A2=TY-1:DEF USR=&HC7A7:ZZ=USR(0)
;     C7A7 usr_pinta_si_se_ve: Pinta A0 en la casilla (A1, A2) del mapa si cae en la ventana
LINEA_22540:
	defw 09d82h,22540	; 9d52  la linea siguiente y el numero de esta
	defb 08dh,020h,00eh,02eh,059h,03ah,041h,030h,0efh,00fh,033h,03ah,041h,031h,0efh,054h,058h,0f2h,012h,03ah,041h,032h,0efh,054h	; 9d56
	defb 059h,0f2h,012h,03ah,097h,020h,0ddh,0efh,00ch,0a7h,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; 9d6e

; 22550 A0=52:A2=TY:DEF USR=&HC7A7:ZZ=USR(0):A0=53:A2=TY+1:DEF USR=&HC7A7:ZZ=USR(0)
;     C7A7 usr_pinta_si_se_ve: Pinta A0 en la casilla (A1, A2) del mapa si cae en la ventana
LINEA_22550:
	defw 09dc0h,22550	; 9d82  la linea siguiente y el numero de esta
	defb 041h,030h,0efh,00fh,034h,03ah,041h,032h,0efh,054h,059h,03ah,097h,020h,0ddh,0efh,00ch,0a7h,0c7h,03ah,05ah,05ah,0efh,0ddh	; 9d86
	defb 028h,011h,029h,03ah,041h,030h,0efh,00fh,035h,03ah,041h,032h,0efh,054h,059h,0f1h,012h,03ah,097h,020h,0ddh,0efh,00ch,0a7h	; 9d9e
	defb 0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; 9db6

; 22560 A1=TX-1:A2=TY-1:A0=51:DEF USR=&HC80A:ZZ=USR(0)
;     C80A usr_escribe_mapa: Mapa(A1, A2) = A0
LINEA_22560:
	defw 09deah,22560	; 9dc0  la linea siguiente y el numero de esta
	defb 041h,031h,0efh,054h,058h,0f2h,012h,03ah,041h,032h,0efh,054h,059h,0f2h,012h,03ah,041h,030h,0efh,00fh,033h,03ah,097h,020h	; 9dc4
	defb 0ddh,0efh,00ch,00ah,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; 9ddc

; 22570 A2=TY:A0=52:DEF USR=&HC80A:ZZ=USR(0):A2=TY+1:A0=53:DEF USR=&HC80A:ZZ=USR(0)
;     C80A usr_escribe_mapa: Mapa(A1, A2) = A0
LINEA_22570:
	defw 09e28h,22570	; 9dea  la linea siguiente y el numero de esta
	defb 041h,032h,0efh,054h,059h,03ah,041h,030h,0efh,00fh,034h,03ah,097h,020h,0ddh,0efh,00ch,00ah,0c8h,03ah,05ah,05ah,0efh,0ddh	; 9dee
	defb 028h,011h,029h,03ah,041h,032h,0efh,054h,059h,0f1h,012h,03ah,041h,030h,0efh,00fh,035h,03ah,097h,020h,0ddh,0efh,00ch,00ah	; 9e06
	defb 0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; 9e1e

; > Y hierba donde iran los montones
; 22580 A1=TX-2:A2=TY-1:GOSUB 22620:A2=TY:GOSUB 22620:A2=TY+1:GOSUB 22620
LINEA_22580:
	defw 09e5ch,22580	; 9e28  la linea siguiente y el numero de esta
	defb 041h,031h,0efh,054h,058h,0f2h,013h,03ah,041h,032h,0efh,054h,059h,0f2h,012h,03ah,08dh,020h,00eh,05ch,058h,03ah,041h,032h	; 9e2c
	defb 0efh,054h,059h,03ah,08dh,020h,00eh,05ch,058h,03ah,041h,032h,0efh,054h,059h,0f1h,012h,03ah,08dh,020h,00eh,05ch,058h,000h	; 9e44

; > La da de alta; si ya hay 64, mensaje 10
; 22590 A1=TX:A2=TY:SF=0:DEF USR=&HC816:ZZ=USR(0)
;     C816 usr_escribe_estacion: Alta (SF 0), cambio (SF 1) o baja (SF 255) de una ficha de estacion
LINEA_22590:
	defw 09e81h,22590	; 9e5c  la linea siguiente y el numero de esta
	defb 041h,031h,0efh,054h,058h,03ah,041h,032h,0efh,054h,059h,03ah,053h,046h,0efh,011h,03ah,097h,020h,0ddh,0efh,00ch,016h,0c8h	; 9e60
	defb 03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; 9e78

; 22600 IF SF<>0 THEN MS=10:RETURN
LINEA_22600:
	defw 09e97h,22600	; 9e81  la linea siguiente y el numero de esta
	defb 08bh,020h,053h,046h,0f0h,0eeh,011h,020h,0dah,020h,04dh,053h,0efh,00fh,00ah,03ah,08eh,000h	; 9e85

; > Cuesta 400
; 22610 DEF USR=&HC86A:ZZ=USR(0):RETURN
;     C86A usr_gasto_estacion: 400: construir una estacion
LINEA_22610:
	defw 09eadh,22610	; 9e97  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,06ah,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08eh,000h	; 9e9b

; > De vacia a hierba
; 22620 DEF USR=&HC80D:ZZ=USR(0):IF A0=0 THEN A0=1:DEF USR=&HC80A:ZZ=USR(0)
;     C80D usr_lee_mapa: A0 = mapa(A1, A2)
;     C80A usr_escribe_mapa: Mapa(A1, A2) = A0
LINEA_22620:
	defw 09edfh,22620	; 9ead  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,00dh,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08bh,020h,041h,030h,0efh,011h,020h,0dah	; 9eb1
	defb 020h,041h,030h,0efh,012h,03ah,097h,020h,0ddh,0efh,00ch,00ah,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; 9ec9

; 22630 RETURN
LINEA_22630:
	defw 09ee5h,22630	; 9edf  la linea siguiente y el numero de esta
	defb 08eh,000h	; 9ee3

; ----------------------------------------------------------------------
; QUITAR UNA ESTACION
; ----------------------------------------------------------------------
; > La de la salida no: mensaje 6
; 22640 IF TX=16 AND TY=249 THEN MS=6:RETURN
LINEA_22640:
	defw 09f02h,22640	; 9ee5  la linea siguiente y el numero de esta
	defb 08bh,020h,054h,058h,0efh,00fh,010h,020h,0f6h,020h,054h,059h,0efh,00fh,0f9h,020h,0dah,020h,04dh,053h,0efh,017h,03ah,08eh	; 9ee9
	defb 000h	; 9f01

; > Tiene que haberla: mensaje 9
; 22650 A1=TX:A2=TY:ST=1:DEF USR=&HC819:ZZ=USR(0):DEF USR=&HC807:ZZ=USR(0):IF SF<>0 THEN MS=9:RETURN
;     C819 usr_lee_estacion: SI, SH y SS de la estacion que hay ahi; SF = 1 si no hay
;     C807 usr_copia_vecinas: Las 25 casillas de alrededor, a la matriz S del BASIC
LINEA_22650:
	defw 09f48h,22650	; 9f02  la linea siguiente y el numero de esta
	defb 041h,031h,0efh,054h,058h,03ah,041h,032h,0efh,054h,059h,03ah,053h,054h,0efh,012h,03ah,097h,020h,0ddh,0efh,00ch,019h,0c8h	; 9f06
	defb 03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,097h,020h,0ddh,0efh,00ch,007h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h	; 9f1e
	defb 03ah,08bh,020h,053h,046h,0f0h,0eeh,011h,020h,0dah,020h,04dh,053h,0efh,01ah,03ah,08eh,000h	; 9f36

; > La da de baja
; 22660 A1=TX:A2=TY:SF=255:DEF USR=&HC816:ZZ=USR(0):IF S(7)=49 THEN 22710
;     C816 usr_escribe_estacion: Alta (SF 0), cambio (SF 1) o baja (SF 255) de una ficha de estacion
LINEA_22660:
	defw 09f7eh,22660	; 9f48  la linea siguiente y el numero de esta
	defb 041h,031h,0efh,054h,058h,03ah,041h,032h,0efh,054h,059h,03ah,053h,046h,0efh,00fh,0ffh,03ah,097h,020h,0ddh,0efh,00ch,016h	; 9f4c
	defb 0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08bh,020h,053h,028h,018h,029h,0efh,00fh,031h,020h,0dah,020h,00eh,0b6h	; 9f64
	defb 058h,000h	; 9f7c

; > Borra los tres dibujos de la izquierda
; 22670 GOSUB 22840:A0=0:A1=TX-1:A2=TY-1:DEF USR=&HC7A7:ZZ=USR(0)
;     C7A7 usr_pinta_si_se_ve: Pinta A0 en la casilla (A1, A2) del mapa si cae en la ventana
LINEA_22670:
	defw 09fadh,22670	; 9f7e  la linea siguiente y el numero de esta
	defb 08dh,020h,00eh,038h,059h,03ah,041h,030h,0efh,011h,03ah,041h,031h,0efh,054h,058h,0f2h,012h,03ah,041h,032h,0efh,054h,059h	; 9f82
	defb 0f2h,012h,03ah,097h,020h,0ddh,0efh,00ch,0a7h,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; 9f9a

; 22680 A2=TY:DEF USR=&HC7A7:ZZ=USR(0):A2=TY+1:DEF USR=&HC7A7:ZZ=USR(0)
;     C7A7 usr_pinta_si_se_ve: Pinta A0 en la casilla (A1, A2) del mapa si cae en la ventana
LINEA_22680:
	defw 09fdfh,22680	; 9fad  la linea siguiente y el numero de esta
	defb 041h,032h,0efh,054h,059h,03ah,097h,020h,0ddh,0efh,00ch,0a7h,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,041h,032h	; 9fb1
	defb 0efh,054h,059h,0f1h,012h,03ah,097h,020h,0ddh,0efh,00ch,0a7h,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; 9fc9

; 22690 A0=0:A1=TX-1:A2=TY-1:DEF USR=&HC80A:ZZ=USR(0):A2=TY:DEF USR=&HC80A:ZZ=USR(0):A2=TY+1:DEF USR=&HC80A:ZZ=USR(0)
;     C80A usr_escribe_mapa: Mapa(A1, A2) = A0
LINEA_22690:
	defw 0a036h,22690	; 9fdf  la linea siguiente y el numero de esta
	defb 041h,030h,0efh,011h,03ah,041h,031h,0efh,054h,058h,0f2h,012h,03ah,041h,032h,0efh,054h,059h,0f2h,012h,03ah,097h,020h,0ddh	; 9fe3
	defb 0efh,00ch,00ah,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,041h,032h,0efh,054h,059h,03ah,097h,020h,0ddh,0efh,00ch	; 9ffb
	defb 00ah,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,041h,032h,0efh,054h,059h,0f1h,012h,03ah,097h,020h,0ddh,0efh,00ch	; a013
	defb 00ah,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; a02b

; > Y la hierba de los montones
; 22700 A1=TX-2:A2=TY-1:GOSUB 22760:A2=TY:GOSUB 22760:A2=TY+1:GOSUB 22760:GOTO 22750
LINEA_22700:
	defw 0a070h,22700	; a036  la linea siguiente y el numero de esta
	defb 041h,031h,0efh,054h,058h,0f2h,013h,03ah,041h,032h,0efh,054h,059h,0f2h,012h,03ah,08dh,020h,00eh,0e8h,058h,03ah,041h,032h	; a03a
	defb 0efh,054h,059h,03ah,08dh,020h,00eh,0e8h,058h,03ah,041h,032h,0efh,054h,059h,0f1h,012h,03ah,08dh,020h,00eh,0e8h,058h,03ah	; a052
	defb 089h,020h,00eh,0deh,058h,000h	; a06a

; > O los de encima
; 22710 GOSUB 22840:A0=0:A1=TX-1:A2=TY-1:DEF USR=&HC7A7:ZZ=USR(0):A1=TX:A2=TY-1:DEF USR=&HC7A7:ZZ=USR(0)
;     C7A7 usr_pinta_si_se_ve: Pinta A0 en la casilla (A1, A2) del mapa si cae en la ventana
LINEA_22710:
	defw 0a0bdh,22710	; a070  la linea siguiente y el numero de esta
	defb 08dh,020h,00eh,038h,059h,03ah,041h,030h,0efh,011h,03ah,041h,031h,0efh,054h,058h,0f2h,012h,03ah,041h,032h,0efh,054h,059h	; a074
	defb 0f2h,012h,03ah,097h,020h,0ddh,0efh,00ch,0a7h,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,041h,031h,0efh,054h,058h	; a08c
	defb 03ah,041h,032h,0efh,054h,059h,0f2h,012h,03ah,097h,020h,0ddh,0efh,00ch,0a7h,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h	; a0a4
	defb 000h	; a0bc

; 22720 A1=TX+1:A2=TY-1:DEF USR=&HC7A7:ZZ=USR(0)
;     C7A7 usr_pinta_si_se_ve: Pinta A0 en la casilla (A1, A2) del mapa si cae en la ventana
LINEA_22720:
	defw 0a0e1h,22720	; a0bd  la linea siguiente y el numero de esta
	defb 041h,031h,0efh,054h,058h,0f1h,012h,03ah,041h,032h,0efh,054h,059h,0f2h,012h,03ah,097h,020h,0ddh,0efh,00ch,0a7h,0c7h,03ah	; a0c1
	defb 05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; a0d9

; 22730 A0=0:A1=TX-1:A2=TY-1:DEF USR=&HC80A:ZZ=USR(0):A1=TX:DEF USR=&HC80A:ZZ=USR(0):A1=TX+1:DEF USR=&HC80A:ZZ=USR(0)
;     C80A usr_escribe_mapa: Mapa(A1, A2) = A0
LINEA_22730:
	defw 0a138h,22730	; a0e1  la linea siguiente y el numero de esta
	defb 041h,030h,0efh,011h,03ah,041h,031h,0efh,054h,058h,0f2h,012h,03ah,041h,032h,0efh,054h,059h,0f2h,012h,03ah,097h,020h,0ddh	; a0e5
	defb 0efh,00ch,00ah,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,041h,031h,0efh,054h,058h,03ah,097h,020h,0ddh,0efh,00ch	; a0fd
	defb 00ah,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,041h,031h,0efh,054h,058h,0f1h,012h,03ah,097h,020h,0ddh,0efh,00ch	; a115
	defb 00ah,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; a12d

; 22740 A1=TX-1:A2=TY-2:GOSUB 22760:A1=TX:GOSUB 22760:A1=TX+1:GOSUB 22760
LINEA_22740:
	defw 0a16ch,22740	; a138  la linea siguiente y el numero de esta
	defb 041h,031h,0efh,054h,058h,0f2h,012h,03ah,041h,032h,0efh,054h,059h,0f2h,013h,03ah,08dh,020h,00eh,0e8h,058h,03ah,041h,031h	; a13c
	defb 0efh,054h,058h,03ah,08dh,020h,00eh,0e8h,058h,03ah,041h,031h,0efh,054h,058h,0f1h,012h,03ah,08dh,020h,00eh,0e8h,058h,000h	; a154

; > Cuesta 200
; 22750 DEF USR=&HC86D:ZZ=USR(0):RETURN
;     C86D usr_gasto_quitar_estacion: 200: quitar una estacion
LINEA_22750:
	defw 0a182h,22750	; a16c  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,06dh,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08eh,000h	; a170

; 22760 DEF USR=&HC80D:ZZ=USR(0):IF A0=1 THEN A0=0:DEF USR=&HC80A:ZZ=USR(0)
;     C80D usr_lee_mapa: A0 = mapa(A1, A2)
;     C80A usr_escribe_mapa: Mapa(A1, A2) = A0
LINEA_22760:
	defw 0a1b4h,22760	; a182  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,00dh,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08bh,020h,041h,030h,0efh,012h,020h,0dah	; a186
	defb 020h,041h,030h,0efh,011h,03ah,097h,020h,0ddh,0efh,00ch,00ah,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; a19e

; 22770 RETURN
LINEA_22770:
	defw 0a1bah,22770	; a1b4  la linea siguiente y el numero de esta
	defb 08eh,000h	; a1b8

; ----------------------------------------------------------------------
; LOS SUCESOS
; ----------------------------------------------------------------------
; > WN = 99, la de CTRL+P: para el programa, que queda en el BASIC. El comentario de los autores dice OFF
; 22780 NM=0:IF WN=99 THEN STOP' OFF:STOP
LINEA_22780:
	defw 0a1dbh,22780	; a1ba  la linea siguiente y el numero de esta
	defb 04eh,04dh,0efh,011h,03ah,08bh,020h,057h,04eh,0efh,00fh,063h,020h,0dah,020h,090h,03ah,08fh,0e6h,020h,04fh,046h,046h,03ah	; a1be
	defb 053h,054h,04fh,050h,000h	; a1d6

; > Los demas, del 1 al 4
; 22790 IF WN<1 OR WN >4 THEN RETURN
LINEA_22790:
	defw 0a1f2h,22790	; a1db  la linea siguiente y el numero de esta
	defb 08bh,020h,057h,04eh,0f0h,012h,020h,0f7h,020h,057h,04eh,020h,0eeh,015h,020h,0dah,020h,08eh,000h	; a1df

; > Con la pausa o al grabar, guarda antes las variables
; 22800 IF WN=2 OR WN=3 OR CH<>0 THEN DEF USR=&HC834:ZZ=USR(0)
;     C834 usr_borra_pantalla: Rellena la pagina 1 entera del color 1
LINEA_22800:
	defw 0a21eh,22800	; a1f2  la linea siguiente y el numero de esta
	defb 08bh,020h,057h,04eh,0efh,013h,020h,0f7h,020h,057h,04eh,0efh,014h,020h,0f7h,020h,043h,048h,0f0h,0eeh,011h,020h,0dah,020h	; a1f6
	defb 097h,020h,0ddh,0efh,00ch,034h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; a20e

; 22810 '
LINEA_22810:
	defw 0a226h,22810	; a21e  la linea siguiente y el numero de esta
	defb 03ah,08fh,0e6h,000h	; a222

; 22820 GOTO 31010
LINEA_22820:
	defw 0a230h,22820	; a226  la linea siguiente y el numero de esta
	defb 089h,020h,00eh,022h,079h,000h	; a22a

; ----------------------------------------------------------------------
; LAS NOTAS
; ----------------------------------------------------------------------
; > Al construir una estacion: do mi sol
; 22830 PLAY"V11T240 O5C16E16G16"
LINEA_22830:
	defw 0a24bh,22830	; a230  la linea siguiente y el numero de esta
	defb 0c1h,022h,056h,031h,031h,054h,032h,034h,030h,020h,04fh,035h,043h,031h,036h,045h,031h,036h,047h,031h,036h,022h,000h	; a234

; 22835 IF PLAY(0) THEN 22835 ELSE RETURN
LINEA_22835:
	defw 0a261h,22835	; a24b  la linea siguiente y el numero de esta
	defb 08bh,020h,0c1h,028h,011h,029h,020h,0dah,020h,00eh,033h,059h,020h,03ah,0a1h,020h,08eh,000h	; a24f

; > Al quitarla: re mi do
; 22840 PLAY"V11T240 O5D16E16C16"
LINEA_22840:
	defw 0a27ch,22840	; a261  la linea siguiente y el numero de esta
	defb 0c1h,022h,056h,031h,031h,054h,032h,034h,030h,020h,04fh,035h,044h,031h,036h,045h,031h,036h,043h,031h,036h,022h,000h	; a265

; 22845 IF PLAY(0) THEN 22845 ELSE RETURN
LINEA_22845:
	defw 0a292h,22845	; a27c  la linea siguiente y el numero de esta
	defb 08bh,020h,0c1h,028h,011h,029h,020h,0dah,020h,00eh,03dh,059h,020h,03ah,0a1h,020h,08eh,000h	; a280

; > Cuando sale un tren: do mi do do
; 22850 PLAY"V13T240 O4C16E16C16O5C16"
LINEA_22850:
	defw 0a2b2h,22850	; a292  la linea siguiente y el numero de esta
	defb 0c1h,022h,056h,031h,033h,054h,032h,034h,030h,020h,04fh,034h,043h,031h,036h,045h,031h,036h,043h,031h,036h,04fh,035h,043h	; a296
	defb 031h,036h,022h,000h	; a2ae

; 22855 IF PLAY(0) THEN 22855 ELSE RETURN
LINEA_22855:
	defw 0a2c8h,22855	; a2b2  la linea siguiente y el numero de esta
	defb 08bh,020h,0c1h,028h,011h,029h,020h,0dah,020h,00eh,047h,059h,020h,03ah,0a1h,020h,08eh,000h	; a2b6

; > Al cargar: do sol
; 22860 PLAY"V13T240 O5C16G16"
LINEA_22860:
	defw 0a2e0h,22860	; a2c8  la linea siguiente y el numero de esta
	defb 0c1h,022h,056h,031h,033h,054h,032h,034h,030h,020h,04fh,035h,043h,031h,036h,047h,031h,036h,022h,000h	; a2cc

; 22865 IF PLAY(0) THEN 22865 ELSE CS=0:RETURN
LINEA_22865:
	defw 0a2fbh,22865	; a2e0  la linea siguiente y el numero de esta
	defb 08bh,020h,0c1h,028h,011h,029h,020h,0dah,020h,00eh,051h,059h,020h,03ah,0a1h,020h,043h,053h,0efh,011h,03ah,08eh,000h	; a2e4

; > Al descargar: sol do
; 22870 PLAY"V13T240 O5G16C16"
LINEA_22870:
	defw 0a313h,22870	; a2fb  la linea siguiente y el numero de esta
	defb 0c1h,022h,056h,031h,033h,054h,032h,034h,030h,020h,04fh,035h,047h,031h,036h,043h,031h,036h,022h,000h	; a2ff

; 22875 IF PLAY(0) THEN 22875 ELSE CS=0:RETURN
LINEA_22875:
	defw 0a32eh,22875	; a313  la linea siguiente y el numero de esta
	defb 08bh,020h,0c1h,028h,011h,029h,020h,0dah,020h,00eh,05bh,059h,020h,03ah,0a1h,020h,043h,053h,0efh,011h,03ah,08eh,000h	; a317

; ----------------------------------------------------------------------
; LO QUE PASA EN CADA SUCESO
; ----------------------------------------------------------------------
; > Un comentario de los autores
; 31000 '@1000 case.BAS No.200586
LINEA_31000:
	defw 0a34eh,31000	; a32e  la linea siguiente y el numero de esta
	defb 03ah,08fh,0e6h,040h,031h,030h,030h,030h,020h,063h,061h,073h,065h,02eh,042h,041h,053h,020h,04eh,06fh,02eh,032h,030h,030h	; a332
	defb 035h,038h,036h,000h	; a34a

; 31010 '
LINEA_31010:
	defw 0a356h,31010	; a34e  la linea siguiente y el numero de esta
	defb 03ah,08fh,0e6h,000h	; a352

; 31020 GOTO 38000
LINEA_31020:
	defw 0a360h,31020	; a356  la linea siguiente y el numero de esta
	defb 089h,020h,00eh,070h,094h,000h	; a35a

; > Vuelve a la partida: guarda el dinero y sigue por el principio
; 31030 W1=INT(ZS/256):W2=ZS-W1*256:DEF USR=&HC7E0:ZZ=USR(0)
;     C7E0 usr_guarda_variables: Copia 40 variables del BASIC, de BM a T1 del informe, a la ficha 0x7A80
LINEA_31030:
	defw 0a38fh,31030	; a360  la linea siguiente y el numero de esta
	defb 057h,031h,0efh,0ffh,085h,028h,05ah,053h,0f4h,01ch,000h,001h,029h,03ah,057h,032h,0efh,05ah,053h,0f2h,057h,031h,0f3h,01ch	; a364
	defb 000h,001h,03ah,097h,020h,0ddh,0efh,00ch,0e0h,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; a37c

; 31050 GOTO 21010
LINEA_31050:
	defw 0a399h,31050	; a38f  la linea siguiente y el numero de esta
	defb 089h,020h,00eh,012h,052h,000h	; a393

; > Otra partida: apaga la pantalla
; 31060 DEF USR=&HC8EC:ZZ=USR(0)
;     C8EC usr_interrupciones_del_vdp: R#1 = 0x20: con interrupciones y la pantalla apagada
LINEA_31060:
	defw 0a3adh,31060	; a399  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,0ech,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; a39d

; 31065 DEF USR=&HC834:ZZ=USR(0)
;     C834 usr_borra_pantalla: Rellena la pagina 1 entera del color 1
LINEA_31065:
	defw 0a3c1h,31065	; a3ad  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,034h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; a3b1

; > Apunta que no es la primera y empieza el programa de nuevo
; 31070 POKE &HC8EF,&HFF:RUN
LINEA_31070:
	defw 0a3d1h,31070	; a3c1  la linea siguiente y el numero de esta
	defb 098h,020h,00ch,0efh,0c8h,02ch,00ch,0ffh,000h,03ah,08ah,000h	; a3c5

; 38000 '@8000
LINEA_38000:
	defw 0a3deh,38000	; a3d1  la linea siguiente y el numero de esta
	defb 03ah,08fh,0e6h,040h,038h,030h,030h,030h,000h	; a3d5

; > El tren del presidente, accidentado
; 38010 IF CH=1 THEN GOTO 38340
LINEA_38010:
	defw 0a3f1h,38010	; a3de  la linea siguiente y el numero de esta
	defb 08bh,020h,043h,048h,0efh,012h,020h,0dah,020h,089h,020h,00eh,0c4h,095h,000h	; a3e2

; > El tren A, accidentado
; 38020 IF CH=2 THEN GOTO 38350
LINEA_38020:
	defw 0a404h,38020	; a3f1  la linea siguiente y el numero de esta
	defb 08bh,020h,043h,048h,0efh,013h,020h,0dah,020h,089h,020h,00eh,0ceh,095h,000h	; a3f5

; > Sin dinero
; 38030 IF CH=3 THEN GOTO 38370
LINEA_38030:
	defw 0a417h,38030	; a404  la linea siguiente y el numero de esta
	defb 08bh,020h,043h,048h,0efh,014h,020h,0dah,020h,089h,020h,00eh,0e2h,095h,000h	; a408

; > La meta
; 38040 IF WN=1 THEN GOTO  38090
LINEA_38040:
	defw 0a42bh,38040	; a417  la linea siguiente y el numero de esta
	defb 08bh,020h,057h,04eh,0efh,012h,020h,0dah,020h,089h,020h,020h,00eh,0cah,094h,000h	; a41b

; > La pausa
; 38050 IF WN=2 THEN GOSUB 38240:GOTO 31030
LINEA_38050:
	defw 0a444h,38050	; a42b  la linea siguiente y el numero de esta
	defb 08bh,020h,057h,04eh,0efh,013h,020h,0dah,020h,08dh,020h,00eh,060h,095h,03ah,089h,020h,00eh,036h,079h,000h	; a42f

; > Grabar
; 38060 IF WN=3 THEN GOSUB 38300:GOTO 31030
LINEA_38060:
	defw 0a45dh,38060	; a444  la linea siguiente y el numero de esta
	defb 08bh,020h,057h,04eh,0efh,014h,020h,0dah,020h,08dh,020h,00eh,09ch,095h,03ah,089h,020h,00eh,036h,079h,000h	; a448

; > El plazo
; 38070 IF WN=4 THEN GOTO  38360
LINEA_38070:
	defw 0a471h,38070	; a45d  la linea siguiente y el numero de esta
	defb 08bh,020h,057h,04eh,0efh,015h,020h,0dah,020h,089h,020h,020h,00eh,0d8h,095h,000h	; a461

; 38080 GOTO 31030
LINEA_38080:
	defw 0a47bh,38080	; a471  la linea siguiente y el numero de esta
	defb 089h,020h,00eh,036h,079h,000h	; a475

; ----------------------------------------------------------------------
; LA META
; ----------------------------------------------------------------------
; > Solo cuenta la primera vez
; 38090 IF VF<>0 THEN 31030
LINEA_38090:
	defw 0a48dh,38090	; a47b  la linea siguiente y el numero de esta
	defb 08bh,020h,056h,046h,0f0h,0eeh,011h,020h,0dah,020h,00eh,036h,079h,000h	; a47f

; > Pitido, y lo apunta
; 38100 GOSUB 39010:WF=1:VF=1:WN=0
LINEA_38100:
	defw 0a4a6h,38100	; a48d  la linea siguiente y el numero de esta
	defb 08dh,020h,00eh,062h,098h,03ah,057h,046h,0efh,012h,03ah,056h,046h,0efh,012h,03ah,057h,04eh,0efh,011h,000h	; a491

; > La fotografia y las cifras de la partida
; 38120 DEF USR=&HC8CB:ZZ=USR(0)
;     C8CB usr_final_bueno: La fotografia, Thank you y las cifras de la partida
LINEA_38120:
	defw 0a4bah,38120	; a4a6  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,0cbh,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; a4aa

; > La fanfarria
; 38130 GOSUB 50000
LINEA_38130:
	defw 0a4c4h,38130	; a4ba  la linea siguiente y el numero de esta
	defb 08dh,020h,00eh,050h,0c3h,000h	; a4be

; 38140 IF PLAY(0) THEN 38140
LINEA_38140:
	defw 0a4d5h,38140	; a4c4  la linea siguiente y el numero de esta
	defb 08bh,020h,0c1h,028h,011h,029h,020h,0dah,020h,00eh,0fch,094h,000h	; a4c8

; > Y la musica
; 38142 GOSUB 50140
LINEA_38142:
	defw 0a4dfh,38142	; a4d5  la linea siguiente y el numero de esta
	defb 08dh,020h,00eh,0dch,0c3h,000h	; a4d9

; 38144 IF PLAY(0) THEN 38144
LINEA_38144:
	defw 0a4f0h,38144	; a4df  la linea siguiente y el numero de esta
	defb 08bh,020h,0c1h,028h,011h,029h,020h,0dah,020h,00eh,000h,095h,000h	; a4e3

; > HIT ANY KEY !
; 38150 DEF USR=&HC8D1:ZZ=USR(0)
;     C8D1 usr_rotulo_pulsa: HIT ANY KEY !
LINEA_38150:
	defw 0a504h,38150	; a4f0  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,0d1h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; a4f4

; 38160 IF INKEY$="" THEN 38160
LINEA_38160:
	defw 0a515h,38160	; a504  la linea siguiente y el numero de esta
	defb 08bh,020h,0ech,0efh,022h,022h,020h,0dah,020h,00eh,010h,095h,000h	; a508

; > Otra partida
; 38170 GOTO 31060
LINEA_38170:
	defw 0a51fh,38170	; a515  la linea siguiente y el numero de esta
	defb 089h,020h,00eh,054h,079h,000h	; a519

; > No lo llama nadie
; 38230 WF=WF:WF=WF:FOR L=0 TO 400:NEXT:RETURN
LINEA_38230:
	defw 0a53fh,38230	; a51f  la linea siguiente y el numero de esta
	defb 057h,046h,0efh,057h,046h,03ah,057h,046h,0efh,057h,046h,03ah,082h,020h,04ch,0efh,011h,020h,0d9h,020h,01ch,090h,001h,03ah	; a523
	defb 083h,03ah,08eh,000h	; a53b

; ----------------------------------------------------------------------
; LA PAUSA Y GRABAR
; ----------------------------------------------------------------------
; > Pitido
; 38240 GOSUB 51000:WF=1:WN=0
LINEA_38240:
	defw 0a553h,38240	; a53f  la linea siguiente y el numero de esta
	defb 08dh,020h,00eh,038h,0c7h,03ah,057h,046h,0efh,012h,03ah,057h,04eh,0efh,011h,000h	; a543

; > PAUSE(ESC-key)
; 38270 DEF USR=&HC8C2:ZZ=USR(0)
;     C8C2 usr_rotulo_pausa: PAUSE(ESC-key)
LINEA_38270:
	defw 0a567h,38270	; a553  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,0c2h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; a557

; > Espera ESC
; 38280 IF INKEY$<>CHR$(&H1B) THEN 38280
LINEA_38280:
	defw 0a57eh,38280	; a567  la linea siguiente y el numero de esta
	defb 08bh,020h,0ech,0f0h,0eeh,0ffh,096h,028h,00ch,01bh,000h,029h,020h,0dah,020h,00eh,088h,095h,000h	; a56b

; 38290 RETURN
LINEA_38290:
	defw 0a584h,38290	; a57e  la linea siguiente y el numero de esta
	defb 08eh,000h	; a582

; 38300 GOSUB 51000:WF=1:WN=0
LINEA_38300:
	defw 0a598h,38300	; a584  la linea siguiente y el numero de esta
	defb 08dh,020h,00eh,038h,0c7h,03ah,057h,046h,0efh,012h,03ah,057h,04eh,0efh,011h,000h	; a588

; > A grabar
; 38330 GOSUB 40010:RETURN
LINEA_38330:
	defw 0a5a4h,38330	; a598  la linea siguiente y el numero de esta
	defb 08dh,020h,00eh,04ah,09ch,03ah,08eh,000h	; a59c

; ----------------------------------------------------------------------
; LOS CUATRO FINALES MALOS
; ----------------------------------------------------------------------
; > President was died !
; 38340 GOSUB 38410:DEF USR=&HC8C8:ZZ=USR(0):GOTO 38400
;     C8C8 usr_final_presidente: President was died !
LINEA_38340:
	defw 0a5c4h,38340	; a5a4  la linea siguiente y el numero de esta
	defb 08dh,020h,00eh,00ah,096h,03ah,097h,020h,0ddh,0efh,00ch,0c8h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,089h,020h	; a5a8
	defb 00eh,000h,096h,000h	; a5c0

; > A-Train was broken !
; 38350 GOSUB 38410:DEF USR=&HC8D4:ZZ=USR(0):GOTO 38400
;     C8D4 usr_final_tren_a: A-Train was broken !
LINEA_38350:
	defw 0a5e4h,38350	; a5c4  la linea siguiente y el numero de esta
	defb 08dh,020h,00eh,00ah,096h,03ah,097h,020h,0ddh,0efh,00ch,0d4h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,089h,020h	; a5c8
	defb 00eh,000h,096h,000h	; a5e0

; > Time out! over a year.
; 38360 GOSUB 38410:DEF USR=&HC8D7:ZZ=USR(0):GOTO 38400
;     C8D7 usr_final_plazo: Time out! over a year.
LINEA_38360:
	defw 0a604h,38360	; a5e4  la linea siguiente y el numero de esta
	defb 08dh,020h,00eh,00ah,096h,03ah,097h,020h,0ddh,0efh,00ch,0d7h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,089h,020h	; a5e8
	defb 00eh,000h,096h,000h	; a600

; > No money !. La condicion compara RP con la letra O, no con el cero, y NMF son las dos primeras letras de NM: las dos variables valen siempre 0
; 38370 IF RP<>O AND NMF=0 THEN GOSUB 21660:GOSUB 21670
LINEA_38370:
	defw 0a626h,38370	; a604  la linea siguiente y el numero de esta
	defb 08bh,020h,052h,050h,0f0h,0eeh,04fh,020h,0f6h,020h,04eh,04dh,046h,0efh,011h,020h,0dah,020h,08dh,020h,00eh,09ch,054h,03ah	; a608
	defb 08dh,020h,00eh,0a6h,054h,000h	; a620

; 38380 GOSUB 38410
LINEA_38380:
	defw 0a630h,38380	; a626  la linea siguiente y el numero de esta
	defb 08dh,020h,00eh,00ah,096h,000h	; a62a

; 38390 DEF USR=&HC8DA:ZZ=USR(0)
;     C8DA usr_final_dinero: No money !
LINEA_38390:
	defw 0a644h,38390	; a630  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,0dah,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; a634

; > Espera el espacio, y otra partida
; 38400 IF INKEY$=" " THEN GOTO 31060 ELSE 38400
LINEA_38400:
	defw 0a65fh,38400	; a644  la linea siguiente y el numero de esta
	defb 08bh,020h,0ech,0efh,022h,020h,022h,020h,0dah,020h,089h,020h,00eh,054h,079h,020h,03ah,0a1h,020h,00eh,000h,096h,000h	; a648

; > Pitido
; 38410 GOSUB 51000:WF=1
LINEA_38410:
	defw 0a66eh,38410	; a65f  la linea siguiente y el numero de esta
	defb 08dh,020h,00eh,038h,0c7h,03ah,057h,046h,0efh,012h,000h	; a663

; 38420 RETURN
LINEA_38420:
	defw 0a674h,38420	; a66e  la linea siguiente y el numero de esta
	defb 08eh,000h	; a672

; 39000 '@9000
LINEA_39000:
	defw 0a681h,39000	; a674  la linea siguiente y el numero de esta
	defb 03ah,08fh,0e6h,040h,039h,030h,030h,030h,000h	; a678

; 39010 GOSUB 51000:RETURN
LINEA_39010:
	defw 0a68dh,39010	; a681  la linea siguiente y el numero de esta
	defb 08dh,020h,00eh,038h,0c7h,03ah,08eh,000h	; a685

; 40000 '@10000
LINEA_40000:
	defw 0a69bh,40000	; a68d  la linea siguiente y el numero de esta
	defb 03ah,08fh,0e6h,040h,031h,030h,030h,030h,030h,000h	; a691

; ----------------------------------------------------------------------
; GRABAR
; ----------------------------------------------------------------------
; > Guarda el dinero en W1 y W2
; 40010 W1=INT(ZS/256):W2=ZS-W1*256:DEF USR=&HC7E0:ZZ=USR(0)
;     C7E0 usr_guarda_variables: Copia 40 variables del BASIC, de BM a T1 del informe, a la ficha 0x7A80
LINEA_40010:
	defw 0a6cah,40010	; a69b  la linea siguiente y el numero de esta
	defb 057h,031h,0efh,0ffh,085h,028h,05ah,053h,0f4h,01ch,000h,001h,029h,03ah,057h,032h,0efh,05ah,053h,0f2h,057h,031h,0f3h,01ch	; a69f
	defb 000h,001h,03ah,097h,020h,0ddh,0efh,00ch,0e0h,0c7h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; a6b7

; > SAVE THE MAP ? (Y/N)
; 40020 DEF USR=&HC8C5:ZZ=USR(0):GOSUB 40340
;     C8C5 usr_rotulo_grabar: To be continued y SAVE THE MAP ? (Y/N)
LINEA_40020:
	defw 0a6e4h,40020	; a6ca  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,0c5h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08dh,020h,00eh,094h,09dh,000h	; a6ce

; 40040 K$=INKEY$:IF K$="" THEN 40040
LINEA_40040:
	defw 0a6fbh,40040	; a6e4  la linea siguiente y el numero de esta
	defb 04bh,024h,0efh,0ech,03ah,08bh,020h,04bh,024h,0efh,022h,022h,020h,0dah,020h,00eh,068h,09ch,000h	; a6e8

; > Con otra tecla vuelve a la partida
; 40050 IF K$<>"Y" AND K$<>"y" THEN RETURN
LINEA_40050:
	defw 0a717h,40050	; a6fb  la linea siguiente y el numero de esta
	defb 08bh,020h,04bh,024h,0f0h,0eeh,022h,059h,022h,020h,0f6h,020h,04bh,024h,0f0h,0eeh,022h,079h,022h,020h,0dah,020h,08eh,000h	; a6ff

; 40060 GOSUB 40340
LINEA_40060:
	defw 0a721h,40060	; a717  la linea siguiente y el numero de esta
	defb 08dh,020h,00eh,094h,09dh,000h	; a71b

; > OK ? (Y-key)
; 40090 DEF USR=&HC8DD:ZZ=USR(0)
;     C8DD usr_rotulo_ok: OK ? (Y-key)
LINEA_40090:
	defw 0a735h,40090	; a721  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,0ddh,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; a725

; 40100 K$=INKEY$:IF K$="" THEN 40100
LINEA_40100:
	defw 0a74ch,40100	; a735  la linea siguiente y el numero de esta
	defb 04bh,024h,0efh,0ech,03ah,08bh,020h,04bh,024h,0efh,022h,022h,020h,0dah,020h,00eh,0a4h,09ch,000h	; a739

; > Hay que contestar Y otra vez
; 40110 IF K$<>"Y" AND K$<>"y" THEN 40020
LINEA_40110:
	defw 0a76ah,40110	; a74c  la linea siguiente y el numero de esta
	defb 08bh,020h,04bh,024h,0f0h,0eeh,022h,059h,022h,020h,0f6h,020h,04bh,024h,0f0h,0eeh,022h,079h,022h,020h,0dah,020h,00eh,054h	; a750
	defb 09ch,000h	; a768

; > A la RAM con pila
; 40120 DEF USR=&HC895:ZZ=USR(0)
;     C895 usr_graba: A la RAM con pila: lo que ha cambiado del mapa y todas las fichas
LINEA_40120:
	defw 0a77eh,40120	; a76a  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,095h,0c8h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,000h	; a76e

; 40200 RETURN
LINEA_40200:
	defw 0a784h,40200	; a77e  la linea siguiente y el numero de esta
	defb 08eh,000h	; a782

; > BIOS KILBUF
; 40340 DEF USR=&H156:ZZ=USR(0):RETURN
;     0156 BIOS KILBUF: olvida las teclas que esten esperando
LINEA_40340:
	defw 0a79ah,40340	; a784  la linea siguiente y el numero de esta
	defb 097h,020h,0ddh,0efh,00ch,056h,001h,03ah,05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08eh,000h	; a788

; ----------------------------------------------------------------------
; LA FANFARRIA
; ----------------------------------------------------------------------
; > Tres voces, en cuatro tramos
; 50000 GOSUB 50070
LINEA_50000:
	defw 0a7a4h,50000	; a79a  la linea siguiente y el numero de esta
	defb 08dh,020h,00eh,096h,0c3h,000h	; a79e

; 50010 PLAY Q$,S$,P$
LINEA_50010:
	defw 0a7b3h,50010	; a7a4  la linea siguiente y el numero de esta
	defb 0c1h,020h,051h,024h,02ch,053h,024h,02ch,050h,024h,000h	; a7a8

; 50020 PLAY Q1$,S1$,P1$
LINEA_50020:
	defw 0a7c5h,50020	; a7b3  la linea siguiente y el numero de esta
	defb 0c1h,020h,051h,031h,024h,02ch,053h,031h,024h,02ch,050h,031h,024h,000h	; a7b7

; 50030 PLAY Q2$,S2$,P2$
LINEA_50030:
	defw 0a7d7h,50030	; a7c5  la linea siguiente y el numero de esta
	defb 0c1h,020h,051h,032h,024h,02ch,053h,032h,024h,02ch,050h,032h,024h,000h	; a7c9

; 50040 PLAY Q3$,S3$,P3$
LINEA_50040:
	defw 0a7e9h,50040	; a7d7  la linea siguiente y el numero de esta
	defb 0c1h,020h,051h,033h,024h,02ch,053h,033h,024h,02ch,050h,033h,024h,000h	; a7db

; 50050 PLAY Q4$,S4$,P4$
LINEA_50050:
	defw 0a7fbh,50050	; a7e9  la linea siguiente y el numero de esta
	defb 0c1h,020h,051h,034h,024h,02ch,053h,034h,024h,02ch,050h,034h,024h,000h	; a7ed

; 50060 RETURN
LINEA_50060:
	defw 0a801h,50060	; a7fb  la linea siguiente y el numero de esta
	defb 08eh,000h	; a7ff

; 50070 Q$="T180S9M1000L8":S$="T180S9M1000L8":P$="T180S9M1000L8"
LINEA_50070:
	defw 0a83eh,50070	; a801  la linea siguiente y el numero de esta
	defb 051h,024h,0efh,022h,054h,031h,038h,030h,053h,039h,04dh,031h,030h,030h,030h,04ch,038h,022h,03ah,053h,024h,0efh,022h,054h	; a805
	defb 031h,038h,030h,053h,039h,04dh,031h,030h,030h,030h,04ch,038h,022h,03ah,050h,024h,0efh,022h,054h,031h,038h,030h,053h,039h	; a81d
	defb 04dh,031h,030h,030h,030h,04ch,038h,022h,000h	; a835

; > Q1$: la primera voz; S1$ y P1$, silencio
; 50080 Q1$="O3CC16C16CECE":S1$="R2.":P1$="R2."
LINEA_50080:
	defw 0a86ah,50080	; a83e  la linea siguiente y el numero de esta
	defb 051h,031h,024h,0efh,022h,04fh,033h,043h,043h,031h,036h,043h,031h,036h,043h,045h,043h,045h,022h,03ah,053h,031h,024h,0efh	; a842
	defb 022h,052h,032h,02eh,022h,03ah,050h,031h,024h,0efh,022h,052h,032h,02eh,022h,000h	; a85a

; 50090 Q2$="O3GG16G16GO4CO3GO4C":S2$="R2.":P2$="R2."
LINEA_50090:
	defw 0a89ch,50090	; a86a  la linea siguiente y el numero de esta
	defb 051h,032h,024h,0efh,022h,04fh,033h,047h,047h,031h,036h,047h,031h,036h,047h,04fh,034h,043h,04fh,033h,047h,04fh,034h,043h	; a86e
	defb 022h,03ah,053h,032h,024h,0efh,022h,052h,032h,02eh,022h,03ah,050h,032h,024h,0efh,022h,052h,032h,02eh,022h,000h	; a886

; 50100 Q3$="O4EE16E16EGEG":S3$="O4CC16C16CECE":P3$="R2."
LINEA_50100:
	defw 0a8d2h,50100	; a89c  la linea siguiente y el numero de esta
	defb 051h,033h,024h,0efh,022h,04fh,034h,045h,045h,031h,036h,045h,031h,036h,045h,047h,045h,047h,022h,03ah,053h,033h,024h,0efh	; a8a0
	defb 022h,04fh,034h,043h,043h,031h,036h,043h,031h,036h,043h,045h,043h,045h,022h,03ah,050h,033h,024h,0efh,022h,052h,032h,02eh	; a8b8
	defb 022h,000h	; a8d0

; > Este tramo lo pisa la linea siguiente
; 50110 Q4$="O5CC16C16CDCDE1":S4$="O4GG16G16GB-A-B-O5C1":P4$="O4EE16E16EFE-FG1"
LINEA_50110:
	defw 0a91eh,50110	; a8d2  la linea siguiente y el numero de esta
	defb 051h,034h,024h,0efh,022h,04fh,035h,043h,043h,031h,036h,043h,031h,036h,043h,044h,043h,044h,045h,031h,022h,03ah,053h,034h	; a8d6
	defb 024h,0efh,022h,04fh,034h,047h,047h,031h,036h,047h,031h,036h,047h,042h,02dh,041h,02dh,042h,02dh,04fh,035h,043h,031h,022h	; a8ee
	defb 03ah,050h,034h,024h,0efh,022h,04fh,034h,045h,045h,031h,036h,045h,031h,036h,045h,046h,045h,02dh,046h,047h,031h,022h,000h	; a906

; > El que suena: igual que el anterior, con el volumen a 13 en la ultima nota
; 50120 Q4$="O5CC16C16CDCDV13E1":S4$="O4GG16G16GB-A-B-O5V13C1":P4$="O4EE16E16EFE-FV13G1"
LINEA_50120:
	defw 0a973h,50120	; a91e  la linea siguiente y el numero de esta
	defb 051h,034h,024h,0efh,022h,04fh,035h,043h,043h,031h,036h,043h,031h,036h,043h,044h,043h,044h,056h,031h,033h,045h,031h,022h	; a922
	defb 03ah,053h,034h,024h,0efh,022h,04fh,034h,047h,047h,031h,036h,047h,031h,036h,047h,042h,02dh,041h,02dh,042h,02dh,04fh,035h	; a93a
	defb 056h,031h,033h,043h,031h,022h,03ah,050h,034h,024h,0efh,022h,04fh,034h,045h,045h,031h,036h,045h,031h,036h,045h,046h,045h	; a952
	defb 02dh,046h,056h,031h,033h,047h,031h,022h,000h	; a96a

; 50130 RETURN
LINEA_50130:
	defw 0a979h,50130	; a973  la linea siguiente y el numero de esta
	defb 08eh,000h	; a977

; ----------------------------------------------------------------------
; LA MUSICA
; ----------------------------------------------------------------------
; > Ruido en la voz C
; 50140 SOUND 7,&B011100
LINEA_50140:
	defw 0a98ah,50140	; a979  la linea siguiente y el numero de esta
	defb 0c4h,020h,018h,02ch,026h,042h,030h,031h,031h,031h,030h,030h,000h	; a97d

; > El tono del ruido
; 50150 SOUND 4,20
LINEA_50150:
	defw 0a995h,50150	; a98a  la linea siguiente y el numero de esta
	defb 0c4h,020h,015h,02ch,00fh,014h,000h	; a98e

; 50160 GOSUB 50300
LINEA_50160:
	defw 0a99fh,50160	; a995  la linea siguiente y el numero de esta
	defb 08dh,020h,00eh,07ch,0c4h,000h	; a999

; > Tres voces: Q, la melodia; S, el bajo; P, la percusion
; 50170 PLAY Q$,S$,P$
LINEA_50170:
	defw 0a9aeh,50170	; a99f  la linea siguiente y el numero de esta
	defb 0c1h,020h,051h,024h,02ch,053h,024h,02ch,050h,024h,000h	; a9a3

; 50180 PLAY Q1$,S1$,P1$
LINEA_50180:
	defw 0a9c0h,50180	; a9ae  la linea siguiente y el numero de esta
	defb 0c1h,020h,051h,031h,024h,02ch,053h,031h,024h,02ch,050h,031h,024h,000h	; a9b2

; 50190 PLAY Q2$,S1$,P1$
LINEA_50190:
	defw 0a9d2h,50190	; a9c0  la linea siguiente y el numero de esta
	defb 0c1h,020h,051h,032h,024h,02ch,053h,031h,024h,02ch,050h,031h,024h,000h	; a9c4

; 50200 PLAY Q3$,S1$,P1$
LINEA_50200:
	defw 0a9e4h,50200	; a9d2  la linea siguiente y el numero de esta
	defb 0c1h,020h,051h,033h,024h,02ch,053h,031h,024h,02ch,050h,031h,024h,000h	; a9d6

; 50210 PLAY Q4$,S1$,P1$
LINEA_50210:
	defw 0a9f6h,50210	; a9e4  la linea siguiente y el numero de esta
	defb 0c1h,020h,051h,034h,024h,02ch,053h,031h,024h,02ch,050h,031h,024h,000h	; a9e8

; 50220 PLAY Q5$,S1$,P1$
LINEA_50220:
	defw 0aa08h,50220	; a9f6  la linea siguiente y el numero de esta
	defb 0c1h,020h,051h,035h,024h,02ch,053h,031h,024h,02ch,050h,031h,024h,000h	; a9fa

; 50230 PLAY Q6$,S1$,P1$
LINEA_50230:
	defw 0aa1ah,50230	; aa08  la linea siguiente y el numero de esta
	defb 0c1h,020h,051h,036h,024h,02ch,053h,031h,024h,02ch,050h,031h,024h,000h	; aa0c

; 50240 PLAY Q7$,S1$,P1$
LINEA_50240:
	defw 0aa2ch,50240	; aa1a  la linea siguiente y el numero de esta
	defb 0c1h,020h,051h,037h,024h,02ch,053h,031h,024h,02ch,050h,031h,024h,000h	; aa1e

; 50250 PLAY Q8$,S1$,P1$
LINEA_50250:
	defw 0aa3eh,50250	; aa2c  la linea siguiente y el numero de esta
	defb 0c1h,020h,051h,038h,024h,02ch,053h,031h,024h,02ch,050h,031h,024h,000h	; aa30

; 50260 PLAY Q9$,S1$,P1$
LINEA_50260:
	defw 0aa50h,50260	; aa3e  la linea siguiente y el numero de esta
	defb 0c1h,020h,051h,039h,024h,02ch,053h,031h,024h,02ch,050h,031h,024h,000h	; aa42

; 50270 PLAY QA$,S1$,P1$
LINEA_50270:
	defw 0aa62h,50270	; aa50  la linea siguiente y el numero de esta
	defb 0c1h,020h,051h,041h,024h,02ch,053h,031h,024h,02ch,050h,031h,024h,000h	; aa54

; 50280 PLAY QB$,S2$,P2$
LINEA_50280:
	defw 0aa74h,50280	; aa62  la linea siguiente y el numero de esta
	defb 0c1h,020h,051h,042h,024h,02ch,053h,032h,024h,02ch,050h,032h,024h,000h	; aa66

; 50290 RETURN
LINEA_50290:
	defw 0aa7ah,50290	; aa74  la linea siguiente y el numero de esta
	defb 08eh,000h	; aa78

; > La melodia, en once tramos
; 50300 Q$="T120V13":S$="T120s9m1500":P$="T120L16S9M1500"
LINEA_50300:
	defw 0aab0h,50300	; aa7a  la linea siguiente y el numero de esta
	defb 051h,024h,0efh,022h,054h,031h,032h,030h,056h,031h,033h,022h,03ah,053h,024h,0efh,022h,054h,031h,032h,030h,073h,039h,06dh	; aa7e
	defb 031h,035h,030h,030h,022h,03ah,050h,024h,0efh,022h,054h,031h,032h,030h,04ch,031h,036h,053h,039h,04dh,031h,035h,030h,030h	; aa96
	defb 022h,000h	; aaae

; 50310 Q1$="R2.R2.R2.":S1$="O2C8R4G8R4O1G8R4O2C8R4G8R4O1G8r16O2G8r16":P1$="O6C8.CCCC8.CCCC8.C8.C8.CCCC8.CCCCCCCCC"
LINEA_50310:
	defw 0ab20h,50310	; aab0  la linea siguiente y el numero de esta
	defb 051h,031h,024h,0efh,022h,052h,032h,02eh,052h,032h,02eh,052h,032h,02eh,022h,03ah,053h,031h,024h,0efh,022h,04fh,032h,043h	; aab4
	defb 038h,052h,034h,047h,038h,052h,034h,04fh,031h,047h,038h,052h,034h,04fh,032h,043h,038h,052h,034h,047h,038h,052h,034h,04fh	; aacc
	defb 031h,047h,038h,072h,031h,036h,04fh,032h,047h,038h,072h,031h,036h,022h,03ah,050h,031h,024h,0efh,022h,04fh,036h,043h,038h	; aae4
	defb 02eh,043h,043h,043h,043h,038h,02eh,043h,043h,043h,043h,038h,02eh,043h,038h,02eh,043h,038h,02eh,043h,043h,043h,043h,038h	; aafc
	defb 02eh,043h,043h,043h,043h,043h,043h,043h,043h,043h,022h,000h	; ab14

; 50320 Q2$="O5C4.R8.O4B16.O5C16.D16.C16.O4B16.A16.O5C8R16C16.O4A16.O5C4.R8.O4B16.O5C16."
LINEA_50320:
	defw 0ab76h,50320	; ab20  la linea siguiente y el numero de esta
	defb 051h,032h,024h,0efh,022h,04fh,035h,043h,034h,02eh,052h,038h,02eh,04fh,034h,042h,031h,036h,02eh,04fh,035h,043h,031h,036h	; ab24
	defb 02eh,044h,031h,036h,02eh,043h,031h,036h,02eh,04fh,034h,042h,031h,036h,02eh,041h,031h,036h,02eh,04fh,035h,043h,038h,052h	; ab3c
	defb 031h,036h,043h,031h,036h,02eh,04fh,034h,041h,031h,036h,02eh,04fh,035h,043h,034h,02eh,052h,038h,02eh,04fh,034h,042h,031h	; ab54
	defb 036h,02eh,04fh,035h,043h,031h,036h,02eh,022h,000h	; ab6c

; 50330 Q3$="O4A16.G16.E16.F16.G2.R16.F16.E16.D16.E16.F16.G16.A16.G4."
LINEA_50330:
	defw 0abb9h,50330	; ab76  la linea siguiente y el numero de esta
	defb 051h,033h,024h,0efh,022h,04fh,034h,041h,031h,036h,02eh,047h,031h,036h,02eh,045h,031h,036h,02eh,046h,031h,036h,02eh,047h	; ab7a
	defb 032h,02eh,052h,031h,036h,02eh,046h,031h,036h,02eh,045h,031h,036h,02eh,044h,031h,036h,02eh,045h,031h,036h,02eh,046h,031h	; ab92
	defb 036h,02eh,047h,031h,036h,02eh,041h,031h,036h,02eh,047h,034h,02eh,022h,000h	; abaa

; 50340 Q4$="R4.R16.O4A16.B16.A16.G16.F16.E16.D16.E16.D16.C4.C16.D16.E8.F8."
LINEA_50340:
	defw 0ac02h,50340	; abb9  la linea siguiente y el numero de esta
	defb 051h,034h,024h,0efh,022h,052h,034h,02eh,052h,031h,036h,02eh,04fh,034h,041h,031h,036h,02eh,042h,031h,036h,02eh,041h,031h	; abbd
	defb 036h,02eh,047h,031h,036h,02eh,046h,031h,036h,02eh,045h,031h,036h,02eh,044h,031h,036h,02eh,045h,031h,036h,02eh,044h,031h	; abd5
	defb 036h,02eh,043h,034h,02eh,043h,031h,036h,02eh,044h,031h,036h,02eh,045h,038h,02eh,046h,038h,02eh,022h,000h	; abed

; 50350 Q5$="O4D4.G2.R2.R4."
LINEA_50350:
	defw 0ac1bh,50350	; ac02  la linea siguiente y el numero de esta
	defb 051h,035h,024h,0efh,022h,04fh,034h,044h,034h,02eh,047h,032h,02eh,052h,032h,02eh,052h,034h,02eh,022h,000h	; ac06

; 50360 Q6$="O5D4.R8.R16.C16.O4B16.A16.B16.O5C16.D16.C16.O4B8.R16.O5C16.O4B16.A16.O5C16.O4B16.A16.F16."
LINEA_50360:
	defw 0ac7fh,50360	; ac1b  la linea siguiente y el numero de esta
	defb 051h,036h,024h,0efh,022h,04fh,035h,044h,034h,02eh,052h,038h,02eh,052h,031h,036h,02eh,043h,031h,036h,02eh,04fh,034h,042h	; ac1f
	defb 031h,036h,02eh,041h,031h,036h,02eh,042h,031h,036h,02eh,04fh,035h,043h,031h,036h,02eh,044h,031h,036h,02eh,043h,031h,036h	; ac37
	defb 02eh,04fh,034h,042h,038h,02eh,052h,031h,036h,02eh,04fh,035h,043h,031h,036h,02eh,04fh,034h,042h,031h,036h,02eh,041h,031h	; ac4f
	defb 036h,02eh,04fh,035h,043h,031h,036h,02eh,04fh,034h,042h,031h,036h,02eh,041h,031h,036h,02eh,046h,031h,036h,02eh,022h,000h	; ac67

; 50370 Q7$="R8.O4F16R32F16R32F8.A8.O5C16.O4A16.B16.G16.F8.F16R32F16R32F8.A8.B16.G16.A16.F16."
LINEA_50370:
	defw 0acdah,50370	; ac7f  la linea siguiente y el numero de esta
	defb 051h,037h,024h,0efh,022h,052h,038h,02eh,04fh,034h,046h,031h,036h,052h,033h,032h,046h,031h,036h,052h,033h,032h,046h,038h	; ac83
	defb 02eh,041h,038h,02eh,04fh,035h,043h,031h,036h,02eh,04fh,034h,041h,031h,036h,02eh,042h,031h,036h,02eh,047h,031h,036h,02eh	; ac9b
	defb 046h,038h,02eh,046h,031h,036h,052h,033h,032h,046h,031h,036h,052h,033h,032h,046h,038h,02eh,041h,038h,02eh,042h,031h,036h	; acb3
	defb 02eh,047h,031h,036h,02eh,041h,031h,036h,02eh,046h,031h,036h,02eh,022h,000h	; accb

; 50380 Q8$="O4D8.D16.C16.D4.R8.D16.D16.D8.F8.A16.F16.G16.E16.D8.D16.C16."
LINEA_50380:
	defw 0ad21h,50380	; acda  la linea siguiente y el numero de esta
	defb 051h,038h,024h,0efh,022h,04fh,034h,044h,038h,02eh,044h,031h,036h,02eh,043h,031h,036h,02eh,044h,034h,02eh,052h,038h,02eh	; acde
	defb 044h,031h,036h,02eh,044h,031h,036h,02eh,044h,038h,02eh,046h,038h,02eh,041h,031h,036h,02eh,046h,031h,036h,02eh,047h,031h	; acf6
	defb 036h,02eh,045h,031h,036h,02eh,044h,038h,02eh,044h,031h,036h,02eh,043h,031h,036h,02eh,022h,000h	; ad0e

; 50390 Q9$="O4D4.R8.D16.C16.D8.E16.F16.G2.R16.F16.E16.D16."
LINEA_50390:
	defw 0ad5ah,50390	; ad21  la linea siguiente y el numero de esta
	defb 051h,039h,024h,0efh,022h,04fh,034h,044h,034h,02eh,052h,038h,02eh,044h,031h,036h,02eh,043h,031h,036h,02eh,044h,038h,02eh	; ad25
	defb 045h,031h,036h,02eh,046h,031h,036h,02eh,047h,032h,02eh,052h,031h,036h,02eh,046h,031h,036h,02eh,045h,031h,036h,02eh,044h	; ad3d
	defb 031h,036h,02eh,022h,000h	; ad55

; 50400 QA$="O4C2.R4.O3C4.O4G2."
LINEA_50400:
	defw 0ad77h,50400	; ad5a  la linea siguiente y el numero de esta
	defb 051h,041h,024h,0efh,022h,04fh,034h,043h,032h,02eh,052h,034h,02eh,04fh,033h,043h,034h,02eh,04fh,034h,047h,032h,02eh,022h	; ad5e
	defb 000h	; ad76

; 50410 QB$="O4L16B-2.R16B-A-GFE-D-C8.O3C8."
LINEA_50410:
	defw 0ada0h,50410	; ad77  la linea siguiente y el numero de esta
	defb 051h,042h,024h,0efh,022h,04fh,034h,04ch,031h,036h,042h,02dh,032h,02eh,052h,031h,036h,042h,02dh,041h,02dh,047h,046h,045h	; ad7b
	defb 02dh,044h,02dh,043h,038h,02eh,04fh,033h,043h,038h,02eh,022h,000h	; ad93

; 50420 P2$="s9m1500L32CCCCCCCCCCCCCCCCCCR8L16CCCCCCC8.C8."
LINEA_50420:
	defw 0add8h,50420	; ada0  la linea siguiente y el numero de esta
	defb 050h,032h,024h,0efh,022h,073h,039h,06dh,031h,035h,030h,030h,04ch,033h,032h,043h,043h,043h,043h,043h,043h,043h,043h,043h	; ada4
	defb 043h,043h,043h,043h,043h,043h,043h,043h,043h,052h,038h,04ch,031h,036h,043h,043h,043h,043h,043h,043h,043h,038h,02eh,043h	; adbc
	defb 038h,02eh,022h,000h	; add4

; 50430 S2$="O3v11L16F2.R16FE-DCO2B-A-G8.C8."
LINEA_50430:
	defw 0ae02h,50430	; add8  la linea siguiente y el numero de esta
	defb 053h,032h,024h,0efh,022h,04fh,033h,076h,031h,031h,04ch,031h,036h,046h,032h,02eh,052h,031h,036h,046h,045h,02dh,044h,043h	; addc
	defb 04fh,032h,042h,02dh,041h,02dh,047h,038h,02eh,043h,038h,02eh,022h,000h	; adf4

; 50440 RETURN
LINEA_50440:
	defw 0ae08h,50440	; ae02  la linea siguiente y el numero de esta
	defb 08eh,000h	; ae06

; ----------------------------------------------------------------------
; LOS PITIDOS
; ----------------------------------------------------------------------
; > El largo
; 51000 B0=255:B1=4:B2=4:DEF USR=&HC795:ZZ=USR(0):RETURN
;     C795 usr_pitido: B0 ondas en el altavoz del teclado: B1 y B2, lo que duran la mitad de arriba y la de abajo
LINEA_51000:
	defw 0ae2eh,51000	; ae08  la linea siguiente y el numero de esta
	defb 042h,030h,0efh,00fh,0ffh,03ah,042h,031h,0efh,015h,03ah,042h,032h,0efh,015h,03ah,097h,020h,0ddh,0efh,00ch,095h,0c7h,03ah	; ae0c
	defb 05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08eh,000h	; ae24

; > El corto, al abrir el informe
; 51010 B0=50:B1=4:B2=4:DEF USR=&HC795:ZZ=USR(0):RETURN
;     C795 usr_pitido: B0 ondas en el altavoz del teclado: B1 y B2, lo que duran la mitad de arriba y la de abajo
LINEA_51010:
	defw 0ae54h,51010	; ae2e  la linea siguiente y el numero de esta
	defb 042h,030h,0efh,00fh,032h,03ah,042h,031h,0efh,015h,03ah,042h,032h,0efh,015h,03ah,097h,020h,0ddh,0efh,00ch,095h,0c7h,03ah	; ae32
	defb 05ah,05ah,0efh,0ddh,028h,011h,029h,03ah,08eh,000h	; ae4a

; > Sin musica: prepara el sonido igual
; 52140 SOUND 7,&B011100
LINEA_52140:
	defw 0ae65h,52140	; ae54  la linea siguiente y el numero de esta
	defb 0c4h,020h,018h,02ch,026h,042h,030h,031h,031h,031h,030h,030h,000h	; ae58

; 52150 SOUND 4,20
LINEA_52150:
	defw 0ae70h,52150	; ae65  la linea siguiente y el numero de esta
	defb 0c4h,020h,015h,02ch,00fh,014h,000h	; ae69

; 52160 GOSUB 50300
LINEA_52160:
	defw 0ae7ah,52160	; ae70  la linea siguiente y el numero de esta
	defb 08dh,020h,00eh,07ch,0c4h,000h	; ae74

; 52170 PLAY Q$,S$,P$
LINEA_52170:
	defw 0ae89h,52170	; ae7a  la linea siguiente y el numero de esta
	defb 0c1h,020h,051h,024h,02ch,053h,024h,02ch,050h,024h,000h	; ae7e

; 52180 RETURN
LINEA_52180:
	defw 0ae8fh,52180	; ae89  la linea siguiente y el numero de esta
	defb 08eh,000h	; ae8d

	defw 00000h	; ae8f  no hay mas lineas

; ----------------------------------------------------------------------
; DATOS relleno_basic: Relleno, lo que habia en la memoria al grabar la ROM
;   0xae91..0xc000  (4463 bytes)
; ----------------------------------------------------------------------
DATA_relleno_basic:
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; ae91
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; aea9
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; aec1
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; aed9
	defb 000h,001h,001h,0ffh,0ffh,0ffh,0ffh,000h,000h,001h,081h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; aef1
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; af09
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; af21
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; af39
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; af51
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0feh,0ffh,0feh,0feh,000h,000h,000h,000h,0feh,0feh,0feh,07eh,000h,000h,000h,000h,000h	; af69
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; af81
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; af99
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; afb1
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; afc9
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,001h,001h,0ffh,0ffh,0ffh,0ffh,000h	; afe1
	defb 000h,001h,081h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; aff9
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b011
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b029
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b041
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0feh	; b059
	defb 0ffh,0feh,0feh,000h,000h,000h,000h,0feh,0feh,0feh,07eh,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b071
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b089
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b0a1
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b0b9
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b0d1
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,001h,001h,0ffh,0ffh,0ffh,0ffh,000h,000h,001h,081h,0ffh,0ffh,0ffh,0ffh,0ffh	; b0e9
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b101
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b119
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b131
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b149
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0feh,0ffh,0feh,0feh,000h,000h,000h,000h,0feh	; b161
	defb 0feh,0feh,07eh,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b179
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b191
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b1a9
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b1c1
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,001h	; b1d9
	defb 000h,001h,001h,0ffh,0ffh,0ffh,0ffh,000h,000h,001h,081h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b1f1
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b209
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b221
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b239
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b251
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0feh,0feh,000h,000h,000h,000h,0feh,0feh,0feh,07eh,000h,000h,000h,000h,000h	; b269
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b281
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b299
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b2b1
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b2c9
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,001h,001h,0ffh,0ffh,0ffh,0ffh,000h	; b2e1
	defb 000h,001h,081h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b2f9
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b311
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b329
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b341
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b359
	defb 0ffh,0feh,0feh,000h,000h,000h,000h,0feh,0feh,0feh,07eh,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b371
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b389
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b3a1
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b3b9
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b3d1
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,001h,001h,0ffh,0ffh,0ffh,0ffh,000h,000h,001h,081h,0ffh,0ffh,0ffh,0ffh,0ffh	; b3e9
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b401
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b419
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b431
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b449
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0feh,0feh,000h,000h,000h,000h,0feh	; b461
	defb 0feh,0feh,07eh,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b479
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b491
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b4a9
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b4c1
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b4d9
	defb 000h,001h,001h,0ffh,0ffh,0ffh,0ffh,000h,000h,001h,081h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b4f1
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b509
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b521
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b539
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b551
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0feh,0feh,000h,000h,000h,000h,0feh,0feh,0feh,07eh,000h,000h,000h,000h,000h	; b569
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b581
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b599
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b5b1
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b5c9
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,001h,001h,0ffh,0ffh,0ffh,0ffh,000h	; b5e1
	defb 000h,001h,081h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b5f9
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b611
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b629
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b641
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b659
	defb 0ffh,0feh,0feh,000h,000h,000h,000h,0feh,0feh,0feh,07eh,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b671
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b689
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b6a1
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b6b9
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b6d1
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,001h,000h,001h,001h,0ffh,0ffh,0ffh,0ffh,000h,001h,001h,081h,0ffh,0ffh,0ffh,0ffh,0ffh	; b6e9
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b701
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b719
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b731
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b749
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0feh,0feh,000h,000h,000h,000h,0feh	; b761
	defb 0feh,0feh,07eh,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b779
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b791
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b7a9
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b7c1
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b7d9
	defb 000h,001h,001h,0ffh,0ffh,0ffh,0ffh,000h,000h,001h,081h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b7f1
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b809
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b821
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b839
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b851
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0feh,0feh,000h,000h,000h,000h,0feh,0feh,0feh,07eh,000h,000h,000h,000h,000h	; b869
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b881
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b899
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b8b1
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b8c9
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,001h,001h,0ffh,0ffh,0ffh,0ffh,000h	; b8e1
	defb 000h,001h,081h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b8f9
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b911
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b929
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b941
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; b959
	defb 0ffh,0feh,0feh,000h,000h,000h,000h,0feh,0feh,0feh,07eh,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b971
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b989
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b9a1
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b9b9
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; b9d1
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,001h,000h,001h,001h,0ffh,0ffh,0ffh,0ffh,000h,000h,001h,081h,0ffh,0ffh,0ffh,0ffh,0ffh	; b9e9
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; ba01
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; ba19
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; ba31
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; ba49
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0feh,0feh,000h,000h,000h,000h,0feh	; ba61
	defb 0feh,0feh,07eh,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; ba79
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; ba91
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; baa9
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; bac1
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; bad9
	defb 000h,001h,001h,0ffh,0ffh,0ffh,0ffh,000h,000h,001h,081h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; baf1
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; bb09
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; bb21
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; bb39
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; bb51
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0feh,0ffh,0feh,0feh,000h,000h,000h,000h,0feh,0feh,0feh,07eh,000h,000h,000h,000h,000h	; bb69
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; bb81
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; bb99
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; bbb1
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; bbc9
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,001h,001h,0ffh,0ffh,0ffh,0ffh,000h	; bbe1
	defb 000h,001h,081h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; bbf9
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; bc11
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; bc29
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; bc41
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; bc59
	defb 0ffh,0feh,0feh,000h,000h,000h,000h,0feh,0feh,0feh,07eh,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; bc71
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; bc89
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; bca1
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; bcb9
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; bcd1
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,001h,000h,001h,001h,0ffh,0ffh,0ffh,0ffh,000h,000h,001h,081h,0ffh,0ffh,0ffh,0ffh,0ffh	; bce9
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; bd01
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; bd19
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; bd31
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; bd49
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0feh,0feh,000h,000h,000h,000h,0feh	; bd61
	defb 0feh,0feh,07eh,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; bd79
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; bd91
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; bda9
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; bdc1
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; bdd9
	defb 000h,001h,001h,0ffh,0ffh,0ffh,0ffh,000h,000h,001h,081h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; bdf1
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; be09
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; be21
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; be39
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; be51
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0feh,0ffh,0feh,0feh,000h,000h,000h,000h,0feh,0feh,0feh,07eh,000h,000h,000h,000h,000h	; be69
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; be81
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; be99
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; beb1
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; bec9
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,001h,001h,0ffh,0ffh,0ffh,0ffh,000h	; bee1
	defb 000h,001h,081h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; bef9
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; bf11
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; bf29
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; bf41
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh	; bf59
	defb 0ffh,0feh,0feh,000h,000h,000h,000h,0feh,0feh,0feh,07eh,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; bf71
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; bf89
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; bfa1
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; bfb9
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h	; bfd1
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,001h,000h,001h,001h,0ffh,0ffh,0ffh,0ffh,000h,001h,001h,081h,0ffh,0ffh,0ffh,0ffh	; bfe9
