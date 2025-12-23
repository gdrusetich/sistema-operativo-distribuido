CONFIG="query.config"
# Ahora incluye las 4 queries
NOMBRES=("AGING_1" "AGING_2" "AGING_3" "AGING_4")
INSTANCIAS=25 # 25 ciclos * 4 queries/ciclo = 100 queries
TIEMPO_ENTRE_CICLOS="0.200" # 200,000 microsegundos = 0.200 segundos

echo ">>> LANZAMIENTO CONTROLADO EN 5 SEGUNDOS."
echo ">>> Intervalo: ${TIEMPO_ENTRE_CICLOS}s entre ráfagas de 4 queries."

for ((i=1; i<=INSTANCIAS; i++)); do
    echo "------ ITERACIÓN $i / 25 ------"
    
    # Ráfaga de 4 queries lanzadas casi al mismo tiempo
    for NOMBRE in "${NOMBRES[@]}"; do
        # Ajusta la prioridad si es necesario, aquí usamos 20
        nice -n 20 ./bin/query_control "$CONFIG" "$NOMBRE" 20 & 
    done
    
    # Espera 200 milisegundos (0.200 segundos) para regular el ritmo (4 queries * 25 ciclos = 100 queries)
    sleep "$TIEMPO_ENTRE_CICLOS"
done

echo ">>> Todas las 100 queries fueron lanzadas."