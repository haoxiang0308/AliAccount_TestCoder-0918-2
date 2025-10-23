#!/usr/bin/env groovy

/**
 * Замыкание Groovy для фильтрации списка по заданному условию
 * @param list - список для фильтрации
 * @param predicate - условие фильтрации
 * @return отфильтрованный список
 */
def createFilterClosure = { list, predicate ->
    return list?.grep(predicate) ?: []
}

// Альтернативная реализация с использованием each и collect
def createFilterClosure2 = { list, predicate ->
    def result = []
    list?.each { item ->
        if (predicate(item)) {
            result << item
        }
    }
    return result
}

// Возвращаем основное замыкание
return createFilterClosure