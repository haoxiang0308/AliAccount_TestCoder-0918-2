#!/bin/bash

# Генерируем случайное имя файла
RANDOM_NAME=$(cat /dev/urandom | tr -dc 'a-zA-Z0-9' | fold -w 10 | head -n 1).fsx

# Копируем скрипт F# в новый файл с случайным именем
cp /workspace/numberProcessor.fsx "/workspace/$RANDOM_NAME"

echo "Создан файл с случайным именем: $RANDOM_NAME"