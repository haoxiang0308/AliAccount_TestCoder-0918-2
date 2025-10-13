proc printMultiplicationTable(n: int) =
  ## Выводит таблицу умножения n x n
  import std / strformat

  # Выводим строку заголовков
  stdout.write("    ") # Отступ для левого верхнего угла
  for j in 1..n:
    stdout.write(&"{j:4}")
  stdout.write("\n")

  # Выводим строки таблицы
  for i in 1..n:
    stdout.write(&"{i:2} | ") # Заголовок строки
    for j in 1..n:
      stdout.write(&"{i * j:4}")
    stdout.write("\n")

printMultiplicationTable(10)