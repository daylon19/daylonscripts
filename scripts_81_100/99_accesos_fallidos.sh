#!/bin/bash

# Usa /var/log/auth.log por defecto si no se pasa ruta
log="${1:-/var/log/auth.log}"

if [ ! -f "$log" ]; then
    echo "No existe $log"
    exit 1
fi

# Top 5 usuarios con intentos fallidos
echo "Top 5 usuarios:"
grep -i "failed password" "$log" | awk '{print $(NF-5)}' | sort | uniq -c | sort -nr | head -n 5

echo ""

# Top 5 IPs con intentos fallidos
echo "Top 5 IPs:"
grep -i "failed password" "$log" | awk '{print $(NF-3)}' | sort | uniq -c | sort -nr | head -n 5
