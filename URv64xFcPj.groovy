closure = { list -> list.findAll { it > 5 } }

// Пример использования:
numbers = [1, 3, 7, 2, 9, 4, 10, 6, 8]
filteredNumbers = closure(numbers)
println 'Original list: ' + numbers
println 'Filtered list (items > 5): ' + filteredNumbers
