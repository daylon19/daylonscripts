#!/bin/bash
case $1 in
    -f) date ;;
    -u) whoami ;;
    -d) pwd ;;
    -h) echo "Uso: $0 [-f (fecha) | -u (usuario) | -d (directorio) | -h (ayuda)]" ;;
    *) echo "Opción no válida. Usa -h para ayuda." ;;
esac