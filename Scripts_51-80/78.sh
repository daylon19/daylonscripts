#!/bin/bash
# Cambio IFS temporalmente a ':' para trocear cada línea de /etc/passwd
while IFS=':' read -r usuario pass uid gid info home shell; do
    printf "El usuario %-15s usa la shell %s\n" "$usuario" "$shell"
done < /etc/passwd