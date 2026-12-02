#!/bin/bash
read -p "Introduce una sola letra: " letra

# Verificamos la longitud de la cadena usando ${#letra}
if [ ${#letra} -ne 1 ]; then
    echo "Error: Debes introducir EXACTAMENTE una letra."
    exit 1
fi

case $letra in
    [aeiouAEIOU]) echo "Es una vocal" ;;
    [a-zA-Z]) echo "Es una consonante" ;;
    *) echo "No es una letra válida" ;;
esac