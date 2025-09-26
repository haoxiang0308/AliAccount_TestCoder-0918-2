proc printMultiplicationTable(n: int) =
  ## Выводит таблицу умножения размером n x n.
  for i in 1..n:
    for j in 1..n:
      stdout.write((i * j).align(4))
    stdout.write("\n")

# Пример использования: вывод таблицы 10x10
printMultiplicationTable(10)