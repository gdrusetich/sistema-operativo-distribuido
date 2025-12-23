# Makefile General

.PHONY: all clean storage master worker query_control

# Lista de todos tus módulos
MODULES = storage master worker query_control

all: $(MODULES)

# Regla para compilar cada módulo entrando a su respectiva carpeta
storage:
	$(MAKE) -C ./storage

master:
	$(MAKE) -C ./master

worker:
	$(MAKE) -C ./worker

query_control:
	$(MAKE) -C ./query_control

# Regla de limpieza: ejecuta 'make clean' en cada subcarpeta
clean:
	for dir in $(MODULES); do \
		$(MAKE) -C $$dir clean; \
	done
	@echo ">>> Limpieza de binarios completada."

# Ayuda visual para saber qué se compiló
help:
	@echo "Uso: make [all|clean|storage|master|worker|query_control]"