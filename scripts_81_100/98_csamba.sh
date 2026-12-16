#!/bin/bash

if [ "$EUID" -ne 0 ]; then
    echo "Ejecuta como root."
    exit 1
fi

# Instala Samba si no está instalado
if ! command -v smbd &>/dev/null; then
    apt-get update && apt-get install -y samba
fi

read -p "Nombre de la carpeta a compartir: " nombre_carpeta
ruta="/srv/samba/$nombre_carpeta"

# Crea la carpeta y da permisos
mkdir -p "$ruta"
chmod -R 777 "$ruta"

# Añade la configuración compartida a smb.conf
cat <<EOF >> /etc/samba/smb.conf

[$nombre_carpeta]
   path = $ruta
   browseable = yes
   read only = no
   guest ok = yes
EOF

systemctl restart smbd
echo "Carpeta compartida en $ruta"
