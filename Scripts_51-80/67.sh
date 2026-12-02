#!/bin/bash
read -p "Introduce N: " N

i=1
suma=0

while [ $i -le $N ]; do
    suma=$((suma + i))
    i=$((i + 1))
done

echo "La suma de 1 a $N es: $suma"