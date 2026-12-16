#!/bin/bash

# Dibuja una línea separadora
linea() {
    echo "----------------------------------------"
}

# Muestra un texto enmarcado entre líneas
cabecera() {
    linea
    echo "$1"
    linea
}
