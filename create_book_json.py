import json
import random
import string

# Данные о книге
data = {
    'title': 'The Great Gatsby',
    'author': 'F. Scott Fitzgerald',
    'year': 1925,
    'genre': 'Fiction'
}

# Генерация случайного имени файла
filename = 'book_' + ''.join(random.choices(string.ascii_letters + string.digits, k=8)) + '.json'

# Сохранение данных в файл
with open(filename, 'w', encoding='utf-8') as f:
    json.dump(data, f, indent=2, ensure_ascii=False)

print(f"Файл создан: {filename}")