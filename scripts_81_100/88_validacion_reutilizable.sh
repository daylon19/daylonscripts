#!/bin/bash

# Comprueba con regex si el valor es un número entero
validar_numero() {
    if [[ "$1" =~ ^-?[0-9]+$ ]]; then
        return 0
    else
        return 1
    fi
}

read -p "Primer número: " a
read -p "Segundo número: " b

# Valida ambos números antes de sumar
if ! validar_numero "$a" || ! validar_numero "$b"; then
    echo "Error: ambos valores deben ser números enteros."
    exit 1
fi

echo "Suma: $(( a + b ))"
