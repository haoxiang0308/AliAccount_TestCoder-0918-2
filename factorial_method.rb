# Метод для вычисления факториала числа
def factorial(n)
  # Проверка на неотрицательность
  if n < 0
    raise ArgumentError, "Факториал не определен для отрицательных чисел"
  end

  # Базовые случаи
  return 1 if n == 0 || n == 1

  # Итеративное вычисление факториала
  result = 1
  (2..n).each do |i|
    result *= i
  end
  result
end

# Пример использования
puts "Факториал 5 равен: #{factorial(5)}"
puts "Факториал 0 равен: #{factorial(0)}"
