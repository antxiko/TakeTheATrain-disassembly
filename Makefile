# Take the A Train (Artdink / Pony Canyon, MSX2) - desensamblado
#
# El orden de las cosas: trazar el flujo -> generar el listado -> comprobar que vuelve a dar la ROM byte a byte ->
# las comprobaciones que el reensamblado NO cubre.
#
# MegaROM ASCII de 16 KB, 128 KB, 8 bancos, con 8 KB de RAM con pila. El juego es un programa en BASIC (banco 1) y codigo maquina que
# se copia a la RAM al arrancar; por eso cada banco va partido en trozos, cada uno con el org de donde corre (tools/cartucho.py).
#
# La ROM no se distribuye. Hace falta en la raiz como atrain.rom, y `make comprueba` verifica el sha256.

export PYTHONUTF8 := 1
ROM      := atrain.rom
SHA      := 84273badc70f6811fa2a322c65a80e1d9237015f47cd3df056fe2519e35bbe6b
WORK     := work

all: listado verify sanity test

$(ROM):
	@echo "=================================================================="
	@echo " Falta $(ROM), y este repositorio NO lo distribuye."
	@echo ""
	@echo " Es Take the A Train (Artdink / Pony Canyon) para MSX2,"
	@echo " 131072 bytes exactos. Ponlo aqui con ese nombre. Para comprobar"
	@echo " que es el mismo:"
	@echo "     sha256sum $(ROM)"
	@echo "     $(SHA)"
	@echo "=================================================================="
	@false

comprueba: $(ROM)
	@echo "$(SHA)  $(ROM)" | sha256sum -c -

$(WORK)/b00.bin: $(ROM)
	@mkdir -p $(WORK)
	python3 tools/cartucho.py parte $(ROM) $(WORK)

# El trazado de todos los trozos (y las llamadas que pasan de uno a otro).
trace: $(WORK)/b00.bin
	python3 tools/bancos.py

# Los ocho listados, y el programa en BASIC aparte, como texto. Dos pasadas: los comentarios automaticos leen el listado.
listado: trace
	@python3 tools/anota.py --escribe > $(WORK)/anota.log
	@python3 tools/monta.py listado > $(WORK)/monta.log
	@python3 tools/anota.py --escribe > $(WORK)/anota.log
	@python3 tools/monta.py listado
	@python3 tools/basico.py bas src/atrain.bas

# La prueba que decide si el desensamblado es fiable: cada trozo reensambla a sus bytes, y todos seguidos dan la ROM.
verify: $(WORK)/b00.bin
	@python3 tools/monta.py verifica
	@echo "$(SHA)  $(WORK)/reensamblada.bin" | sha256sum -c -

# Lo que el reensamblado NO puede cazar: que el trazado se haya quedado viejo frente a lo declarado, que una nota no caiga en su
# sitio y que quede algun byte sin explicar.
sanity: $(WORK)/b00.bin
	@python3 tools/bancos.py > $(WORK)/bancos.txt
	@cat $(WORK)/bancos.txt
	@python3 tools/mano.py
	@echo "== ni un byte sin explicar =="
	@python3 tools/presupuesto.py > $(WORK)/presupuesto.txt; r=$$?; tail -1 $(WORK)/presupuesto.txt; exit $$r

densidad:
	@python3 tools/densidad.py

# Las pruebas rapidas (listado) y las lentas (el cartucho ejecutado; piden gcc, PIL, numpy y la BIOS de un MSX2).
PYIMG ?= /c/Users/Antxiko/AppData/Local/Programs/Python/Python313/python.exe
test:
	@python3 -m unittest tests.test_listado -v
	@$(PYIMG) -m unittest tests.test_juego -v

.PHONY: all comprueba trace listado verify sanity densidad test clean

clean:
	rm -f $(WORK)/*.trace.json $(WORK)/*.blocks $(WORK)/v_*.* $(WORK)/t_*.asm $(WORK)/reensamblada.bin

# La web: docs/ con Jekyll.
JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
web:
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	rm -rf $(WORK)/_site
	$(JEKYLL) build -s docs -d $(WORK)/_site
	python3 tools/check_enlaces.py $(WORK)/_site

.PHONY: web
