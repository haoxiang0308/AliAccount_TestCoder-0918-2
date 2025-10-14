#!/bin/bash

# Генерируем случайное имя файла
random_filename=$(mktemp --suffix=.txt /tmp/pslist_XXXXXX)

# Команда для получения списка процессов и сохранения в файл
ps aux > "$random_filename"

echo "Список процессов сохранен в файл: $random_filename"