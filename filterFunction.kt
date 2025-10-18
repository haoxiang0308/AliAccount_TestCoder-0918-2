fun filterStrings(stringList: List<String>, prefix: String): List<String> {
    return stringList.filter { it.startsWith(prefix) }
}

// Пример использования
fun main() {
    val strings = listOf("apple", "banana", "apricot", "cherry", "avocado")
    val filtered = filterStrings(strings, "a")
    println(filtered) // Выведет: [apple, apricot, avocado]
}