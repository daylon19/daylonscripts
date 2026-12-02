#!/bin/bash
# Compruebo si el UID del usuario que ejecuta el script es distinto de 0 (root)
if [ $EUID -ne 0 ]; then
    echo "Error: Este script necesita privilegios de root."
    exit 1
fi

echo "¡Eres root! Continuando execution..."