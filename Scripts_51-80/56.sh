#!/bin/bash
read -p "Introduce un año: " anio

# Divisible entre 400 O (divisible entre 4 Y NO entre 100)
if [ $((anio % 400)) -eq 0 ] || { [ $((anio % 4)) -eq 0 ] && [ $((anio % 100)) -ne 0 ]; }; then
    echo "El año $anio es bisiesto."
else
    echo "El año $anio NO es bisiesto."
fi