#!/usr/bin/env groovy

/**
 * Функциональное замыкание Groovy для фильтрации списка с поддержкой композиции функций
 * Позволяет комбинировать несколько фильтров и использовать функциональные подходы
 */
def functionalFilterClosure = { collection, ...filters ->
    // Проверяем, что коллекция не пуста
    if (!collection) {
        return []
    }
    
    // Если фильтры не переданы, возвращаем исходную коллекцию
    if (!filters || filters.size() == 0) {
        return collection
    }
    
    // Композиция фильтров - применяем все фильтры последовательно
    def result = collection
    filters.each { filter ->
        if (filter instanceof Closure) {
            result = result.findAll(filter)
        }
    }
    
    return result
}

// Альтернативное замыкание с поддержкой предикатов
def predicateFilterClosure = { collection, predicate ->
    if (!collection) {
        return []
    }
    
    // Поддержка комбинации предикатов через логические операции
    return collection.findAll { item ->
        if (predicate instanceof Closure) {
            return predicate(item)
        } else if (predicate instanceof List) {
            // Поддержка нескольких предикатов с логикой "И"
            return predicate.every { pred -> 
                pred(item) 
            }
        } else if (predicate instanceof Map) {
            // Фильтрация по свойствам объекта
            return predicate.every { key, value ->
                def itemValue = item."$key"
                if (value instanceof Closure) {
                    return value(itemValue)
                } else {
                    return itemValue == value
                }
            }
        }
        return false
    }
}

// Функция для создания композитного фильтра
def createCompositeFilter = { ...filters ->
    return { item ->
        return filters.every { filter ->
            filter(item)
        }
    }
}

// Функция для создания фильтра "ИЛИ"
def createOrFilter = { ...filters ->
    return { item ->
        return filters.any { filter ->
            filter(item)
        }
    }
}

// Примеры использования
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]

// Простая фильтрация
def evenNumbers = functionalFilterClosure(numbers) { it % 2 == 0 }
println "Четные числа: ${evenNumbers}"

// Композиция фильтров (четные и больше 5)
def evenAndGreaterThanFive = functionalFilterClosure(numbers, { it % 2 == 0 }, { it > 5 })
println "Четные и больше 5: ${evenAndGreaterThanFive}"

// Использование композитного фильтра
def isEven = { it % 2 == 0 }
def isGreaterThanTen = { it > 10 }
def compositeFilter = createCompositeFilter(isEven, isGreaterThanTen)
def compositeResult = predicateFilterClosure(numbers, compositeFilter)
println "Четные и больше 10: ${compositeResult}"

// Фильтрация "ИЛИ"
def isOdd = { it % 2 != 0 }
def orFilter = createOrFilter(isOdd, isGreaterThanTen)
def orResult = predicateFilterClosure(numbers, orFilter)
println "Нечетные ИЛИ больше 10: ${orResult}"

// Фильтрация по нескольким предикатам
def multiPredicateResult = predicateFilterClosure(numbers, [isEven, isGreaterThanTen])
println "Четные И больше 10 (множественные предикаты): ${multiPredicateResult}"

// Работа с объектами
class Item {
    String name
    Integer value
    Boolean active
    
    Item(String name, Integer value, Boolean active) {
        this.name = name
        this.value = value
        this.active = active
    }
    
    String toString() {
        return "${name}(value=${value}, active=${active})"
    }
}

def items = [
    new Item("A", 10, true),
    new Item("B", 20, false),
    new Item("C", 5, true),
    new Item("D", 15, true),
    new Item("E", 25, false)
]

// Фильтрация объектов по свойствам
def activeItems = predicateFilterClosure(items, [active: true])
println "Активные элементы: ${activeItems}"

def highValueActiveItems = predicateFilterClosure(items, [active: true, value: { it > 9 }])
println "Активные элементы с высоким значением: ${highValueActiveItems}"

// Возвращаем основное замыкание
return functionalFilterClosure