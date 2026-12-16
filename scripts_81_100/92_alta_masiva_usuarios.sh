#!/bin/bash

# Comprueba que se ejecuta como root
if [ "$EUID" -ne 0 ]; then
    echo "Ejecuta este script como root."
    exit 1
fi

# Comprueba que existe el fichero de entrada
if [ -z "$1" ] || [ ! -f "$1" ]; then
    echo "Uso: $0 <fichero_usuarios>"
    exit 1
fi

creados=0
omitidos=0

# Lee líneas con formato usuario:grupo
while IFS=: read -r usuario grupo; do
    [ -z "$usuario" ] && continue

    # Si el usuario ya existe, lo omite
    if id "$usuario" &>/dev/null; then
        echo "Omitiendo $usuario (ya existe)"
        omitidos=$(( omitidos + 1 ))
        continue
    fi

    # Crea el grupo si no existe
    if [ -n "$grupo" ] && ! getent group "$grupo" &>/dev/null; then
        groupadd "$grupo"
    fi

    # Crea el usuario en su grupo
    if [ -n "$grupo" ]; then
        useradd -m -g "$grupo" "$usuario"
    else
        useradd -m "$usuario"
    fi

    echo "Creado $usuario"
    creados=$(( creados + 1 ))
done < "$1"

echo "Resumen -> Creados: $creados | Omitidos: $omitidos"
