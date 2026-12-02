#!/bin/bash
read -p "Fichero a leer: " archivo

if [ ! -f "$archivo" ]; then
    echo "El archivo no existe."
    exit 1
fi

linea=1
while read -r contenido; do
    echo "$linea: $contenido"
    linea=$((linea + 1))
done < "$archivo"