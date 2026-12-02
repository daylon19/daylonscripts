#!/bin/bash
read -p "Primer número: " n1
read -p "Segundo número: " n2
read -p "Operación (+, -, x, /): " op

case $op in
    +) echo "Resultado: $((n1 + n2))" ;;
    -) echo "Resultado: $((n1 - n2))" ;;
    x) echo "Resultado: $((n1 * n2))" ;;
    /) 
        if [ $n2 -eq 0 ]; then
            echo "Error: No se puede dividir entre cero."
        else
            echo "Resultado: $((n1 / n2))"
        fi
        ;;
    *) echo "Operación no válida." ;;
esac