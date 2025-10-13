# frozen_string_literal: true

# Метод для вычисления факториала числа
def factorial(n)
  # Проверяем, является ли число неотрицательным целым
  raise ArgumentError, "Число должно быть неотрицательным целым" if n < 0 || n != n.to_i

  # Базовые случаи
  return 1 if n == 0 || n == 1

  # Рекурсивный расчет факториала
  n * factorial(n - 1)
end

# Примеры использования
puts factorial(5)  # => 120
puts factorial(0)  # => 1
puts factorial(1)  # => 1