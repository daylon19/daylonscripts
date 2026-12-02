#!/bin/bash
creados=0

for i in 1 2 3 4 5 6 7 8 9 10; do
    # Formateamos el número con 2 dígitos (01, 02, etc.)
    num=$(printf "%02d" $i)
    nombre="fich${num}.txt"
    touch "$nombre"
    
    if [ -f "$nombre" ]; then
        creados=$((creados + 1))
    fi
done

echo "Se han creado con éxito $creados ficheros."