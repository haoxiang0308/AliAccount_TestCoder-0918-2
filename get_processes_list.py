import subprocess
import random
import string
import os

def generate_random_filename(length=8, extension='.txt'):
    """Генерирует случайное имя файла заданной длины и расширения."""
    letters = string.ascii_lowercase + string.digits
    random_part = ''.join(random.choice(letters) for i in range(length))
    return f"process_list_{random_part}{extension}"

# Получить список процессов с помощью команды 'ps aux'
try:
    result = subprocess.run(['ps', 'aux'], capture_output=True, text=True, check=True)
    process_list = result.stdout
except subprocess.CalledProcessError as e:
    print(f"Ошибка при выполнении команды 'ps aux': {e}")
    exit(1)
except FileNotFoundError:
    print("Команда 'ps' не найдена.")
    exit(1)

# Сгенерировать случайное имя файла
random_filename = generate_random_filename()

# Сохранить вывод в файл
try:
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write(process_list)
    print(f"Список процессов сохранен в файл: {random_filename}")
except IOError as e:
    print(f"Ошибка при записи в файл {random_filename}: {e}")
    exit(1)