import random

# Функция для обработки списка чисел
def process_numbers(numbers):
    # Оставить только положительные числа, возвести в квадрат и отсортировать
    return sorted([x ** 2 for x in numbers if x > 0])

numbers = [ -2, 5, -1, 3, 8, 0, 4, -5, 7 ]

processed_numbers = process_numbers(numbers)

# Генерация случайного имени файла
file_name = f"output_{random.randint(1000, 9999)}.txt"

# Сохранение результата в файл
content = f"Original: {numbers}\nProcessed: {processed_numbers}"
with open(file_name, 'w', encoding='utf-8') as f:
    f.write(content)

print(f"Результат обработки сохранен в файл: {file_name}")
print(f"Обработанные числа: {processed_numbers}")
