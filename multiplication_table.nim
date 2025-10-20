# Процедура для вывода таблицы умножения
proc printMultiplicationTable() =
  for i in 1..9:
    for j in 1..9:
      stdout.write((i * j).align(4))
    echo()

# Вызов процедуры
printMultiplicationTable()