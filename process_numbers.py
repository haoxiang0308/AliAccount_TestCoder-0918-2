#!/usr/bin/env python3
# -*- coding: utf-8 -*-

import random
import string

def process_numbers(numbers):
    """Обрабатывает список чисел, вычисляя сумму и среднее значение."""
    total = sum(numbers)
    average = total / len(numbers) if numbers else 0
    return total, average

def generate_random_filename(extension=".txt"):
    """Генерирует случайное имя файла с заданным расширением."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return random_name + extension

def main():
    # Пример списка чисел
    numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
    
    # Обработка чисел
    total, average = process_numbers(numbers)
    
    # Вывод результатов
    print(f"Список чисел: {numbers}")
    print(f"Сумма: {total}")
    print(f"Среднее значение: {average:.2f}")
    
    # Генерация случайного имени файла для результата
    result_filename = generate_random_filename(".txt")
    
    # Сохранение результатов в файл
    with open(result_filename, 'w', encoding='utf-8') as f:
        f.write(f"Список чисел: {numbers}\n")
        f.write(f"Сумма: {total}\n")
        f.write(f"Среднее значение: {average:.2f}\n")
    
    print(f"Результаты сохранены в файл: {result_filename}")

if __name__ == "__main__":
    main()