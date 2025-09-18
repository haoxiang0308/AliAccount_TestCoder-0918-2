#!/bin/bash

# Генерируем случайное имя файла
random_name=$(tr -dc A-Za-z0-9 < /dev/urandom | head -c 10)
filename="processes_${random_name}.txt"

# Получаем список процессов и сохраняем в файл
ps aux > "$filename"

echo "Список процессов сохранен в файл: $filename"