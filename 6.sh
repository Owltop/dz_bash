#!/bin/bash

if [ ! -f "input.txt" ]; then
    echo "Ошибка: файл input.txt не найден"
    exit 1
fi

cat input.txt | wc -l > output.txt

ls non_existent_file 2> error.log


echo "Содержимое output.txt:"
cat output.txt

echo "Содержимое error.log:"
cat error.log
