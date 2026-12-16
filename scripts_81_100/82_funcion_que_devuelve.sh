#!/bin/bash

# Suma dos números y devuelve el resultado por salida estándar
suma() {
    local total=$(( $1 + $2 ))
    echo "$total"
}

# Captura lo que imprime la función
resultado=$(suma 4 7)
echo "La suma es: $resultado"
