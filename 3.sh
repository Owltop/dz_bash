#!/bin/bash

echo "Введите число:"
read number

if [[ -z "$number" || ! "$number" =~ ^-?[0-9]+$ ]]; then
    echo "Ошибка: введите корректное число"
    exit 1
fi

if (( number > 0 )); then
    echo "Число положительное"
    
    counter=1
    while (( counter <= number )); do
        echo "$counter"
        ((counter++))
    done
    
elif (( number < 0 )); then
    echo "Число отрицательное"
else
    echo "Число равно нулю"
fi
