#!/bin/bash
echo "Iniciando monitorización..." > monitor.log

for i in 1 2 3; do
    hora=$(date +"%H:%M:%S")
    carga=$(uptime)
    echo "[$hora] $carga" >> monitor.log
    sleep 5
done

echo "=== RESULTADO DE MONITOR.LOG ==="
cat monitor.log