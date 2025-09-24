// Замыкание для фильтрации списка
def filterNumbers = { list ->
    return list.findAll { it > 0 }
}

// Пример использования
def numbers = [-5, -2, 0, 3, 7, -1, 4]
def positiveNumbers = filterNumbers(numbers)

println "Исходный список: $numbers"
println "Положительные числа: $positiveNumbers"
