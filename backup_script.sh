#!/bin/bash

# Скрипт для создания резервной копии файла
# Принимает имя файла в качестве первого аргумента

if [ $# -eq 0 ]; then
    echo "Ошибка: Не указан файл для резервного копирования."
    echo "Использование: $0 <имя_файла>"
    exit 1
fi

SOURCE_FILE="$1"

if [ ! -f "$SOURCE_FILE" ]; then
    echo "Ошибка: Файл $SOURCE_FILE не существует или не является файлом."
    exit 1
fi

# Создание имени резервной копии
BACKUP_FILE="${SOURCE_FILE}.bak"

# Копирование файла
cp "$SOURCE_FILE" "$BACKUP_FILE"

if [ $? -eq 0 ]; then
    echo "Резервная копия файла $SOURCE_FILE успешно создана как $BACKUP_FILE"
else
    echo "Ошибка при создании резервной копии файла $SOURCE_FILE"
    exit 1
fi