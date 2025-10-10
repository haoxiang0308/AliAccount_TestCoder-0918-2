// Замыкание для фильтрации списка
def filterNumbers = { list ->
    return list.findAll { it % 2 == 0 } // Фильтрует только четные числа
}

// Пример использования
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenNumbers = filterNumbers(numbers)

println "Original list: $numbers"
println "Filtered list (even numbers): $evenNumbers"
