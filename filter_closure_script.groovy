#!/usr/bin/env groovy

// Замыкание для фильтрации списка
def filterByClosure = { List list, Closure condition ->
    return list.findAll(condition)
}

// Пример использования
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenNumbers = filterByClosure(numbers) { it % 2 == 0 }
println "Original list: $numbers"
println "Filtered (even): $evenNumbers"

def words = ["apple", "banana", "cherry", "date"]
def longWords = filterByClosure(words) { it.length() > 5 }
println "Original list: $words"
println "Filtered (length > 5): $longWords"
