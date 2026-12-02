#!/bin/bash
read -p "Nombre del fichero: " archivo

case $archivo in
    *.txt) echo "Es un fichero de texto (.txt)" ;;
    *.sh) echo "Es un script de Bash (.sh)" ;;
    *.jpg|*.png) echo "Es una imagen (.jpg o .png)" ;;
    *) echo "Tipo de extensión desconocido" ;;
esac