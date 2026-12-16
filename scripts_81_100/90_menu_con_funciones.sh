#!/bin/bash

# Funciones de cada opción del menú
ver_fecha() {
    date
}

ver_disco() {
    df -h
}

ver_usuarios() {
    who
}

# Bucle repetitivo del menú
while true; do
    echo ""
    echo "1) Fecha"
    echo "2) Espacio en disco"
    echo "3) Usuarios conectados"
    echo "0) Salir"
    read -p "Elige una opción: " op

    case "$op" in
        1) ver_fecha ;;
        2) ver_disco ;;
        3) ver_usuarios ;;
        0) break ;;
        *) echo "Opción no válida" ;;
    esac
done
