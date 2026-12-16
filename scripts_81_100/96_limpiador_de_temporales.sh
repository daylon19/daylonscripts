#!/bin/bash

if [ -z "$1" ] || [ ! -d "$1" ]; then
    echo "Uso: $0 <ruta>"
    exit 1
fi

ruta="$1"

# Busca ficheros temporales *.tmp y *~
archivos=$(find "$ruta" -type f \( -name "*.tmp" -o -name "*~" \))

if [ -z "$archivos" ]; then
    echo "No se encontraron ficheros temporales."
    exit 0
fi

cantidad=$(echo "$archivos" | wc -l)
tamano=$(echo "$archivos" | xargs du -ch 2>/dev/null | tail -n 1 | cut -f1)

echo "Ficheros encontrados: $cantidad"
echo "Espacio ocupado: $tamano"
read -p "¿Borrar estos ficheros? (s/n): " resp

# Borra solo si confirma con s
if [ "$resp" = "s" ]; then
    echo "$archivos" | xargs rm -f
    echo "Ficheros borrados."
else
    echo "Operación cancelada."
fi
