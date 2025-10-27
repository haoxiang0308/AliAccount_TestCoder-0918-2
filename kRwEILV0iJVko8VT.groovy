#!/usr/bin/env groovy

// Замыкание для фильтрации списка
def filterClosure = { list, condition ->
    return list.findAll(condition)
}

// Пример использования замыкания
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenNumbers = filterClosure(numbers) { it % 2 == 0 }
def greaterThanFive = filterClosure(numbers) { it > 5 }

println "Original list: $numbers"
println "Even numbers: $evenNumbers"
println "Numbers greater than 5: $greaterThanFive"

// Альтернативный вариант - замыкание как переменная для конкретного условия
def isPositive = { it > 0 }
def positiveNumbers = filterClosure([-2, -1, 0, 1, 2, 3], isPositive)
println "Positive numbers: $positiveNumbers"