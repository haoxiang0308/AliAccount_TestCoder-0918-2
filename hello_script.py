import random
import string

def say_hello():
    print('Привет, мир!')

# Генерируем случайное имя файла
random_filename = 'hello_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# Сохраняем функцию в файл со случайным именем
with open(random_filename, 'w', encoding='utf-8') as f:
    f.write('def say_hello():\n    print(\'Привет, мир!\')\n\nif __name__ == \'__main__\':\n    say_hello()\n')

print(f'Файл создан: {random_filename}')