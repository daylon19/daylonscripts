#!/bin/bash
for f in *; do
    if [ -f "$f" ]; then
        # stat -c%s obtiene el tamaño en bytes del fichero
        tamano=$(stat -c%s "$f")
        echo "$f ocupa $tamano bytes"
    fi
done