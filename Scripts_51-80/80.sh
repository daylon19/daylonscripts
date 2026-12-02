#!/bin/bash
read -p "Introduce la altura: " N

for i in $(seq 1 $N); do
    # Calculamos la cantidad de espacios y asteriscos
    espacios=$((N - i))
    asteriscos=$((2 * i - 1))

    # printf ayuda a repetir el carácter las veces exactas
    printf "%${espacios}s" ""
    printf '%.0s*' $(seq 1 $asteriscos)
    echo ""
done