import random
import string

# Пример списка чисел
numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

# Функция для обработки списка: вычисление квадратов четных чисел
def process_numbers(lst):
    return [x * x for x in lst if x % 2 == 0]

processed_numbers = process_numbers(numbers)

print(f"Original numbers: {numbers}")
print(f"Processed numbers (squares of even numbers): {processed_numbers}")

# Сохраняем результат в файл со случайным именем
random_name = "output_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".txt"
with open(random_name, 'w') as file:
    file.write("Original numbers:\n")
    file.write(str(numbers) + "\n")
    file.write("Processed numbers (squares of even numbers):\n")
    file.write(str(processed_numbers) + "\n")

print(f"Results saved to {random_name}")