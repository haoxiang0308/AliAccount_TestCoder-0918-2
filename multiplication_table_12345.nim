proc printMultiplicationTable() =
  ## Выводит таблицу умножения 10x10 в стандартный вывод.
  for i in 1..10:
    for j in 1..10:
      let product = $(i * j)
      stdout.write(product)
      # Добавляем пробелы для выравнивания (максимум 3 цифры + 1 пробел)
      for k in 0 ..< (4 - product.len):
        stdout.write(" ")
      if j < 10:
        stdout.write " "
    stdout.write "\n"

# Вызов процедуры для вывода таблицы
printMultiplicationTable()