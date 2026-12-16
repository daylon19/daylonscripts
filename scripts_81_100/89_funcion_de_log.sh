#!/bin/bash

LOG_FILE="actividad.log"

# Añade un mensaje con fecha y hora al fichero de log
log_msg() {
    local fecha=$(date "+%Y-%m-%d %H:%M:%S")
    echo "[$fecha] $1" >> "$LOG_FILE"
}

log_msg "Arranca el script"
sleep 1
log_msg "Procesando datos"
log_msg "Fin del script"
