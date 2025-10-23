#!/usr/bin/env groovy

/**
 * Продвинутое замыкание Groovy для фильтрации списка с поддержкой асинхронной обработки
 * и функций высшего порядка для комплексной фильтрации
 */
def asyncCapableFilterClosure = { data, filterConfig ->
    // Поддержка конфигурации фильтрации
    def config = [
        async: filterConfig.async ?: false,
        parallel: filterConfig.parallel ?: false,
        validator: filterConfig.validator ?: { true },
        transformer: filterConfig.transformer ?: { it },
        errorHandler: filterConfig.errorHandler ?: { e -> println "Error: ${e.message}" }
    ]
    
    // Проверка данных
    if (!data) {
        return []
    }
    
    // Применение трансформера к данным
    def transformedData = data.collect(config.transformer)
    
    // Основная фильтрация
    def result
    try {
        if (config.parallel) {
            // Имитация параллельной обработки (в реальной реализации потребуется использование Parallel API)
            result = transformedData.findAll(config.validator)
        } else {
            result = transformedData.findAll(config.validator)
        }
    } catch (Exception e) {
        config.errorHandler(e)
        result = []
    }
    
    return result
}

// Утилита для создания цепочки фильтров
def createFilterChain = { ...filters ->
    return { data ->
        def result = data
        filters.each { filter ->
            if (filter instanceof Closure) {
                result = filter(result)
            }
        }
        return result
    }
}

// Замыкание для фильтрации с историей
def filterWithHistoryClosure = { data, filterFn ->
    def originalSize = data.size()
    def filteredData = data.findAll(filterFn)
    def stats = [
        originalSize: originalSize,
        filteredSize: filteredData.size(),
        removedCount: originalSize - filteredData.size(),
        filterFn: filterFn
    ]
    
    return [
        data: filteredData,
        stats: stats
    ]
}

// Примеры использования
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20]

// Простая фильтрация с конфигурацией
def evenNumbers = asyncCapableFilterClosure(numbers, [
    validator: { it % 2 == 0 },
    transformer: { it * 1 } // тривиальное преобразование
])
println "Четные числа: ${evenNumbers}"

// Фильтрация с историей
def highValueResult = filterWithHistoryClosure(numbers) { it > 15 }
println "Числа больше 15: ${highValueResult.data}"
println "Статистика: ${highValueResult.stats}"

// Создание цепочки фильтров
def multiplyByTwo = { list -> list.collect { it * 2 } }
def keepOnlyEvens = { list -> list.findAll { it % 2 == 0 } }
def keepGreaterThan10 = { list -> list.findAll { it > 10 } }

def filterChain = createFilterChain(multiplyByTwo, keepOnlyEvens, keepGreaterThan10)
def chainedResult = filterChain(numbers)
println "Результат цепочки фильтров: ${chainedResult}"

// Классы для примера работы с объектами
class DataPoint {
    String id
    Double value
    List<String> tags
    Date timestamp
    
    DataPoint(String id, Double value, List<String> tags, Date timestamp) {
        this.id = id
        this.value = value
        this.tags = tags
        this.timestamp = timestamp
    }
    
    String toString() {
        return "${id}(value=${value}, tags=${tags})"
    }
}

def dataPoints = [
    new DataPoint("A", 15.5, ["important", "new"], new Date()),
    new DataPoint("B", 7.2, ["old"], new Date()),
    new DataPoint("C", 22.8, ["important", "critical"], new Date()),
    new DataPoint("D", 3.1, ["minor"], new Date()),
    new DataPoint("E", 18.9, ["important"], new Date())
]

// Сложная фильтрация объектов
def importantAndHighValue = asyncCapableFilterClosure(dataPoints, [
    validator: { point -> 
        point.value > 10 && point.tags.contains("important") 
    },
    transformer: { point ->
        // Добавляем вычисленное поле
        point.computed = point.value * 2
        return point
    }
])

println "Важные и высокозначимые точки: ${importantAndHighValue}"

// Фильтрация с историей для объектов
def objectFilterResult = filterWithHistoryClosure(dataPoints) { 
    it.value > 5 && it.tags.contains("important") 
}
println "Фильтрация объектов - статистика: ${objectFilterResult.stats.originalSize} -> ${objectFilterResult.stats.filteredSize}"

// Возвращаем основное замыкание
return asyncCapableFilterClosure