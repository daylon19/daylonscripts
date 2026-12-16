#!/bin/bash

if [ -z "$1" ] || [ ! -d "$1" ] || [ -z "$2" ]; then
    echo "Uso: $0 <carpeta_logs> <tamano_max_kb>"
    exit 1
fi

carpeta="$1"
max_kb="$2"
antiguos="$carpeta/antiguos"
fecha=$(date "+%Y-%m-%d_%H%M%S")

# Recorre los .log y rota los que superen el tamaño máximo
for log in "$carpeta"/*.log; do
    [ -e "$log" ] || continue
    tam_kb=$(du -k "$log" | cut -f1)

    if [ "$tam_kb" -gt "$max_kb" ]; then
        mkdir -p "$antiguos"
        base=$(basename "$log")
        tar -czf "$antiguos/${base}_${fecha}.tar.gz" -C "$carpeta" "$base"
        : > "$log"
        echo "Rotado: $base"
    fi
done
