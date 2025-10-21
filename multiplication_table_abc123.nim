# Процедура для вывода таблицы умножения
proc printMultiplicationTable() =
  # Выводим заголовки столбцов
  stdout.write("   ")
  for j in 1..10:
    stdout.write(j)
    if j < 10:
      stdout.write("  ")
    else:
      stdout.write("\n")
  
  # Выводим строки таблицы
  for i in 1..10:
    stdout.write(i)
    if i < 10:
      stdout.write("  ")
    else:
      stdout.write(" ")
    
    for j in 1..10:
      let result = i * j
      stdout.write(result)
      if result < 10:
        stdout.write("  ")
      else:
        stdout.write(" ")
    stdout.write("\n")

# Вызов процедуры
printMultiplicationTable()