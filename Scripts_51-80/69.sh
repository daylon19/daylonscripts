#!/bin/bash
opcion=-1

while [ $opcion -ne 0 ]; do
    echo ""
    echo "--- MENÚ ---"
    echo "1) Fecha"
    echo "2) Usuarios conectados"
    echo "3) Directorio actual"
    echo "0) Salir"
    read -p "Opción: " opcion

    case $opcion in
        1) date ;;
        2) who ;;
        3) pwd ;;
        0) echo "Saliendo..." ;;
        *) echo "Opción incorrecta" ;;
    esac
done