fun filterStrings(inputList: List<String>): List<String> {
    // Пример фильтра: строки длиной больше 3 символов
    return inputList.filter { it.length > 3 }
}

fun main() {
    val strings = listOf("hi", "hello", "cat", "kotlin", "a", "world")
    val filtered = filterStrings(strings)
    println("Original: $strings")
    println("Filtered (length > 3): $filtered")
}