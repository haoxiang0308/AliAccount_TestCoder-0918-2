#!/bin/bash

# Проверяем, передан ли аргумент
if [ $# -eq 0 ]; then
    echo "Ошибка: Не указан файл для резервного копирования."
    echo "Использование: $0 <путь_к_файлу>"
    exit 1
fi

SOURCE_FILE="$1"

# Проверяем, существует ли файл
if [ ! -f "$SOURCE_FILE" ]; then
    echo "Ошибка: Файл $SOURCE_FILE не существует."
    exit 1
fi

# Генерируем случайное имя для файла резервной копии
BACKUP_NAME=$(mktemp --suffix=.bak)

# Копируем файл
cp "$SOURCE_FILE" "$BACKUP_NAME"

# Выводим имя созданного файла резервной копии
echo "Файл $SOURCE_FILE скопирован в $BACKUP_NAME"