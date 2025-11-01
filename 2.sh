#!/bin/bash

if [ $# -ne 1 ]; then
    echo "Использование: $0 <путь_к_директории>"
    exit 1
fi

ORIGINAL_PATH="$PATH"

echo "Текущее значение PATH:"
echo "$ORIGINAL_PATH"
echo

NEW_PATH="$1"

export PATH="$NEW_PATH:$PATH"

echo "Обновленное значение PATH:"
echo "$PATH"
echo

