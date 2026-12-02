#!/bin/bash
read -p "Introduce tu edad: " edad

if [ $edad -ge 16 ] && [ $edad -le 67 ]; then
    echo "Estás en edad laboral (16 a 67 años)."
else
    echo "NO estás en edad laboral."
fi