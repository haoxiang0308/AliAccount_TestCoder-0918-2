import random
import string

def generate_random_filename(extension=".py"):
    """Генерирует случайное имя файла указанного расширения."""
    # Случайная строка из 8 символов
    random_str = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"crystal_queue_{random_str}{extension}"

if __name__ == "__main__":
    filename = generate_random_filename()
    print(f"Сгенерировано имя файла: {filename}")