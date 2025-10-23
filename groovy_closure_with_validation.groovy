#!/usr/bin/env groovy

/**
 * Замыкание Groovy для фильтрации списка с валидацией и обработкой ошибок
 * Поддерживает различные типы данных и критерии фильтрации
 */
def robustFilterClosure = { data, criteria ->
    // Валидация входных данных
    if (data == null) {
        println "Предупреждение: Входные данные равны null"
        return []
    }
    
    if (!(data instanceof Collection) && !(data instanceof Array)) {
        println "Предупреждение: Входные данные не являются коллекцией или массивом"
        return []
    }
    
    // Преобразование массива в список, если необходимо
    def list = (data instanceof Object[]) ? data.toList() : data
    
    // Проверка типа критерия фильтрации
    if (criteria instanceof Closure) {
        try {
            return list.findAll { item ->
                // Обработка потенциальных ошибок в критериях
                try {
                    return criteria.call(item)
                } catch (Exception e) {
                    println "Ошибка при выполнении критерия фильтрации для элемента ${item}: ${e.message}"
                    return false
                }
            }
        } catch (Exception e) {
            println "Ошибка при фильтрации коллекции: ${e.message}"
            return []
        }
    } else if (criteria instanceof Map) {
        // Фильтрация по нескольким свойствам с поддержкой вложенных свойств
        return list.findAll { item ->
            def match = true
            criteria.each { key, expectedValue ->
                try {
                    def actualValue = getNestedProperty(item, key.toString())
                    if (expectedValue instanceof Closure) {
                        // Если значение - замыкание, используем его для проверки
                        match = match && expectedValue.call(actualValue)
                    } else {
                        // Простое сравнение значений
                        match = match && (actualValue == expectedValue)
                    }
                } catch (Exception e) {
                    println "Ошибка при доступе к свойству ${key} элемента ${item}: ${e.message}"
                    match = false
                }
            }
            return match
        }
    } else {
        // Фильтрация по простому значению
        return list.findAll { it == criteria }
    }
}

// Вспомогательная функция для получения вложенных свойств
def getNestedProperty(obj, propertyPath) {
    def properties = propertyPath.split('\\.')
    def current = obj
    
    for (prop in properties) {
        if (current == null) {
            return null
        }
        
        if (current.class.declaredFields.find { it.name == prop }) {
            // Приватное поле - используем рефлексию
            def field = current.class.getDeclaredField(prop)
            field.setAccessible(true)
            current = field.get(current)
        } else if (current.respondsTo(prop)) {
            // Метод доступа
            current = current."$prop"()
        } else {
            // Свойство
            current = current."$prop"
        }
    }
    
    return current
}

// Примеры использования
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

// Фильтрация четных чисел
def evenNumbers = robustFilterClosure(numbers) { it % 2 == 0 }
println "Четные числа: ${evenNumbers}"

// Фильтрация чисел в диапазоне
def inRange = robustFilterClosure(numbers) { it >= 3 && it <= 7 }
println "Числа от 3 до 7: ${inRange}"

// Фильтрация строк
def words = ["apple", "banana", "cherry", "date", "elderberry"]
def longWords = robustFilterClosure(words) { it.length() > 5 }
println "Слова длиннее 5 символов: ${longWords}"

// Класс для примера объектов
class Product {
    String name
    Double price
    Integer rating
    Category category
    
    Product(String name, Double price, Integer rating, Category category) {
        this.name = name
        this.price = price
        this.rating = rating
        this.category = category
    }
}

class Category {
    String name
    String type
    
    Category(String name, String type) {
        this.name = name
        this.type = type
    }
}

// Примеры с объектами
def products = [
    new Product("Laptop", 999.99, 4, new Category("Electronics", "Tech")),
    new Product("Book", 19.99, 5, new Category("Education", "Learning")),
    new Product("Phone", 699.99, 4, new Category("Electronics", "Tech")),
    new Product("Desk", 199.99, 3, new Category("Furniture", "Office"))
]

// Фильтрация по свойствам объекта
def expensiveItems = robustFilterClosure(products) { it.price > 100 }
println "Дорогие товары: ${expensiveItems*.name}"

// Фильтрация по вложенным свойствам
def techItems = robustFilterClosure(products, [category: [type: "Tech"]])
println "Технические товары: ${techItems*.name}"

// Фильтрация с условием в Map
def highlyRatedTech = robustFilterClosure(products, [category: [type: "Tech"], rating: { it >= 4 }])
println "Высокорейтинговые технические товары: ${highlyRatedTech*.name}"

// Возвращаем замыкание
return robustFilterClosure