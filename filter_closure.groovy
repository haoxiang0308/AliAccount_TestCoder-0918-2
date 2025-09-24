def filterClosure = { it -> it % 2 == 0 }

def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenNumbers = numbers.findAll(filterClosure)

println "Original list: $numbers"
println "Filtered list (even numbers): $evenNumbers"
