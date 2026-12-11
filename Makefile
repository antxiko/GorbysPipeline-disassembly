# Gorby no Pipeline Daisakusen (Compile, 1991, MSX2, disquete de 720 KB) - desensamblado
#
# El orden de las cosas: sacar los modulos del disco (tools/disco.py, tools/extrae.py) -> trazar el flujo de
# todos a la vez (tools/modulos.py) -> generar el listado de cada modulo -> comprobar que cada uno vuelve a dar
# sus bytes y que con ellos sale el disco entero (tools/rehace_dsk.py, sha1).
#
# El disco no tiene ficheros: el arranque (sector 0) lee el programa residente (sectores 1408-1438; con datos 1408-1423) en 0x0100,
# y el programa lee bloques de 32 sectores (16 KB) en 0x8000; los de codigo se ejecutan en 0x4000.
#
# El disco no se distribuye. Hace falta en la raiz como gorby.dsk; `make comprueba` verifica el sha1.

DSK      = gorby.dsk
SHA1     = b42d7acbf3c7b563eb4b56ab314d59e81438fe83
SRC      = src
WORK     = work
TITULO   = Gorby no Pipeline Daisakusen - Compile (1991) - MSX2 - disquete de 720 KB
PY      ?= python3
JEKYLL  ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
PYIMG   ?= C:/Users/Antxiko/AppData/Local/Programs/Python/Python313/python.exe
MODULOS := $(shell $(PY) -c "import sys; sys.path.insert(0,'tools'); import disco; print(' '.join(disco.ORDEN))")

all: listado verify test

$(DSK):
	@echo "=================================================================="
	@echo " Falta $(DSK), y este repositorio NO lo distribuye."
	@echo " Es Gorby no Pipeline Daisakusen (Compile, 1991) para MSX2, el disco de 737280 bytes."
	@echo " Ponlo aqui con ese nombre. Para comprobar que es el mismo:"
	@echo "     sha1sum $(DSK)"
	@echo "     $(SHA1)"
	@echo "=================================================================="
	@false

comprueba: $(DSK)
	@echo "$(SHA1)  $(DSK)" | sha1sum -c -

$(WORK)/prog.bin: $(DSK) tools/disco.py
	$(PY) tools/extrae.py

trace: $(WORK)/prog.bin
	$(PY) tools/modulos.py

listado: trace
	@for m in $(MODULOS); do \
	  if [ -f $(SRC)/$$m.notes ]; then n=$(SRC)/$$m.notes; else n=$(SRC)/$$m.mano; fi; \
	  [ -f $$n ] || touch $$n; \
	  $(PY) tools/mkasm.py $(WORK)/$$m.bin `$(PY) -c "import sys; sys.path.insert(0,'tools'); import disco; print(hex(disco.MODULOS['$$m'][2]))"` \
	        $(WORK)/$$m.trace.json $$n tools/msx.sym $(SRC)/gorby_$$m.asm "$(TITULO) - modulo $$m" || exit 1; \
	done

# La prueba que decide si el desensamblado es fiable: cada modulo reensambla a sus bytes, y con ellos y el
# relleno del formateo sale el disco entero.
verify: $(WORK)/prog.bin
	@for m in $(MODULOS); do \
	  sh tools/verify_build.sh $(SRC)/gorby_$$m.asm $(WORK)/$$m.bin \
	     `$(PY) -c "import sys; sys.path.insert(0,'tools'); import disco; print(hex(disco.MODULOS['$$m'][2]))"` $(WORK)/$$m.out.bin > $(WORK)/verify_$$m.txt || { cat $(WORK)/verify_$$m.txt; exit 1; }; \
	done
	@echo "los $(words $(MODULOS)) modulos reensamblan a sus bytes"
	@$(PY) tools/rehace_dsk.py

densidad:
	@for m in $(MODULOS); do echo "-- $$m"; $(PY) tools/densidad.py $(SRC)/gorby_$$m.asm | tail -2; done

test:
	@$(PY) -m unittest discover -s tests -v

# La web: las plantillas de Jekyll, las dos portadas y los enlaces, comprobados sobre el sitio construido
web:
	$(PYIMG) tools/jekyll.py docs
	$(PYIMG) tools/make_web.py docs/imagenes docs/index.html en
	$(PYIMG) tools/make_web.py docs/imagenes docs/es/index.html es
	rm -rf $(WORK)/_site
	$(JEKYLL) build -s docs -d $(WORK)/_site
	$(PYIMG) tools/check_enlaces.py $(WORK)/_site

.PHONY: all comprueba trace listado verify densidad test web
