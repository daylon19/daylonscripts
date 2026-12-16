#!/bin/bash

if [ "$EUID" -ne 0 ]; then
    echo "Ejecuta como root."
    exit 1
fi

if [ -z "$1" ]; then
    echo "Uso: $0 <servicio>"
    exit 1
fi

servicio="$1"
log_file="/var/log/vigilante.log"
fecha=$(date "+%Y-%m-%d %H:%M:%S")

# Comprueba si el servicio está activo y lo reinicia si está caído
if systemctl is-active --quiet "$servicio"; then
    echo "[$fecha] $servicio está activo." >> "$log_file"
else
    echo "[$fecha] $servicio está caído. Intentando reiniciar..." >> "$log_file"
    if systemctl restart "$servicio"; then
        echo "[$fecha] $servicio reiniciado correctamente." >> "$log_file"
    else
        echo "[$fecha] Error al reiniciar $servicio." >> "$log_file"
    fi
fi
