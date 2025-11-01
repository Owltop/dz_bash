#!/bin/bash

greet() {
    local name="$1"
    echo "Hello, $name"
}


sum() {
    local num1="$1"
    local num2="$2"
    
    if ! [[ "$num1" =~ ^-?[0-9]+$ ]] || ! [[ "$num2" =~ ^-?[0-9]+$ ]]; then
        echo "Ошибка: введите числа"
        return 1
    fi
    
    echo $((num1 + num2))
}

echo "Тестирование функции приветствия:"
greet "World"
greet "John"
greet "Alice"

echo
echo "Тестирование функции сложения:"
result1=$(sum 5 3)
echo "5 + 3 = $result1"

result2=$(sum -2 7)
echo "-2 + 7 = $result2"

result3=$(sum 100 200)
echo "100 + 200 = $result3"
