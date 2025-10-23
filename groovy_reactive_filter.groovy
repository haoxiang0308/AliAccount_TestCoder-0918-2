#!/usr/bin/env groovy

/**
 * Реактивное замыкание Groovy для фильтрации списка с поддержкой потоковой обработки
 * и функций обратного вызова для асинхронной фильтрации
 */
def reactiveFilterClosure = { data, options = [:], callback = null ->
    // Опции по умолчанию
    def defaultOptions = [
        batchSize: options.batchSize ?: 10,
        delay: options.delay ?: 0,  // задержка между пакетами в мс
        concurrent: options.concurrent ?: false,
        filterFn: options.filterFn ?: { true },
        onItem: options.onItem ?: { it },
        onComplete: options.onComplete ?: { it },
        onError: options.onError ?: { e -> println "Ошибка фильтрации: ${e.message}" }
    ]
    
    if (!data) {
        if (callback) callback([], null)
        return []
    }
    
    def result = []
    def errors = []
    
    try {
        // Разбиваем данные на пакеты для потоковой обработки
        def batches = data.collate(defaultOptions.batchSize)
        
        batches.eachWithIndex { batch, index ->
            // Имитация задержки для асинхронной обработки
            if (defaultOptions.delay > 0) {
                sleep(defaultOptions.delay)
            }
            
            // Обработка пакета
            def filteredBatch = []
            batch.each { item ->
                try {
                    def processedItem = defaultOptions.onItem(item)
                    if (defaultOptions.filterFn(processedItem)) {
                        filteredBatch << processedItem
                    }
                } catch (Exception e) {
                    errors << e
                    defaultOptions.onError(e)
                }
            }
            
            result.addAll(filteredBatch)
        }
        
        // Применяем завершающую функцию
        result = defaultOptions.onComplete(result)
        
    } catch (Exception e) {
        defaultOptions.onError(e)
        errors << e
    }
    
    // Вызываем callback, если он предоставлен
    if (callback) {
        if (errors) {
            callback(null, errors)
        } else {
            callback(result, null)
        }
    }
    
    return result
}

// Утилита для создания реактивного фильтра с предопределенными опциями
def createReactiveFilter = { presetOptions ->
    return { data, customOptions = [:], callback = null ->
        def mergedOptions = [:]
        mergedOptions.putAll(presetOptions)
        mergedOptions.putAll(customOptions)
        
        return reactiveFilterClosure(data, mergedOptions, callback)
    }
}

// Замыкание для фильтрации с обратным вызовом и промежуточными результатами
def streamingFilterClosure = { data, filterFn, onProgress = null ->
    def result = []
    def total = data.size()
    def processed = 0
    
    data.each { item ->
        if (filterFn(item)) {
            result << item
        }
        
        processed++
        if (onProgress && processed % 5 == 0) {  // обновляем прогресс каждые 5 элементов
            onProgress(processed, total, result.size())
        }
    }
    
    if (onProgress) {
        onProgress(total, total, result.size())  // финальное обновление
    }
    
    return result
}

// Примеры использования
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25]

// Простая фильтрация с опциями
def evenNumbers = reactiveFilterClosure(
    numbers, 
    [filterFn: { it % 2 == 0 }, batchSize: 5]
)
println "Четные числа: ${evenNumbers}"

// Фильтрация с обработкой элементов
def processedNumbers = reactiveFilterClosure(
    numbers,
    [
        filterFn: { it > 10 },
        onItem: { it * 2 },  // удваиваем значение перед фильтрацией
        onComplete: { list -> list.sort() }  // сортируем результат
    ]
)
println "Обработанные числа > 10: ${processedNumbers}"

// Использование с callback
reactiveFilterClosure(
    numbers,
    [filterFn: { it % 3 == 0 }],
    { result, error ->
        if (error) {
            println "Ошибка: ${error}"
        } else {
            println "Числа, делящиеся на 3: ${result}"
        }
    }
)

// Создание преднастроенного фильтра
def highValueFilter = createReactiveFilter([
    filterFn: { it > 15 },
    onItem: { it + 100 }  // смещаем значение
])

def highValueResult = highValueFilter(numbers)
println "Высокие значения с коррекцией: ${highValueResult}"

// Потоковая фильтрация с отслеживанием прогресса
def progressResult = streamingFilterClosure(
    numbers, 
    { it % 2 != 0 },  // нечетные числа
    { processed, total, resultSize ->
        println "Прогресс: ${processed}/${total}, результатов: ${resultSize}"
    }
)
println "Нечетные числа: ${progressResult}"

// Классы для примера работы с объектами
class Event {
    String type
    Integer priority
    String source
    Date timestamp
    
    Event(String type, Integer priority, String source, Date timestamp) {
        this.type = type
        this.priority = priority
        this.source = source
        this.timestamp = timestamp
    }
    
    String toString() {
        return "${type}(priority=${priority}, source=${source})"
    }
}

def events = [
    new Event("ERROR", 1, "SystemA", new Date()),
    new Event("INFO", 3, "SystemB", new Date()),
    new Event("WARNING", 2, "SystemA", new Date()),
    new Event("ERROR", 1, "SystemC", new Date()),
    new Event("INFO", 3, "SystemA", new Date()),
    new Event("CRITICAL", 0, "SystemB", new Date()),
    new Event("DEBUG", 4, "SystemC", new Date())
]

// Сложная фильтрация событий
def criticalEvents = reactiveFilterClosure(
    events,
    [
        filterFn: { event -> event.priority <= 1 },  // критические и ошибки
        onItem: { event -> 
            event.processed = true  // добавляем метку обработки
            return event
        },
        onComplete: { list -> 
            list.sort { a, b -> a.priority <=> b.priority }  // сортируем по приоритету
        }
    ]
)

println "Критические события: ${criticalEvents}"

// Потоковая фильтрация событий с прогрессом
def eventProgressResult = streamingFilterClosure(
    events,
    { it.type in ["ERROR", "CRITICAL"] },
    { processed, total, resultSize ->
        println "Обработано событий: ${processed}/${total}, критических: ${resultSize}"
    }
)

println "Критические типы событий: ${eventProgressResult}"

// Возвращаем основное замыкание
return reactiveFilterClosure