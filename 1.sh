#!/bin/bash

if [ $# -ne 1 ]; then
    echo "Использование: $0 <имя_файла>"
    exit 1
fi

echo "Список файлов:"
echo "-------------------------"
for file in *; do
    if [ -L "$file" ]; then
        echo "$file - символическая ссылка"
    elif [ -d "$file" ]; then
        echo "$file - каталог"
    elif [ -f "$file" ]; then
        echo "$file - обычный файл"
    else
        echo "$file - неизвестный тип"
    fi
done
echo

search_file="$1"
if [ -e "$search_file" ]; then
    echo "Файл '$search_file' существует"
else
    echo "Файл '$search_file' не найден"
fi
echo

echo "Информация о правах доступа:"
echo "---------------------------"
for file in *; do
    permissions=$(ls -l "$file" | awk '{print $1}')
    echo "Файл: $file | Права доступа: $permissions"
done
