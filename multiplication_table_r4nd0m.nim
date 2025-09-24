proc printMultiplicationTable(n: int) =
  ## Выводит таблицу умножения размером n x n
  # Печатаем заголовок
  stdout.write "    "
  for j in 1..n:
    stdout.write align($j, 4)
  stdout.write "\n"

  # Печатаем разделитель
  stdout.write "    "
  for j in 1..n:
    stdout.write "----"
  stdout.write "\n"

  # Печатаем строки таблицы
  for i in 1..n:
    stdout.write align($i, 4) # Печатаем номер строки
    for j in 1..n:
      stdout.write align($(i * j), 4) # Печатаем результат умножения
    stdout.write "\n"

when isMainModule:
  printMultiplicationTable(10)