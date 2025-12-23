#!/bin/bash

# Configuración
CONFIG="query.config"
QUERIES_WRITE=("WRITE_1" "WRITE_2" "WRITE_3" "WRITE_4")
QUERIES_READ=("READ_1" "READ_2" "READ_3" "READ_4")
INSTANCIAS_READ=25 # 25 ciclos * 4 queries/ciclo = 100 lecturas
TIEMPO_ENTRE_CICLOS="0.200"

echo ">>> INICIANDO FASE 1: ESCRITURA CONTROLADA (SECUENCIAL)"

for NOMBRE in "${QUERIES_WRITE[@]}"; do
    echo "Lanzando $NOMBRE..."
    # Ejecuta y espera a que termine el proceso antes de seguir
    ./bin/query_control "$CONFIG" "$NOMBRE" 20
    echo "Esperando 3 segundos para asegurar el COMMIT en Storage..."
    sleep 3
done

echo ">>>"
echo ">>> FASE 1 COMPLETADA. ESPERANDO 2 SEGUNDOS EXTRAS PARA ESTABILIZAR..."
sleep 2
echo ">>>"

echo ">>> INICIANDO FASE 2: LECTURA MASIVA (100 QUERIES EN RÁFAGAS)"
echo ">>> Intervalo: ${TIEMPO_ENTRE_CICLOS}s entre ráfagas de 4 queries."

for ((i=1; i<=INSTANCIAS_READ; i++)); do
    echo "------ ITERACIÓN $i / $INSTANCIAS_READ ------"
    
    # Ráfaga de 4 queries de lectura lanzadas casi en simultáneo
    for NOMBRE in "${QUERIES_READ[@]}"; do
        nice -n 20 ./bin/query_control "$CONFIG" "$NOMBRE" 20 & 
    done
    
    # Pausa para regular el tráfico hacia los Workers
    sleep "$TIEMPO_ENTRE_CICLOS"
done

# Espera a que todas las lecturas en segundo plano finalicen
wait 

echo ">>>"
echo ">>> [ÉXITO] Todas las escrituras y las 100 lecturas han sido procesadas."