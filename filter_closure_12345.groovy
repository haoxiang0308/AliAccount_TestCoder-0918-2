// Замыкание для фильтрации списка в Groovy
def filterClosure = { list ->
    return list.findAll { it % 2 == 0 }  // Фильтруем, оставляя только четные числа
}

// Пример использования
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def filteredNumbers = filterClosure(numbers)
println "Оригинальный список: $numbers"
println "Отфильтрованный список (четные числа): $filteredNumbers"

// Замыкание для фильтрации строк (например, начинающихся на 'a')
def stringFilterClosure = { list ->
    return list.findAll { it.toString().toLowerCase().startsWith('a') }
}

def strings = ["apple", "banana", "avocado", "cherry", "apricot"]
def filteredStrings = stringFilterClosure(strings)
println "Оригинальный список строк: $strings"
println "Отфильтрованный список (начинающиеся на 'a'): $filteredStrings"