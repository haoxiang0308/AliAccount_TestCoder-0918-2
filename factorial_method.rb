# frozen_string_literal: true

# Метод для вычисления факториала числа
def factorial(n)
  # Проверка на неотрицательное целое число
  raise ArgumentError, "Факториал определен только для неотрицательных целых чисел" unless n.is_a?(Integer) && n >= 0

  # Факториал 0 и 1 равен 1
  return 1 if n <= 1

  # Вычисление факториала с помощью reduce
  (2..n).reduce(1, :*)
end

# Пример использования
if __FILE__ == $0
  num = 5
  puts "Факториал #{num} равен #{factorial(num)}"
end
