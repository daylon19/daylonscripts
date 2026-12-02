#!/bin/bash
# Generamos número entre 1 y 100 usando el resto de dividir por 100
secreto=$(( (RANDOM % 100) + 1 ))
intento=-1

echo "¡He pensado un número del 1 al 100! Adivínalo."

while [ $intento -ne $secreto ]; do
    read -p "Tu número: " intento
    if [ $intento -lt $secreto ]; then
        echo "El número buscado es MAYOR."
    elif [ $intento -gt $secreto ]; then
        echo "El número buscado es MENOR."
    fi
done

echo "¡Enhorabuena! Has adivinado el número."