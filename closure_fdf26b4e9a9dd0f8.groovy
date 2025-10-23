#!/usr/bin/env groovy

/**
 * Уникальное замыкание Groovy для фильтрации списка по различным критериям
 * Поддерживает как простые условия, так и сложные логические выражения
 */
def advancedFilterClosure = { collection, filterCriteria ->
    // Проверяем тип критерия фильтрации
    if (filterCriteria instanceof Closure) {
        return collection.findAll(filterCriteria)
    } else if (filterCriteria instanceof Map) {
        // Фильтрация по свойствам объекта
        return collection.findAll { item ->
            def match = true
            filterCriteria.each { key, value ->
                if (item."$key" != value) {
                    match = false
                }
            }
            return match
        }
    } else {
        // Простое сравнение с заданным значением
        return collection.findAll { it == filterCriteria }
    }
}

// Примеры использования
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

// Фильтрация четных чисел
def evenNumbers = advancedFilterClosure(numbers) { it % 2 == 0 }
println "Четные числа: ${evenNumbers}"

// Фильтрация чисел больше 5
def greaterThanFive = advancedFilterClosure(numbers) { it > 5 }
println "Числа больше 5: ${greaterThanFive}"

// Фильтрация строк по длине
def words = ["cat", "elephant", "dog", "hippopotamus", "bird"]
def longWords = advancedFilterClosure(words) { it.size() > 5 }
println "Слова длиннее 5 символов: ${longWords}"

// Фильтрация объектов по свойствам
class Person {
    String name
    int age
}

def people = [
    new Person(name: "Alice", age: 25),
    new Person(name: "Bob", age: 30),
    new Person(name: "Charlie", age: 35)
]

def adults = advancedFilterClosure(people, [age: 30])
println "Люди с возрастом 30: ${adults*.name}"

// Возвращаем замыкание
return advancedFilterClosure