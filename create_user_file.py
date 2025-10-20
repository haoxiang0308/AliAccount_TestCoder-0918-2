import json
import random
import string

# Определяем структуру пользователя, аналогичную Rust структуре
user_data = {
    "name": "Alice",
    "age": 30
}

# Генерируем случайное имя файла
random_filename = "user_data_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + ".json"

# Сохраняем данные в файл
with open(random_filename, 'w') as f:
    json.dump(user_data, f)

print(f"User data saved to file: {random_filename}")