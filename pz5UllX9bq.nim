proc printMultiplicationTable() =
  for i in 1..10:
    for j in 1..10:
      let product = i * j
      stdout.write($product & "\t")
    stdout.write("\n")

printMultiplicationTable()