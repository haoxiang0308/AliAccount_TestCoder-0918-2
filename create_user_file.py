import json
import random
import string

# Определяем структуру пользователя
user_data = {
    "name": "Alice",
    "age": 30
}

# Генерируем случайное имя файла
random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
filename = f"user_{random_string}.json"

# Сохраняем структуру в файл в формате JSON
with open(filename, 'w', encoding='utf-8') as file:
    json.dump(user_data, file, indent=2, ensure_ascii=False)

print(f"User saved to file: {filename}")