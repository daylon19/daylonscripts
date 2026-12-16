#!/bin/bash

host=$(hostname)
fecha=$(date "+%Y-%m-%d")
informe="informe_${host}_${fecha}.txt"

# Guarda toda la información del sistema en el fichero
{
    echo "=== Sistema Operativo ==="
    grep PRETTY_NAME /etc/os-release | cut -d= -f2
    echo ""
    echo "=== Kernel ==="
    uname -r
    echo ""
    echo "=== IP ==="
    hostname -I
    echo ""
    echo "=== Uptime ==="
    uptime -p
    echo ""
    echo "=== Disco ==="
    df -h
    echo ""
    echo "=== Memoria ==="
    free -h
    echo ""
    echo "=== Top 5 CPU ==="
    ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6
} > "$informe"

echo "Informe guardado en $informe"
