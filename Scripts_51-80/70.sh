#!/bin/bash
if [ $# -eq 0 ]; then
    echo "No has introducido ningún parámetro."
    exit 1
fi

for param in "$@"; do
    if [ -e "$param" ]; then
        echo "'$param' es un archivo o directorio existente."
    else
        echo "'$param' NO existe."
    fi
done