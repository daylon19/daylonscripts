#!/bin/bash
# Se envía 1 paquete (-c 1) en silencio (-q) a Google DNS
ping -c 1 -q 8.8.8.8 > /dev/null 2>&1
resultado=$?

if [ $resultado -eq 0 ]; then
    echo "¡Hay conexión a Internet!"
else
    echo "No hay conexión a Internet."
fi