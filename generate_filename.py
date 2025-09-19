import random
import string

def generate_random_filename():
    """Генерирует случайное имя файла"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for _ in range(10))
    return f"{random_name}.py"

# Генерируем случайное имя файла
filename = generate_random_filename()
print(f"Случайное имя файла: {filename}")