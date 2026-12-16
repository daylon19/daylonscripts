#!/bin/bash

# Umbral por defecto del 80%
umbral="${1:-80}"
log_file="/var/log/alerta_disco.log"
fecha=$(date "+%Y-%m-%d %H:%M:%S")

# Revisa cada partición y avisa si supera el umbral
df -P | tail -n +2 | while read -r _ _ _ _ uso punto; do
    pct=${uso%%%}
    if [ "$pct" -gt "$umbral" ]; then
        msg="[$fecha] ALERTA: $punto al ${pct}% (umbral: ${umbral}%)"
        echo "$msg"
        echo "$msg" >> "$log_file"
    fi
done
