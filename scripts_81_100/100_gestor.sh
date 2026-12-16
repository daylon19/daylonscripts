#!/bin/bash

# 1) Busca un fichero en el sistema y cuenta sus vocales
buscar_vocales() {
    read -p "Nombre del fichero: " nombre
    ruta=$(find / -name "$nombre" -type f 2>/dev/null | head -n 1)

    if [ -z "$ruta" ]; then
        echo "No se encontró el fichero."
        return
    fi

    echo "Fichero: $ruta"
    total_vocales=$(grep -oi '[aeiouáéíóú]' "$ruta" | wc -l)
    echo "Vocales: $total_vocales"
}

# 2) Crea un fichero con nombre y tamaño (con valores por defecto)
crear_fichero() {
    read -p "Nombre [nuevo.txt]: " nombre
    read -p "Tamaño [1K]: " tamano

    nombre="${nombre:-nuevo.txt}"
    tamano="${tamano:-1K}"

    truncate -s "$tamano" "$nombre"
    echo "Creado $nombre ($tamano)"
}

# 3) Lista de la compra sin duplicados y con contador
lista_compra() {
    declare -A productos
    local item=""

    echo "Escribe productos ('fin' para terminar):"
    while true; do
        read -p "> " item
        [ "$item" = "fin" ] && break
        [ -z "$item" ] && continue

        # Evita añadir productos repetidos
        if [ -n "${productos[$item]}" ]; then
            echo "Ya está en la lista."
        else
            productos["$item"]=1
        fi
    done

    echo "Total de elementos: ${#productos[@]}"
    for p in "${!productos[@]}"; do
        echo "- $p"
    done
}

# Menú principal
while true; do
    echo ""
    echo "1) Buscar fichero y contar vocales"
    echo "2) Crear fichero con tamaño"
    echo "3) Lista de la compra"
    echo "0) Salir"
    read -p "Opción: " op

    case "$op" in
        1) buscar_vocales ;;
        2) crear_fichero ;;
        3) lista_compra ;;
        0) break ;;
        *) echo "Opción no válida" ;;
    esac
done
