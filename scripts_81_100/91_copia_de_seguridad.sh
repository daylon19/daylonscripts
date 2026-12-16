#!/bin/bash

# Comprueba que se pasa una carpeta válida
if [ -z "$1" ] || [ ! -d "$1" ]; then
    echo "Uso: $0 <carpeta>"
    exit 1
fi

origen="$1"
nombre=$(basename "$origen")
fecha=$(date "+%Y-%m-%d")
destino="$HOME/backups"

# Crea la carpeta de backups si no existe
mkdir -p "$destino"

# Comprime la carpeta con la fecha
tar -czf "$destino/${nombre}_${fecha}.tar.gz" -C "$(dirname "$origen")" "$nombre"

# Borra backups con más de 7 días
find "$destino" -name "*.tar.gz" -type f -mtime +7 -delete
