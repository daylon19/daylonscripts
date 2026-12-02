#!/bin/bash
for f in *.txt; do
    # Comprobamos que el fichero exista por si no hay ningún .txt
    if [ -f "$f" ]; then
        mv "$f" "bak_$f"
        echo "Renombrado: $f -> bak_$f"
    fi
done