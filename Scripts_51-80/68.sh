#!/bin/bash
clave=""
intentos=0

until [ "$clave" = "secreto" ]; do
    read -sp "Introduce la contraseña: " clave
    echo ""
    intentos=$((intentos + 1))
done

echo "¡Correcto! Entraste tras $intentos intento/s."