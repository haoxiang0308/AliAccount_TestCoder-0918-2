# Процедура для вывода таблицы умножения
proc printMultiplicationTable() =
  for i in 1..9:
    for j in 1..9:
      let result = i * j
      # Форматируем вывод с табуляцией для выравнивания
      stdout.write(result, "\t")
    # Переход на новую строку после каждой строки таблицы
    stdout.write("\n")

# Вызов процедуры
printMultiplicationTable()