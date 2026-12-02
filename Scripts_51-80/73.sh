#!/bin/bash
for i in 1 2 3 4 5 6 7 8 9 10; do
    echo "=== TABLA DEL $i ==="
    for j in 1 2 3 4 5 6 7 8 9 10; do
        echo "$i x $j = $((i * j))"
    done
    echo "--------------------"
done