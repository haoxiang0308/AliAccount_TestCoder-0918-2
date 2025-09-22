
// Пример использования замыкания для фильтрации списка в Groovy

// Исходный список чисел
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

// Замыкание для фильтрации четных чисел
def evenFilter = { it % 2 == 0 }

// Применение замыкания для фильтрации списка
def evenNumbers = numbers.findAll(evenFilter)

// Вывод результата
println "Исходный список: ${numbers}"
println "Четные числа: ${evenNumbers}"

// Более сложный пример с фильтрацией строк
def words = ["apple", "banana", "cherry", "date", "elderberry", "fig"]

// Замыкание для фильтрации строк длиной больше 5 символов
def longWordsFilter = { it.length() > 5 }

// Применение замыкания
def longWords = words.findAll(longWordsFilter)

println "\nИсходный список слов: ${words}"
println "Слова длиннее 5 символов: ${longWords}"

// Комбинирование фильтров
def combinedFilter = { it.length() > 4 && it.startsWith("b") }

def filteredWords = words.findAll(combinedFilter)

println "\nСлова длиннее 4 символов, начинающиеся с 'b': ${filteredWords}"
