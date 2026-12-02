#!/bin/bash
suma=0

echo "Introduce números (negativos se ignoran, 0 termina):"

while true; do
    read -p "Número: " num
    
    if [ $num -eq 0 ]; then
        break
    fi
    
    if [ $num -lt 0 ]; then
        continue
    fi
    
    suma=$((suma + num))
done

echo "La suma total de los números positivos es: $suma"