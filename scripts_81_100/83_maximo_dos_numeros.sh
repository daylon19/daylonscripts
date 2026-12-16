#!/bin/bash

# Muestra el mayor de dos números
maximo() {
    if [ "$1" -ge "$2" ]; then
        echo "El mayor es: $1"
    else
        echo "El mayor es: $2"
    fi
}

# Devuelve 0 si es par y 1 si es impar
es_par() {
    if [ $(( $1 % 2 )) -eq 0 ]; then
        return 0
    else
        return 1
    fi
}

maximo 10 25

# Comprueba el código de salida de es_par
es_par 8
if [ $? -eq 0 ]; then
    echo "8 es par"
else
    echo "8 es impar"
fi
