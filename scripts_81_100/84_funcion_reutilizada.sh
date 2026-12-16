#!/bin/bash

# Comprueba si existe la ruta y de qué tipo es
comprobar_fichero() {
    local ruta="$1"

    if [ ! -e "$ruta" ]; then
        echo "$ruta: no existe"
    elif [ -f "$ruta" ]; then
        echo "$ruta: es un fichero regular"
    elif [ -d "$ruta" ]; then
        echo "$ruta: es un directorio"
    else
        echo "$ruta: existe pero es de otro tipo"
    fi
}

comprobar_fichero "/etc/passwd"
comprobar_fichero "/tmp"
comprobar_fichero "/tmp/no_existe_12345"
