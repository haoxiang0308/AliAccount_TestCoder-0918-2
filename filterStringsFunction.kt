/**
 * Функция, которая фильтрует список строк по заданному критерию
 * @param strings Список строк для фильтрации
 * @param filterCondition Условие фильтрации строк
 * @return Отфильтрованный список строк
 */
fun filterStrings(strings: List<String>, filterCondition: (String) -> Boolean): List<String> {
    return strings.filter(filterCondition)
}

// Пример использования
fun main() {
    val stringList = listOf("apple", "banana", "cherry", "date", "elderberry")
    
    // Фильтрация строк, длина которых больше 5 символов
    val filteredList = filterStrings(stringList) { it.length > 5 }
    println("Строки с длиной больше 5: $filteredList")
    
    // Фильтрация строк, начинающихся с буквы 'a'
    val filteredByA = filterStrings(stringList) { it.startsWith('a') }
    println("Строки, начинающиеся с 'a': $filteredByA")
}