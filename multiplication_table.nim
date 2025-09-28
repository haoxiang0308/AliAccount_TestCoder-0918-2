import std/strformat

proc printMultiplicationTable() =
  ## Выводит таблицу умножения 10x10 на экран.
  for i in 1..10:
    for j in 1..10:
      stdout.write fmt"{i*j:4}"
    echo ""

# Вызов процедуры для вывода таблицы
printMultiplicationTable()