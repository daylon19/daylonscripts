#!/bin/bash
echo "Usuarios humanos (UID >= 1000):"

# Leemos /etc/passwd separando por ':'
while IFS=':' read -r usuario pass uid gid info home shell; do
    if [ $uid -ge 1000 ] 2>/dev/null; then
        echo "Usuario: $usuario | UID: $uid"
    fi
done < /etc/passwd