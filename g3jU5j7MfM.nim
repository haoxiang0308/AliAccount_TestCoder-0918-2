# Procedure to print multiplication table
proc printMultiplicationTable*(size: int) =
  for i in 1..size:
    for j in 1..size:
      stdout.write($ (i * j))
      stdout.write("\t")
    stdout.write("\n")

# Main program
when isMainModule:
  printMultiplicationTable(10)