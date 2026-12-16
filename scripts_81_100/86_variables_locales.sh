#!/bin/bash

# Variable global
var="global"

prueba() {
    # Variable local solo visible dentro de la función
    local var="local"
    echo "Dentro de la función: var = $var"
}

echo "Antes de la llamada: var = $var"
prueba
echo "Después de la llamada: var = $var"
