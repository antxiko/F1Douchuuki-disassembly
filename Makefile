# F1 Douchuuki (Namcot, 1990, MSX2) - desensamblado
#
# El orden de las cosas: trazar el flujo -> generar el listado -> comprobar que vuelve a dar el disquete byte a byte ->
# las comprobaciones que el reensamblado NO cubre.
#
# Disquete de 720 KB sin ficheros. tools/cartucho.py dice que sectores forman cada modulo y donde corre o se lee.
#
# El disquete no se distribuye. Hace falta en la raiz como f1douchuuki.dsk, y `make comprueba` verifica el sha256.

ROM      = f1douchuuki.dsk
SHA      = a25d19f80816ab433e95b9788c4c634995a80ba806549d7960c0781d66a25c0c
SRC      = src
WORK     = work
TITULO   = F1 Douchuuki - Namcot (1990) - MSX2 - disquete
BANCOS   = $(shell python3 tools/cartucho.py bancos)

all: listado verify sanity test

$(ROM):
	@echo " Falta $(ROM), y este repositorio NO lo distribuye."
	@echo " Es F1 Douchuuki (Namcot, 1990) para MSX2, 737280 bytes exactos."
	@echo " Ponlo aqui con ese nombre. Para comprobar que es el mismo:"
	@echo "     sha256sum $(ROM)"
	@echo "     $(SHA)"
	@false

comprueba: $(ROM)
	@echo "$(SHA)  $(ROM)" | sha256sum -c -

$(WORK)/b00.bin: $(ROM)
	python3 tools/cartucho.py parte

# El trazado de los modulos (y las llamadas de uno a otro).
trace: $(WORK)/b00.bin
	python3 tools/bancos.py

listado: trace
	@for b in $(BANCOS); do \
	  python3 tools/mkasm.py $(WORK)/b$$b.bin `python3 tools/cartucho.py org $$b` \
	        $(WORK)/b$$b.trace.json $(SRC)/b$$b.notes $(WORK)/msx.sym $(SRC)/f1douchuuki_b$$b.asm \
	        "$(TITULO) - $$b: `python3 tools/cartucho.py nombre $$b`" || exit 1; \
	done

# La prueba que decide si el desensamblado es fiable: cada modulo reensambla a sus bytes, y todos juntos, con los
# sectores de relleno, dan el disquete entero.
verify: $(WORK)/b00.bin
	@for b in $(BANCOS); do \
	  sh tools/verify_build.sh $(SRC)/f1douchuuki_b$$b.asm $(WORK)/b$$b.bin \
	     `python3 tools/cartucho.py org $$b` $(WORK)/b$$b.out.bin || exit 1; \
	done
	@python3 tools/cartucho.py junta $(WORK)/reensamblado.dsk
	@echo "$(SHA)  $(WORK)/reensamblado.dsk" | sha256sum -c -

# Lo que el reensamblado NO puede cazar: que el trazado se haya quedado viejo frente a lo declarado
# (src/bNN.entries, tools/cartucho.py), y que quede algun byte sin explicar.
sanity: $(WORK)/b00.bin
	@python3 tools/bancos.py > $(WORK)/bancos.txt
	@cat $(WORK)/bancos.txt
	@echo "== ni un byte sin explicar =="
	@python3 tools/presupuesto.py | tail -1

densidad:
	@for b in $(BANCOS); do \
	  echo "-- b$$b"; python3 tools/densidad.py $(SRC)/f1douchuuki_b$$b.asm | tail -2; \
	done

test:
	@echo "=================================================================="
	@echo " Tests"
	@echo "=================================================================="
	@python3 -m unittest discover -s tests -v

# ---------------------------------------------------------------------------
# La web: las paginas en markdown las escribe tools/paginas_web.py desde los datos; GitHub Pages las convierte con Jekyll
# (tools/jekyll.py escribe su configuracion y plantillas); la portada la monta make_web.py.
# Necesitan PIL, numpy y lameenc: el python de Programs.
# ---------------------------------------------------------------------------
PYIMG ?= /c/Users/Antxiko/AppData/Local/Programs/Python/Python313/python.exe
mapas: $(ROM)
	mkdir -p $(WORK)/map
	$(PYIMG) tools/mapas.py $(WORK)/map

imagenes: $(ROM)
	$(PYIMG) tools/imagenes.py docs/imagenes

gif: $(ROM)
	$(PYIMG) tools/escenas.py docs/imagenes

musica: $(ROM)
	$(PYIMG) tools/sonidos.py docs/audio

JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
web:
	$(PYIMG) tools/paginas_web.py paginas
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	rm -rf $(WORK)/_site
	$(JEKYLL) build -s docs -d $(WORK)/_site
	python3 tools/check_enlaces.py $(WORK)/_site

.PHONY: mapas all comprueba trace listado verify sanity densidad test clean imagenes gif musica web

clean:
	rm -f $(WORK)/b*.trace.json $(WORK)/b*.blocks $(WORK)/b*.out.bin $(WORK)/reensamblado.dsk

