#!/bin/bash

# Генерируем случайное имя файла
random_file_name="processes_$(shuf -i 1-10000 -n 1).txt"

# Получаем список процессов и сохраняем в файл
ps aux > "$random_file_name"

echo "Список процессов сохранен в файл: $random_file_name"