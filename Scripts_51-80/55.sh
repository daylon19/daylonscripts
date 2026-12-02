#!/bin/bash
read -p "Nombre del servicio a comprobar: " servicio

# systemctl is-active devuelve código de salida 0 si está activo
if systemctl is-active --quiet $servicio; then
    echo "El servicio $servicio está ACTIVO."
else
    echo "El servicio $servicio NO está activo."
fi