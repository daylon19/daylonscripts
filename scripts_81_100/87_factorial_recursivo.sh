#!/bin/bash

# Calcula el factorial de forma recursiva
factorial() {
    local n="$1"

    if [ "$n" -le 1 ]; then
        echo 1
    else
        local anterior=$(factorial $(( n - 1 )))
        echo $(( n * anterior ))
    fi
}

read -p "Introduce un número: " num
echo "Factorial de $num: $(factorial "$num")"
